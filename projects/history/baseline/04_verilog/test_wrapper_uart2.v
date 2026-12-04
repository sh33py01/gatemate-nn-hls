// test_wrapper_uart2.v
// Uses proven TX state machine from previous project
// Hardcoded zero input, auto-runs kernel 3s after boot, sends 8 bytes output

module test_wrapper_uart2 (
    input  wire clk,
    output reg  tx,
    output reg  led
);

parameter BAUD_DIV = 173; // 10MHz / 57600

// BRAM
parameter BRAM_DEPTH     = 4096;
parameter BRAM_ADDR_BITS = 12;
reg [63:0] mem [0:BRAM_DEPTH-1];
integer ii;
initial begin
    for (ii = 0; ii < BRAM_DEPTH; ii = ii + 1)
        mem[ii] = 64'd0;
end

// Memory bus
wire [1:0]  Mout_oe_ram;
wire [1:0]  Mout_we_ram;
wire [63:0] Mout_addr_ram;   // 2x32-bit channels
wire [127:0] Mout_Wdata_ram;
wire [13:0] Mout_data_ram_size;
reg  [127:0] M_Rdata_ram;
reg  [1:0]  M_DataRdy;
reg  [1:0]  oe_delay1;  // 2-cycle delay pipeline
// Channel 0: addr bits [31:0], Channel 1: addr bits [63:32]
wire [BRAM_ADDR_BITS-1:0] bram_addr0 = Mout_addr_ram[BRAM_ADDR_BITS-1+3:3];
wire [BRAM_ADDR_BITS-1:0] bram_addr1 = Mout_addr_ram[BRAM_ADDR_BITS-1+35:35];

reg  kernel_start;
wire kernel_done;

// -------------------------------------------------------
// TX state machine (proven version from previous project)
// -------------------------------------------------------
localparam TX_IDLE  = 2'd0,
           TX_START = 2'd1,
           TX_DATA  = 2'd2,
           TX_STOP  = 2'd3;

reg [1:0]  tx_state   = TX_IDLE;
reg [7:0]  tx_cnt     = 0;
reg [2:0]  tx_bit_idx = 0;
reg [7:0]  tx_shift   = 0;

// TX trigger interface
reg        tx_pending = 0;
reg [7:0]  tx_byte    = 0;
wire       tx_idle    = (tx_state == TX_IDLE);

always @(posedge clk) begin
    case (tx_state)
        TX_IDLE: begin
            tx <= 1;
            if (tx_pending) begin
                tx_shift   <= tx_byte;
                tx_cnt     <= BAUD_DIV - 1;
                tx_bit_idx <= 0;
                tx_state   <= TX_START;
                tx_pending <= 0;
            end
        end
        TX_START: begin
            tx <= 0;
            if (tx_cnt == 0) begin
                tx_cnt   <= BAUD_DIV - 1;
                tx_state <= TX_DATA;  // correct: tx_state not state
            end else tx_cnt <= tx_cnt - 1;
        end
        TX_DATA: begin
            tx <= tx_shift[0];
            if (tx_cnt == 0) begin
                tx_shift <= tx_shift >> 1;
                tx_cnt   <= BAUD_DIV - 1;
                if (tx_bit_idx == 7) begin
                    tx_state <= TX_STOP;
                end else begin
                    tx_bit_idx <= tx_bit_idx + 1;
                end
            end else tx_cnt <= tx_cnt - 1;
        end
        TX_STOP: begin
            tx <= 1;
            if (tx_cnt == 0) begin
                tx_state <= TX_IDLE;
            end else tx_cnt <= tx_cnt - 1;
        end
    endcase
end

// -------------------------------------------------------
// Main FSM
// -------------------------------------------------------
localparam S_WAIT  = 3'd0;
localparam S_START = 3'd1;
localparam S_RUN   = 3'd2;
localparam S_LOAD  = 3'd3;
localparam S_SEND  = 3'd4;
localparam S_DONE  = 3'd5;

reg [2:0]  state     = S_WAIT;
reg [24:0] wait_cnt  = 0;
reg [63:0] tx_buf;
reg [3:0]  bytes_left;
reg [2:0]  byte_idx;

localparam OUTPUT_WORD_ADDR = 12'h800;

