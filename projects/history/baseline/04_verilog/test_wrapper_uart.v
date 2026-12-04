// test_wrapper_uart.v
// Hardcodes all-zero input in BRAM, runs kernel, sends 8-byte output via UART
// Use this to verify kernel execution works before adding UART input
//
// Clock: 10 MHz, Baud: 57600 (divider=173)
// TX: IO_NB_A1, LED: IO_EB_B1

module test_wrapper_uart (
    input  wire clk,
    output reg  tx,
    output reg  led
);

parameter BAUD_DIV = 173; // 10MHz / 57600

// -------------------------------------------------------
// BRAM: 64-bit wide, 4096 entries
// Pre-initialized to all zeros (input tensor = all zeros)
// -------------------------------------------------------
parameter BRAM_DEPTH     = 4096;
parameter BRAM_ADDR_BITS = 12;

reg [63:0] mem [0:BRAM_DEPTH-1];

integer i;
initial begin
    for (i = 0; i < BRAM_DEPTH; i = i + 1)
        mem[i] = 64'd0;
end

// Memory bus
wire [1:0]  Mout_oe_ram;
wire [1:0]  Mout_we_ram;
wire [63:0] Mout_addr_ram;
wire [63:0] Mout_Wdata_ram;
wire [11:0] Mout_data_ram_size;
reg  [63:0] M_Rdata_ram;
reg  [1:0]  M_DataRdy;

wire [BRAM_ADDR_BITS-1:0] bram_addr = Mout_addr_ram[BRAM_ADDR_BITS+2:3];

// Kernel control
reg  kernel_start;
wire kernel_done;

// -------------------------------------------------------
// UART TX
// -------------------------------------------------------
reg [7:0]  tx_data;
reg        tx_start;
reg        tx_busy;
reg [1:0]  tx_state;
reg [7:0]  tx_baud_cnt;
reg [2:0]  tx_bit_cnt;
reg [7:0]  tx_shift;

always @(posedge clk) begin
    tx_start <= 0; // auto-clear
    case (tx_state)
        0: begin
            tx <= 1;
            tx_busy <= 0;
            if (tx_start) begin
                tx_shift    <= tx_data;
                tx_baud_cnt <= BAUD_DIV - 1;
                tx_state    <= 1;
                tx_busy     <= 1;
                tx          <= 0;
            end
        end
        1: begin // start bit
            if (tx_baud_cnt == 0) begin
                tx_baud_cnt <= BAUD_DIV - 1;
                tx_bit_cnt  <= 0;
                tx_state    <= 2;
                tx          <= tx_shift[0];
                tx_shift    <= {1'b1, tx_shift[7:1]};
            end else tx_baud_cnt <= tx_baud_cnt - 1;
        end
        2: begin // data bits
            if (tx_baud_cnt == 0) begin
                tx_baud_cnt <= BAUD_DIV - 1;
                if (tx_bit_cnt == 7) begin
                    tx_state <= 3;
                    tx       <= 1;
                end else begin
                    tx         <= tx_shift[0];
                    tx_shift   <= {1'b1, tx_shift[7:1]};
                    tx_bit_cnt <= tx_bit_cnt + 1;
                end
            end else tx_baud_cnt <= tx_baud_cnt - 1;
        end
        3: begin // stop bit
            if (tx_baud_cnt == 0) begin
                tx_state <= 0;
                tx_busy  <= 0;
            end else tx_baud_cnt <= tx_baud_cnt - 1;
        end
    endcase
end

// -------------------------------------------------------
// Main FSM
// -------------------------------------------------------
localparam S_WAIT  = 3'd0; // wait a bit for kernel to be ready
localparam S_START = 3'd1; // pulse start
localparam S_RUN   = 3'd2; // wait for done
localparam S_SEND  = 3'd3; // send 8 output bytes
localparam S_DONE  = 3'd4; // finished

reg [2:0]  state;
reg [23:0] wait_cnt;
reg [63:0] tx_buf;
reg [3:0]  tx_bytes_left;
reg [2:0]  tx_byte_idx;

// Output base: 0x4000 bytes = word 0x800
localparam OUTPUT_WORD_ADDR = 12'h800;

always @(posedge clk) begin
    kernel_start <= 0;
    M_DataRdy    <= 2'b00;

    // Kernel memory bus
    if (Mout_oe_ram != 2'b00) begin
        M_Rdata_ram <= mem[bram_addr];
        M_DataRdy   <= Mout_oe_ram;
    end
    if (Mout_we_ram != 2'b00) begin
        mem[bram_addr] <= Mout_Wdata_ram;
    end

    case (state)
        S_WAIT: begin
            led <= 1;
            if (wait_cnt == 24'd10_000_000) begin // wait 1 second
                state <= S_START;
            end else wait_cnt <= wait_cnt + 1;
        end

        S_START: begin
            kernel_start <= 1;
            state        <= S_RUN;
        end

        S_RUN: begin
            if (kernel_done) begin
                tx_buf        <= mem[OUTPUT_WORD_ADDR];
                tx_bytes_left <= 8;
                tx_byte_idx   <= 0;
                state         <= S_SEND;
            end
        end

        S_SEND: begin
            if (!tx_busy && !tx_start && tx_bytes_left > 0) begin
                case (tx_byte_idx)
                    0: tx_data <= tx_buf[7:0];
                    1: tx_data <= tx_buf[15:8];
                    2: tx_data <= tx_buf[23:16];
                    3: tx_data <= tx_buf[31:24];
                    4: tx_data <= tx_buf[39:32];
                    5: tx_data <= tx_buf[47:40];
                    6: tx_data <= tx_buf[55:48];
                    7: tx_data <= tx_buf[63:56];
                endcase
                tx_start      <= 1;
                tx_byte_idx   <= tx_byte_idx + 1;
                tx_bytes_left <= tx_bytes_left - 1;
                if (tx_bytes_left == 1)
                    state <= S_DONE;
            end
        end

        S_DONE: begin
            led <= 0; // LED on (active low)
        end
    endcase
end

// -------------------------------------------------------
// Hardcoded memref descriptors (batch=1, all zeros input)
// -------------------------------------------------------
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
    .P0                (P0_VAL),
    .P1                (P1_VAL),
    .P2                (P2_VAL),
    .P3                (P3_VAL),
    .P4                (P4_VAL),
    .P5                (P5_VAL),
    .P6                (P6_VAL),
    .P7                (P7_VAL),
    .P8                (P8_VAL),
    .P9                (P9_VAL),
    .P10               (P10_VAL),
    .P11               (P11_VAL),
    .P12               (P12_VAL),
    .P13               (P13_VAL),
    .P14               (P14_VAL),
    .P15               (P15_VAL),
    .P16               (P16_VAL),
    .P17               (P17_VAL),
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
