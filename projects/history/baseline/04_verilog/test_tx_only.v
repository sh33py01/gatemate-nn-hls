module test_tx_only(input clk, output reg tx = 1, output reg led = 1);
localparam BAUD_DIV = 174;   // 10 MHz / 57600 = 173.6

// ---------- UART TX ----------
reg [1:0] tx_state = 0;
reg [7:0] tx_cnt = 0;
reg [2:0] tx_bit_idx = 0;
reg [7:0] tx_shift = 0;
reg       tx_start = 0;      // driven ONLY by main FSM
reg [7:0] tx_byte = 0;
wire      tx_busy = (tx_state != 0);

always @(posedge clk) begin
    case (tx_state)
        0: begin
            tx <= 1;
            if (tx_start) begin
                tx_shift   <= tx_byte;
                tx_cnt     <= BAUD_DIV - 1;
                tx_bit_idx <= 0;
                tx_state   <= 1;
            end
        end
        1: begin                                   // start bit
            tx <= 0;
            if (tx_cnt == 0) begin tx_cnt <= BAUD_DIV - 1; tx_state <= 2; end
            else tx_cnt <= tx_cnt - 1;
        end
        2: begin                                   // data bits, LSB first
            tx <= tx_shift[0];
            if (tx_cnt == 0) begin
                tx_shift <= {1'b1, tx_shift[7:1]};
                tx_cnt   <= BAUD_DIV - 1;
                if (tx_bit_idx == 7) tx_state <= 3;
                else tx_bit_idx <= tx_bit_idx + 1;
            end else tx_cnt <= tx_cnt - 1;
        end
        3: begin                                   // stop bit
            tx <= 1;
            if (tx_cnt == 0) tx_state <= 0;
            else tx_cnt <= tx_cnt - 1;
        end
    endcase
end

// ---------- byte table ----------
function [7:0] get_byte(input [2:0] idx);
    case (idx)
        0: get_byte = 8'h33; 1: get_byte = 8'h33;
        2: get_byte = 8'h33; 3: get_byte = 8'h3F;   // 0.7f
        4: get_byte = 8'h9A; 5: get_byte = 8'h99;
        6: get_byte = 8'h99; 7: get_byte = 8'h3E;   // 0.3f
    endcase
endfunction

// ---------- main FSM: burst of 8 bytes every 1 s ----------
reg       state = 0;
reg [23:0] wait_cnt = 0;     // 10_000_000 < 2^24
reg [2:0] idx = 0;

always @(posedge clk) begin
    tx_start <= 0;                                 // default: single-cycle pulse
    case (state)
        0: if (wait_cnt == 24'd9_999_999) begin
               wait_cnt <= 0;
               idx      <= 0;
               led      <= ~led;                   // D1 toggles each burst
               state    <= 1;
           end else wait_cnt <= wait_cnt + 1;
        1: if (!tx_busy && !tx_start) begin         // !tx_start covers the 1-cycle latency
               tx_byte  <= get_byte(idx);
               tx_start <= 1;
               idx      <= idx + 1;
               if (idx == 7) state <= 0;
           end
    endcase
end
endmodule