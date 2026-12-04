// top_pll.v -- MyNet UART top clocked by a GateMate PLL instead of the 10 MHz oscillator.
// The PLL multiplies the 10 MHz board clock (IO_SB_A8) to PLL_MHZ; the UART divider and the
// quiet timeout are scaled to the new clock. Same pins and protocol as top_uart (top_uart.ccf).
// nextpnr derives the timing constraint from the PLL output frequency.
//   18 MHz: BAUD_DIV = 18e6/57600 = 312 (-0.2 %), QUIET = 0.1 s = 1_800_000 cycles
module top_pll #(
    parameter PLL_MHZ   = "18.0",
    parameter BAUD_DIV  = 312,
    parameter QUIET     = 1_800_000,
    parameter IN_BYTES  = 4096,
    parameter OUT_WORDS = 1
)(
    input  wire clk,          // 10 MHz board oscillator
    input  wire rx,
    output wire tx,
    output wire led
);
    wire clk_fast;
    CC_PLL #(
        .REF_CLK("10.0"), .OUT_CLK(PLL_MHZ), .PERF_MD("ECONOMY"),
        .LOCK_REQ(1), .CLK270_DOUB(0), .CLK180_DOUB(0)
    ) pll (
        .CLK_REF(clk), .CLK_FEEDBACK(1'b0), .USR_CLK_REF(1'b0),
        .USR_LOCKED_STDY_RST(1'b0), .USR_PLL_LOCKED_STDY(), .USR_PLL_LOCKED(),
        .CLK270(), .CLK180(), .CLK90(), .CLK0(clk_fast), .CLK_REF_OUT()
    );
    // top_uart holds everything in reset for 65536 cycles after configuration (3.6 ms at 18 MHz),
    // long enough for the PLL to lock.
    top_uart #(.BAUD_DIV(BAUD_DIV), .QUIET(QUIET), .IN_BYTES(IN_BYTES), .OUT_WORDS(OUT_WORDS))
        u (.clk(clk_fast), .rx(rx), .tx(tx), .led(led));
endmodule
