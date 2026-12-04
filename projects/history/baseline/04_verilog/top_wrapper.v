// top_wrapper.v
// Wraps Bambu-generated forward_kernel accelerator with BRAM memory
// Input tensor:  4x1x32x32 float32 = 4096 floats = 16384 bytes
// Output tensor: 4x2 float32       = 8 floats   = 32 bytes
// Memory map (byte addresses):
//   0x00000000 - 0x00003FFF : input tensor  (16384 bytes)
//   0x00004000 - 0x0000401F : output tensor (32 bytes)
// BRAM is 64-bit wide (matching Bambu's 2-channel memory bus)

module top_wrapper (
    input  wire clock,
    input  wire reset,
    input  wire start,
    output wire done
);

    // -----------------------------------------------------------
    // BRAM: 64-bit wide, 4096 entries = 32KB
    // -----------------------------------------------------------
    parameter BRAM_DEPTH    = 4096;
    parameter BRAM_ADDR_BITS = 12;

    reg [63:0] mem [0:BRAM_DEPTH-1];

    // Memory bus signals
    wire [1:0]  Mout_oe_ram;
    wire [1:0]  Mout_we_ram;
    wire [63:0] Mout_addr_ram;
    wire [63:0] Mout_Wdata_ram;
    wire [11:0] Mout_data_ram_size;
    reg  [63:0] M_Rdata_ram;
    reg  [1:0]  M_DataRdy;

    // Word address (64-bit words, byte address >> 3)
    wire [BRAM_ADDR_BITS-1:0] bram_addr = Mout_addr_ram[BRAM_ADDR_BITS+2:3];

    always @(posedge clock) begin
        M_DataRdy <= 2'b00;
        if (Mout_oe_ram != 2'b00) begin
            M_Rdata_ram <= mem[bram_addr];
            M_DataRdy   <= Mout_oe_ram;
        end
        if (Mout_we_ram != 2'b00) begin
            mem[bram_addr] <= Mout_Wdata_ram;
        end
    end

    // -----------------------------------------------------------
    // Hardcoded memref descriptors
    // Input:  4x1x32x32, strides=[1024,1024,32,1], offset=0
    // Output: 4x2,       strides=[2,1],            offset=0
    // -----------------------------------------------------------
    localparam [31:0] P0_VAL  = 32'h0000_0000; // input alloc base
    localparam [31:0] P1_VAL  = 32'h0000_0000; // input aligned ptr
    localparam [63:0] P2_VAL  = 64'd0;          // offset
    localparam [63:0] P3_VAL  = 64'd4;          // size[0]
    localparam [63:0] P4_VAL  = 64'd1;          // size[1]
    localparam [63:0] P5_VAL  = 64'd32;         // size[2]
    localparam [63:0] P6_VAL  = 64'd32;         // size[3]
    localparam [63:0] P7_VAL  = 64'd1024;       // stride[0]
    localparam [63:0] P8_VAL  = 64'd1024;       // stride[1]
    localparam [63:0] P9_VAL  = 64'd32;         // stride[2]
    localparam [63:0] P10_VAL = 64'd1;          // stride[3]

    localparam [31:0] P11_VAL = 32'h0000_4000; // output alloc base
    localparam [31:0] P12_VAL = 32'h0000_4000; // output aligned ptr
    localparam [63:0] P13_VAL = 64'd0;          // offset
    localparam [63:0] P14_VAL = 64'd4;          // size[0]
    localparam [63:0] P15_VAL = 64'd2;          // size[1]
    localparam [63:0] P16_VAL = 64'd2;          // stride[0]
    localparam [63:0] P17_VAL = 64'd1;          // stride[1]

    // -----------------------------------------------------------
    // Instantiate accelerator
    // -----------------------------------------------------------
    forward_kernel fk (
        .clock             (clock),
        .reset             (reset),
        .start_port        (start),
        .done_port         (done),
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
