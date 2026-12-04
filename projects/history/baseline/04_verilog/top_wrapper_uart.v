// top_wrapper_uart.v
// Wraps forward_kernel accelerator with BRAM + UART interface
//
// Protocol:
//   PC -> FPGA: send exactly 4096 bytes (input tensor 1x1x32x32 float32)
//               FPGA writes them into BRAM starting at address 0
//   FPGA:       auto-starts inference once all input received
//               waits for done_port
//   FPGA -> PC: sends 8 bytes (output tensor 1x2 float32)
//               LED turns on when done
//
// Pin assignments (GateMate eval board V3.2A):
//   clk  -> IO_SB_A8  (10 MHz oscillator)
//   rx   -> IO_NB_A2  (UART RX from PC)
//   tx   -> IO_NB_A1  (UART TX to PC)
//   led  -> IO_EB_B1  (D1 LED, active low)
//
// Clock: 10 MHz
// Baud:  115200 -> divider = 10000000/115200 = 86 (0.2% error)

module top_wrapper_uart (
    input  wire clk,    // 10 MHz
    input  wire rx,     // UART RX
    output reg  tx,     // UART TX
    output reg  led     // active low LED
);

    // -------------------------------------------------------
    // Parameters
    // -------------------------------------------------------
    parameter BAUD_DIV    = 173;       // 10MHz / 115200
    parameter INPUT_BYTES = 4096;     // 1x1x32x32 x 4 bytes
    parameter OUTPUT_BYTES = 8;       // 1x2 x 4 bytes

    // -------------------------------------------------------
    // BRAM: 64-bit wide, 4096 entries = 32KB
    // -------------------------------------------------------
    parameter BRAM_DEPTH     = 4096;
    parameter BRAM_ADDR_BITS = 12;

    reg [63:0] mem [0:BRAM_DEPTH-1];

    // Memory bus from forward_kernel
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
    // UART RX
    // -------------------------------------------------------
    reg [7:0]  rx_data;
    reg        rx_valid;
    reg [3:0]  rx_state;
    reg [7:0]  rx_baud_cnt;
    reg [2:0]  rx_bit_cnt;
    reg [7:0]  rx_shift;
    reg        rx_sync0, rx_sync1, rx_prev;

    always @(posedge clk) begin
        rx_sync0 <= rx;
        rx_sync1 <= rx_sync0;
        rx_prev  <= rx_sync1;
        rx_valid <= 0;

        case (rx_state)
            0: begin // idle, wait for start bit (high->low)
                if (rx_prev && !rx_sync1) begin
                    rx_baud_cnt <= BAUD_DIV/2; // sample mid-bit
                    rx_state    <= 1;
                end
            end
            1: begin // start bit
                if (rx_baud_cnt == 0) begin
                    rx_baud_cnt <= BAUD_DIV - 1;
                    rx_state    <= 2;
                    rx_bit_cnt  <= 0;
                end else rx_baud_cnt <= rx_baud_cnt - 1;
            end
            2: begin // data bits
                if (rx_baud_cnt == 0) begin
                    rx_shift    <= {rx_sync1, rx_shift[7:1]}; // LSB first
                    rx_baud_cnt <= BAUD_DIV - 1;
                    if (rx_bit_cnt == 7) begin
                        rx_state <= 3;
                    end else rx_bit_cnt <= rx_bit_cnt + 1;
                end else rx_baud_cnt <= rx_baud_cnt - 1;
            end
            3: begin // stop bit
                if (rx_baud_cnt == 0) begin
                    rx_data  <= rx_shift;
                    rx_valid <= 1;
                    rx_state <= 0;
                end else rx_baud_cnt <= rx_baud_cnt - 1;
            end
            default: rx_state <= 0;
        endcase
    end

    // -------------------------------------------------------
    // UART TX
    // -------------------------------------------------------
    reg [7:0]  tx_data;
    reg        tx_start;
    reg        tx_busy;
    reg [3:0]  tx_state;
    reg [7:0]  tx_baud_cnt;
    reg [2:0]  tx_bit_cnt;
    reg [7:0]  tx_shift;

    always @(posedge clk) begin
        case (tx_state)
            0: begin // idle
                tx <= 1;
                if (tx_start) begin
                    tx_shift    <= tx_data;
                    tx_baud_cnt <= BAUD_DIV - 1;
                    tx_state    <= 1;
                    tx_busy     <= 1;
                    tx          <= 0; // start bit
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
                        tx       <= 1; // stop bit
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
            default: tx_state <= 0;
        endcase
    end

    // -------------------------------------------------------
    // Main FSM
    // -------------------------------------------------------
    // States
    localparam S_RECV   = 3'd0; // receiving input bytes via UART
    localparam S_START  = 3'd1; // pulse kernel start
    localparam S_RUN    = 3'd2; // wait for kernel done
    localparam S_SEND   = 3'd3; // sending output bytes via UART
    localparam S_DONE   = 3'd4; // finished, LED on

    reg [2:0]  state;
    reg [12:0] byte_cnt;  // up to 4096
    reg [2:0]  byte_phase; // which byte of the 8-byte word we're writing

    // Write input bytes into BRAM byte by byte
    // BRAM is 64-bit; pack 8 bytes into one word
    reg [63:0] bram_write_buf;
    reg [BRAM_ADDR_BITS-1:0] bram_write_addr;
    reg        bram_we;

    // Read output bytes from BRAM
    // Output base address: 0x4000 bytes = word address 0x800
    localparam OUTPUT_WORD_ADDR = 12'h800; // 0x4000 / 8 = 0x800
    reg [63:0] tx_buf;
    reg [2:0]  tx_byte_idx;
    reg [2:0]  tx_bytes_left;

    always @(posedge clk) begin
        tx_start <= 0;
        bram_we  <= 0;
        kernel_start <= 0;
        M_DataRdy <= 2'b00;

        // BRAM read for kernel
        if (Mout_oe_ram != 2'b00) begin
            M_Rdata_ram <= mem[bram_addr];
            M_DataRdy   <= Mout_oe_ram;
        end

        // BRAM write for kernel
        if (Mout_we_ram != 2'b00) begin
            mem[bram_addr] <= Mout_Wdata_ram;
        end

        // BRAM write from UART (higher priority when in RECV state)
        if (bram_we) begin
            mem[bram_write_addr] <= bram_write_buf;
        end

        case (state)
            S_RECV: begin
                led <= 1; // LED off during receive
                if (rx_valid) begin
                    // Pack byte into 64-bit buffer (little-endian)
                    case (byte_phase)
                        0: bram_write_buf[7:0]   <= rx_data;
                        1: bram_write_buf[15:8]  <= rx_data;
                        2: bram_write_buf[23:16] <= rx_data;
                        3: bram_write_buf[31:24] <= rx_data;
                        4: bram_write_buf[39:32] <= rx_data;
                        5: bram_write_buf[47:40] <= rx_data;
                        6: bram_write_buf[55:48] <= rx_data;
                        7: begin
                            bram_write_buf[63:56] <= rx_data;
                            bram_we               <= 1;
                            bram_write_addr       <= byte_cnt[12:3];
                        end
                    endcase
                    byte_phase <= byte_phase + 1;
                    byte_cnt   <= byte_cnt + 1;
                    if (byte_cnt == INPUT_BYTES - 1) begin
                        state      <= S_START;
                        byte_cnt   <= 0;
                        byte_phase <= 0;
                    end
                end
            end

            S_START: begin
                kernel_start <= 1;
                state        <= S_RUN;
            end

            S_RUN: begin
                if (kernel_done) begin
                    // Load output word from BRAM
                    tx_buf       <= mem[OUTPUT_WORD_ADDR];
                    tx_byte_idx  <= 0;
                    tx_bytes_left <= OUTPUT_BYTES;
                    state        <= S_SEND;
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
                    if (tx_bytes_left == 1) begin
                        state <= S_DONE;
                    end
                end
            end

            S_DONE: begin
                led <= 0; // LED on (active low) when done
            end

            default: state <= S_RECV;
        endcase
    end

    // -------------------------------------------------------
    // Hardcoded memref descriptors (batch=1)
    // Input:  1x1x32x32, strides=[1024,1024,32,1], offset=0
    // Output: 1x2,       strides=[2,1],            offset=0
    // -------------------------------------------------------
    localparam [31:0] P0_VAL  = 32'h0000_0000;
    localparam [31:0] P1_VAL  = 32'h0000_0000;
    localparam [63:0] P2_VAL  = 64'd0;
    localparam [63:0] P3_VAL  = 64'd1;   // size[0] = 1 (batch)
    localparam [63:0] P4_VAL  = 64'd1;   // size[1]
    localparam [63:0] P5_VAL  = 64'd32;  // size[2]
    localparam [63:0] P6_VAL  = 64'd32;  // size[3]
    localparam [63:0] P7_VAL  = 64'd1024;// stride[0]
    localparam [63:0] P8_VAL  = 64'd1024;// stride[1]
    localparam [63:0] P9_VAL  = 64'd32;  // stride[2]
    localparam [63:0] P10_VAL = 64'd1;   // stride[3]

    localparam [31:0] P11_VAL = 32'h0000_4000;
    localparam [31:0] P12_VAL = 32'h0000_4000;
    localparam [63:0] P13_VAL = 64'd0;
    localparam [63:0] P14_VAL = 64'd1;   // size[0] = 1
    localparam [63:0] P15_VAL = 64'd2;   // size[1]
    localparam [63:0] P16_VAL = 64'd2;   // stride[0]
    localparam [63:0] P17_VAL = 64'd1;   // stride[1]

    // -------------------------------------------------------
    // Instantiate accelerator
    // -------------------------------------------------------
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
