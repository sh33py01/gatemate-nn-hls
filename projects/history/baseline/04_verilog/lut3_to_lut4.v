// lut3_to_lut4.v
// Convert CC_LUT3 -> CC_LUT4 by tying I3=0 and expanding INIT from 8 to 16 bits
// When I3=0, LUT4 behaves identically to LUT3 (lower 8 bits of INIT are used)
// INIT[15:8] = INIT[7:0] (duplicate for I3=1 case, doesn't matter)

module CC_LUT3 (output O, input I0, I1, I2);
    parameter [7:0] INIT = 8'h00;
    CC_LUT4 #(.INIT({INIT, INIT})) _TECHMAP_REPLACE_ (
        .O(O),
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(1'b0)
    );
endmodule
