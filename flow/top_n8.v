// top_n8.v -- UART top for the narrow MyNet (mynet_narrow.py): same pins, protocol and 10 MHz clock
// as top_uart, but the input image is 1x1x32x32 int8 = 1024 bytes (10-bit version: int16 = 2048).
//   build: TOP=top_n8 EXTRA_V=$(pwd)/hw/flow/top_n8.v KDIR=... bash hw/flow/build_board.sh
module top_n8 #(
    parameter IN_BYTES = 1024
)(
    input  wire clk,
    input  wire rx,
    output wire tx,
    output wire led
);
    top_uart #(.IN_BYTES(IN_BYTES), .OUT_WORDS(1)) u (.clk(clk), .rx(rx), .tx(tx), .led(led));
endmodule