always @(posedge clk) begin
    kernel_start <= 0;
    

    // 2-cycle read latency (Bambu EXT_PIPELINED_BRAM: LOAD latency=2)
    oe_delay1   <= Mout_oe_ram;
    M_DataRdy   <= oe_delay1;
    M_Rdata_ram <= 128'd0;
    if (Mout_we_ram != 2'b00)
        if (Mout_we_ram[0]) mem[bram_addr0] <= Mout_Wdata_ram[63:0];
        if (Mout_we_ram[1]) mem[bram_addr1] <= Mout_Wdata_ram[127:64];

    case (state)
        S_WAIT: begin
            led <= 1;
            if (wait_cnt == 25'd30_000_000) // 3 seconds
                state <= S_START;
            else
                wait_cnt <= wait_cnt + 1;
        end
        S_START: begin
            kernel_start <= 1;
            state        <= S_RUN;
        end
        S_RUN: begin
            if (kernel_done)
                state <= S_LOAD;
        end
        S_LOAD: begin
            tx_buf    <= mem[OUTPUT_WORD_ADDR];
            bytes_left <= 8;
            byte_idx   <= 0;
            state      <= S_SEND;
        end
        S_SEND: begin
            if (tx_idle && !tx_pending && bytes_left > 0) begin
                case (byte_idx)
                    0: tx_byte <= tx_buf[7:0];
                    1: tx_byte <= tx_buf[15:8];
                    2: tx_byte <= tx_buf[23:16];
                    3: tx_byte <= tx_buf[31:24];
                    4: tx_byte <= tx_buf[39:32];
                    5: tx_byte <= tx_buf[47:40];
                    6: tx_byte <= tx_buf[55:48];
                    7: tx_byte <= tx_buf[63:56];
                endcase
                tx_pending <= 1;
                byte_idx   <= byte_idx + 1;
                bytes_left <= bytes_left - 1;
                if (bytes_left == 1)
                    state <= S_DONE;
            end
        end
        S_DONE: begin
            led <= 0; // active low
        end
    endcase
end

// Hardcoded descriptors
localparam [31:0] P0_VAL  = 32'h0000_0000;
localparam [31:0] P1_VAL  = 32'h0000_0000;
localparam [63:0] P2_VAL  = 64'd0;
localparam [63:0] P3_VAL  = 64'd1;
localparam [63:0] P4_VAL  = 64'd1;
localparam [63:0] P5_VAL  = 64'd32;
localparam [63:0] P6_VAL  = 64'd32;
localparam [63:0] P7_VAL  = 64'd1024;
localparam [63:0] P8_VAL  = 64'd1024;
localparam [63:0] P9_VAL  = 64'd32;
localparam [63:0] P10_VAL = 64'd1;
localparam [31:0] P11_VAL = 32'h0000_4000;
localparam [31:0] P12_VAL = 32'h0000_4000;
localparam [63:0] P13_VAL = 64'd0;
localparam [63:0] P14_VAL = 64'd1;
localparam [63:0] P15_VAL = 64'd2;
localparam [63:0] P16_VAL = 64'd2;
localparam [63:0] P17_VAL = 64'd1;

forward_kernel fk (
    .clock             (clk),
    .reset             (1'b0),
    .start_port        (kernel_start),
    .done_port         (kernel_done),
    .P0(P0_VAL), .P1(P1_VAL), .P2(P2_VAL), .P3(P3_VAL),
    .P4(P4_VAL), .P5(P5_VAL), .P6(P6_VAL), .P7(P7_VAL),
    .P8(P8_VAL), .P9(P9_VAL), .P10(P10_VAL),
    .P11(P11_VAL), .P12(P12_VAL), .P13(P13_VAL),
    .P14(P14_VAL), .P15(P15_VAL), .P16(P16_VAL), .P17(P17_VAL),
    .M_Rdata_ram       (M_Rdata_ram),
    .M_DataRdy         (M_DataRdy),
    .Mout_back_pressure(2'b00),
    .Mout_oe_ram       (Mout_oe_ram),
    .Mout_we_ram       (Mout_we_ram),
    .Mout_addr_ram     (Mout_addr_ram),
    .Mout_Wdata_ram    (Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size)
);

endmodule
