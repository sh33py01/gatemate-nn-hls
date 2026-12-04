// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63 - Date 2026-12-01T22:02:05
// Bambu executed with: bambu -v2 --compiler=I386_CLANG16 --target-file=/workspaces/soda-benchmarks/tutorials/pytorch/hw/gatemate_CCGM1A1.xml --clock-period=10 --experimental-setup=BAMBU-BALANCED-MP --channels-number=2 --memory-allocation-policy=ALL_BRAM --top-fname=forward /workspaces/soda-benchmarks/tutorials/pytorch/narrow_probe3/M16/05.ll 
// 
// Send any bug to: panda-info@polimi.it
// ************************************************************************
// The following text holds for all the components tagged with PANDA_LGPLv3.
// They are all part of the BAMBU/PANDA IP LIBRARY.
// This library is free software; you can redistribute it and/or
// modify it under the terms of the GNU Lesser General Public
// License as published by the Free Software Foundation; either
// version 3 of the License, or (at your option) any later version.
// 
// This library is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
// Lesser General Public License for more details.
// 
// You should have received a copy of the GNU Lesser General Public
// License along with the PandA framework; see the files COPYING.LIB
// If not, see <http://www.gnu.org/licenses/>.
// ************************************************************************


`ifdef __ICARUS__
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VERILATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef MODEL_TECH
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VCS
  `define _SIM_HAVE_CLOG2
`endif
`ifdef NCVERILOG
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_SIMULATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_ISIM
  `define _SIM_HAVE_CLOG2
`endif

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>, Christian Pilato <christian.pilato@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module constant_value(out1);
  parameter BITSIZE_out1=1,
    value=1'b0;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = value;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module register_SE(clock,
  reset,
  in1,
  wenable,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input wenable;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock)
    if (wenable)
      reg_out1 <= in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module register_STD(clock,
  reset,
  in1,
  wenable,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input wenable;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock)
    reg_out1 <= in1;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_DISTRAM_NN_SDS(clock,
  reset,
  in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  out1,
  sel_LOAD,
  sel_STORE,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  Sin_Rdata_ram,
  Sout_Rdata_ram,
  S_data_ram_size,
  Sin_DataRdy,
  Sout_DataRdy,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_S_oe_ram=1, PORTSIZE_S_oe_ram=2,
    BITSIZE_S_we_ram=1, PORTSIZE_S_we_ram=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_S_addr_ram=1, PORTSIZE_S_addr_ram=2,
    BITSIZE_S_Wdata_ram=8, PORTSIZE_S_Wdata_ram=2,
    BITSIZE_Sin_Rdata_ram=8, PORTSIZE_Sin_Rdata_ram=2,
    BITSIZE_Sout_Rdata_ram=8, PORTSIZE_Sout_Rdata_ram=2,
    BITSIZE_S_data_ram_size=1, PORTSIZE_S_data_ram_size=2,
    BITSIZE_Sin_DataRdy=1, PORTSIZE_Sin_DataRdy=2,
    BITSIZE_Sout_DataRdy=1, PORTSIZE_Sout_DataRdy=2,
    MEMORY_INIT_file="array.mem",
    n_elements=1,
    data_size=32,
    address_space_begin=0,
    address_space_rangesize=4,
    BUS_PIPELINED=1,
    PRIVATE_MEMORY=0,
    READ_ONLY_MEMORY=0,
    USE_SPARSE_MEMORY=1,
    ALIGNMENT=32,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_S_oe_ram-1:0] S_oe_ram;
  input [PORTSIZE_S_we_ram-1:0] S_we_ram;
  input [(PORTSIZE_S_addr_ram*BITSIZE_S_addr_ram)+(-1):0] S_addr_ram;
  input [(PORTSIZE_S_Wdata_ram*BITSIZE_S_Wdata_ram)+(-1):0] S_Wdata_ram;
  input [(PORTSIZE_Sin_Rdata_ram*BITSIZE_Sin_Rdata_ram)+(-1):0] Sin_Rdata_ram;
  input [(PORTSIZE_S_data_ram_size*BITSIZE_S_data_ram_size)+(-1):0] S_data_ram_size;
  input [PORTSIZE_Sin_DataRdy-1:0] Sin_DataRdy;
  input [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  input [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  input [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  input [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  input [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  input [(PORTSIZE_proxy_in4r*BITSIZE_proxy_in4r)+(-1):0] proxy_in4r;
  input [(PORTSIZE_proxy_in4w*BITSIZE_proxy_in4w)+(-1):0] proxy_in4w;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  
  `ifndef _SIM_HAVE_CLOG2
      function integer log2;
        input integer value;
        integer temp_value;
        begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
        end
      endfunction
  `endif
  parameter n_byte_on_databus = ALIGNMENT/8;
  parameter nbit_addr_r = BITSIZE_in2r > BITSIZE_proxy_in2r ? BITSIZE_in2r : BITSIZE_proxy_in2r;
  parameter nbit_addr_w = BITSIZE_in2w > BITSIZE_proxy_in2w ? BITSIZE_in2w : BITSIZE_proxy_in2w;
  `ifdef _SIM_HAVE_CLOG2
    localparam nbit_read_addr = n_elements == 1 ? 1 : $clog2(n_elements);
    localparam nbits_byte_offset = n_byte_on_databus<=1 ? 0 : $clog2(n_byte_on_databus);
  `else
    localparam nbit_read_addr = n_elements == 1 ? 1 : log2(n_elements);
    localparam nbits_byte_offset = n_byte_on_databus<=1 ? 0 : log2(n_byte_on_databus);
  `endif
  parameter max_n_writes = PORTSIZE_sel_STORE;
  parameter max_n_reads = PORTSIZE_sel_LOAD;
  
  wire [max_n_writes-1:0] bram_write;
  
  wire [nbit_read_addr*max_n_reads-1:0] memory_addr_a_r;
  wire [nbit_read_addr*max_n_writes-1:0] memory_addr_a_w;
  
  wire [data_size*max_n_writes-1:0] din_value_aggregated;
  wire [data_size*max_n_reads-1:0] dout_a;
  wire [nbit_addr_r*max_n_reads-1:0] tmp_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] tmp_addr_w;
  wire [nbit_addr_r*max_n_reads-1:0] relative_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] relative_addr_w;
  integer index2;
  
  reg [data_size-1:0] memory [0:n_elements-1] /* synthesis syn_ramstyle = "no_rw_check" */;
  
  initial
  begin
    $readmemb(MEMORY_INIT_file,memory,0,n_elements-1);
  end
  
  generate
  genvar ind2_r;
  for (ind2_r=0; ind2_r<max_n_reads; ind2_r=ind2_r+1)
    begin : Lind2_r
      assign tmp_addr_r[(ind2_r+1)*nbit_addr_r-1:ind2_r*nbit_addr_r] = (proxy_sel_LOAD[ind2_r] && proxy_in4r[ind2_r]) ? proxy_in2r[(ind2_r+1)*BITSIZE_proxy_in2r-1:ind2_r*BITSIZE_proxy_in2r] : in2r[(ind2_r+1)*BITSIZE_in2r-1:ind2_r*BITSIZE_in2r];
    end
  endgenerate
  
  generate
  genvar ind2_w;
  for (ind2_w=0; ind2_w<max_n_writes; ind2_w=ind2_w+1)
    begin : Lind2_w
      assign tmp_addr_w[(ind2_w+1)*nbit_addr_w-1:ind2_w*nbit_addr_w] = (proxy_sel_STORE[ind2_w] && proxy_in4w[ind2_w]) ? proxy_in2w[(ind2_w+1)*BITSIZE_proxy_in2w-1:ind2_w*BITSIZE_proxy_in2w] : in2w[(ind2_w+1)*BITSIZE_in2w-1:ind2_w*BITSIZE_in2w];
    end
  endgenerate
  
  generate
  genvar i6_r;
    for (i6_r=0; i6_r<max_n_reads; i6_r=i6_r+1)
    begin : L6_r
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r] = tmp_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r];
      else
        assign relative_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r] = tmp_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i6_w;
    for (i6_w=0; i6_w<max_n_writes; i6_w=i6_w+1)
    begin : L6_w
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w] = tmp_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w];
      else
        assign relative_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w] = tmp_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i7_r;
    for (i7_r=0; i7_r<max_n_reads; i7_r=i7_r+1)
    begin : L7_A_r
      if (n_elements==1)
        assign memory_addr_a_r[(i7_r+1)*nbit_read_addr-1:i7_r*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_r[(i7_r+1)*nbit_read_addr-1:i7_r*nbit_read_addr] = relative_addr_r[nbit_read_addr+nbits_byte_offset-1+i7_r*nbit_addr_r:nbits_byte_offset+i7_r*nbit_addr_r];
    end
  endgenerate
  
  generate
  genvar i7_w;
    for (i7_w=0; i7_w<max_n_writes; i7_w=i7_w+1)
    begin : L7_A_w
      if (n_elements==1)
        assign memory_addr_a_w[(i7_w+1)*nbit_read_addr-1:i7_w*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_w[(i7_w+1)*nbit_read_addr-1:i7_w*nbit_read_addr] = relative_addr_w[nbit_read_addr+nbits_byte_offset-1+i7_w*nbit_addr_w:nbits_byte_offset+i7_w*nbit_addr_w];
    end
  endgenerate
  
  generate
  genvar i14;
    for (i14=0; i14<max_n_writes; i14=i14+1)
    begin : L14
      assign din_value_aggregated[(i14+1)*data_size-1:i14*data_size] = (proxy_sel_STORE[i14] && proxy_in4w[i14]) ? proxy_in1[(i14+1)*BITSIZE_proxy_in1-1:i14*BITSIZE_proxy_in1] : in1[(i14+1)*BITSIZE_in1-1:i14*BITSIZE_in1];
    end
  endgenerate
  
  generate
  genvar i11;
    for (i11=0; i11<max_n_reads; i11=i11+1)
    begin : asynchronous_read
      assign dout_a[data_size*i11+:data_size] = memory[memory_addr_a_r[nbit_read_addr*i11+:nbit_read_addr]];
    end
  endgenerate
  
  generate if(READ_ONLY_MEMORY==0)
    always @(posedge clock)
    begin
      for (index2=0; index2<max_n_writes; index2=index2+1)
      begin
        if(bram_write[index2])
          memory[memory_addr_a_w[nbit_read_addr*index2+:nbit_read_addr]] <= din_value_aggregated[data_size*index2+:data_size];
      end
    end
  endgenerate
  
  generate
  genvar i21;
    for (i21=0; i21<max_n_writes; i21=i21+1)
    begin : L21
        assign bram_write[i21] = (sel_STORE[i21] && in4w[i21]) || (proxy_sel_STORE[i21] && proxy_in4w[i21]);
    end
  endgenerate
  
  generate
  genvar i20;
    for (i20=0; i20<max_n_reads; i20=i20+1)
    begin : L20
      assign out1[(i20+1)*BITSIZE_out1-1:i20*BITSIZE_out1] = dout_a[(i20+1)*data_size-1:i20*data_size];
      assign proxy_out1[(i20+1)*BITSIZE_proxy_out1-1:i20*BITSIZE_proxy_out1] = dout_a[(i20+1)*data_size-1:i20*data_size];
    end
  endgenerate
  assign Sout_Rdata_ram =Sin_Rdata_ram;
  assign Sout_DataRdy = Sin_DataRdy;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ADDRESS_DECODING_LOGIC_NN(clock,
  reset,
  in1,
  in2,
  in3,
  out1,
  sel_LOAD,
  sel_STORE,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  Sin_Rdata_ram,
  Sout_Rdata_ram,
  S_data_ram_size,
  Sin_DataRdy,
  Sout_DataRdy,
  proxy_in1,
  proxy_in2,
  proxy_in3,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1,
  dout_a,
  dout_b,
  memory_addr_a,
  memory_addr_b,
  din_value_aggregated_swapped,
  be_swapped,
  bram_write);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_S_oe_ram=1, PORTSIZE_S_oe_ram=2,
    BITSIZE_S_we_ram=1, PORTSIZE_S_we_ram=2,
    BITSIZE_Sin_DataRdy=1, PORTSIZE_Sin_DataRdy=2,
    BITSIZE_Sout_DataRdy=1, PORTSIZE_Sout_DataRdy=2,
    BITSIZE_S_addr_ram=1, PORTSIZE_S_addr_ram=2,
    BITSIZE_S_Wdata_ram=8, PORTSIZE_S_Wdata_ram=2,
    BITSIZE_Sin_Rdata_ram=8, PORTSIZE_Sin_Rdata_ram=2,
    BITSIZE_Sout_Rdata_ram=8, PORTSIZE_Sout_Rdata_ram=2,
    BITSIZE_S_data_ram_size=1, PORTSIZE_S_data_ram_size=2,
    address_space_begin=0,
    address_space_rangesize=4,
    BUS_PIPELINED=1,
    BRAM_BITSIZE=32,
    PRIVATE_MEMORY=0,
    READ_ONLY_MEMORY=0,
    USE_SPARSE_MEMORY=1,
    HIGH_LATENCY=0,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2=1, PORTSIZE_proxy_in2=2,
    BITSIZE_proxy_in3=1, PORTSIZE_proxy_in3=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2,
    BITSIZE_dout_a=1, PORTSIZE_dout_a=2,
    BITSIZE_dout_b=1, PORTSIZE_dout_b=2,
    BITSIZE_memory_addr_a=1, PORTSIZE_memory_addr_a=2,
    BITSIZE_memory_addr_b=1, PORTSIZE_memory_addr_b=2,
    BITSIZE_din_value_aggregated_swapped=1, PORTSIZE_din_value_aggregated_swapped=2,
    BITSIZE_be_swapped=1, PORTSIZE_be_swapped=2,
    BITSIZE_bram_write=1, PORTSIZE_bram_write=2,
    nbit_read_addr=32,
    n_byte_on_databus=4,
    n_elements=4,
    max_n_reads=2,
    max_n_writes=2,
    max_n_rw=2;
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_S_oe_ram-1:0] S_oe_ram;
  input [PORTSIZE_S_we_ram-1:0] S_we_ram;
  input [(PORTSIZE_S_addr_ram*BITSIZE_S_addr_ram)+(-1):0] S_addr_ram;
  input [(PORTSIZE_S_Wdata_ram*BITSIZE_S_Wdata_ram)+(-1):0] S_Wdata_ram;
  input [(PORTSIZE_Sin_Rdata_ram*BITSIZE_Sin_Rdata_ram)+(-1):0] Sin_Rdata_ram;
  input [(PORTSIZE_S_data_ram_size*BITSIZE_S_data_ram_size)+(-1):0] S_data_ram_size;
  input [PORTSIZE_Sin_DataRdy-1:0] Sin_DataRdy;
  input [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  input [(PORTSIZE_proxy_in2*BITSIZE_proxy_in2)+(-1):0] proxy_in2;
  input [(PORTSIZE_proxy_in3*BITSIZE_proxy_in3)+(-1):0] proxy_in3;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  input [(PORTSIZE_dout_a*BITSIZE_dout_a)+(-1):0] dout_a;
  input [(PORTSIZE_dout_b*BITSIZE_dout_b)+(-1):0] dout_b;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  output [(PORTSIZE_memory_addr_a*BITSIZE_memory_addr_a)+(-1):0] memory_addr_a;
  output [(PORTSIZE_memory_addr_b*BITSIZE_memory_addr_b)+(-1):0] memory_addr_b;
  output [(PORTSIZE_din_value_aggregated_swapped*BITSIZE_din_value_aggregated_swapped)+(-1):0] din_value_aggregated_swapped;
  output [(PORTSIZE_be_swapped*BITSIZE_be_swapped)+(-1):0] be_swapped;
  output [PORTSIZE_bram_write-1:0] bram_write;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam nbit_addr = BITSIZE_S_addr_ram/*n_bytes ==  1 ? 1 : $clog2(n_bytes)*/;
    localparam nbits_byte_offset = n_byte_on_databus==1 ? 1 : $clog2(n_byte_on_databus);
    localparam nbits_address_space_rangesize = $clog2(address_space_rangesize);
  `else
    localparam nbit_addr = BITSIZE_S_addr_ram/*n_bytes ==  1 ? 1 : log2(n_bytes)*/;
    localparam nbits_address_space_rangesize = log2(address_space_rangesize);
    localparam nbits_byte_offset = n_byte_on_databus==1 ? 1 : log2(n_byte_on_databus);
  `endif
   localparam memory_bitsize = 2*BRAM_BITSIZE;
  
  function [n_byte_on_databus*max_n_writes-1:0] CONV;
    input [n_byte_on_databus*max_n_writes-1:0] po2;
  begin
    case (po2)
      1:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<1)-1;
      2:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<2)-1;
      4:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<4)-1;
      8:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<8)-1;
      16:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<16)-1;
      32:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<32)-1;
      64:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<64)-1;
      128:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<128)-1;
      256:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<256)-1;
      512:CONV=({{n_byte_on_databus*2-1{1'b0}},1'b1}<<512)-1;
      default:CONV=-1;
    endcase
  end
  endfunction
  
  wire [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] tmp_addr;
  wire [n_byte_on_databus*max_n_writes-1:0] conv_in;
  wire [n_byte_on_databus*max_n_writes-1:0] conv_out;
  wire [PORTSIZE_S_addr_ram-1:0] cs;
  wire [PORTSIZE_S_oe_ram-1:0] oe_ram_cs;
  wire [PORTSIZE_S_we_ram-1:0] we_ram_cs;
  wire [nbit_addr*max_n_rw-1:0] relative_addr;
  wire [memory_bitsize*max_n_writes-1:0] din_value_aggregated;
  wire [memory_bitsize*PORTSIZE_S_Wdata_ram-1:0] S_Wdata_ram_int;
  wire [memory_bitsize*max_n_reads-1:0] out1_shifted;
  wire [memory_bitsize*max_n_reads-1:0] dout;
  wire [nbits_byte_offset*max_n_rw-1:0] byte_offset;
  wire [n_byte_on_databus*max_n_writes-1:0] be;
  
  reg [PORTSIZE_S_we_ram-1:0] we_ram_cs_delayed;
  reg [PORTSIZE_S_oe_ram-1:0] oe_ram_cs_delayed;
  reg [PORTSIZE_S_oe_ram-1:0] oe_ram_cs_delayed_registered;
  reg [PORTSIZE_S_oe_ram-1:0] oe_ram_cs_delayed_registered1;
  reg [max_n_reads-1:0] delayed_swapped_bit;
  reg [max_n_reads-1:0] delayed_swapped_bit_registered;
  reg [max_n_reads-1:0] delayed_swapped_bit_registered1;
  reg [nbits_byte_offset*max_n_reads-1:0] delayed_byte_offset;
  reg [nbits_byte_offset*max_n_reads-1:0] delayed_byte_offset_registered;
  reg [nbits_byte_offset*max_n_reads-1:0] delayed_byte_offset_registered1;
  
  generate
  genvar ind2;
  for (ind2=0; ind2<PORTSIZE_in2; ind2=ind2+1)
    begin : Lind2
      assign tmp_addr[(ind2+1)*BITSIZE_in2-1:ind2*BITSIZE_in2] = (proxy_sel_LOAD[ind2]||proxy_sel_STORE[ind2]) ? proxy_in2[(ind2+1)*BITSIZE_proxy_in2-1:ind2*BITSIZE_proxy_in2] : in2[(ind2+1)*BITSIZE_in2-1:ind2*BITSIZE_in2];
    end
  endgenerate
  
  generate
  genvar i2;
    for (i2=0;i2<max_n_reads;i2=i2+1)
    begin : L_copy
        assign dout[(memory_bitsize/2)+memory_bitsize*i2-1:memory_bitsize*i2] = delayed_swapped_bit[i2] ? dout_a[(memory_bitsize/2)*(i2+1)-1:(memory_bitsize/2)*i2] : dout_b[(memory_bitsize/2)*(i2+1)-1:(memory_bitsize/2)*i2];
        assign dout[memory_bitsize*(i2+1)-1:memory_bitsize*i2+(memory_bitsize/2)] = delayed_swapped_bit[i2] ? dout_b[(memory_bitsize/2)*(i2+1)-1:(memory_bitsize/2)*i2] : dout_a[(memory_bitsize/2)*(i2+1)-1:(memory_bitsize/2)*i2];
        always @(posedge clock)
        begin
          if(HIGH_LATENCY == 0)
            delayed_swapped_bit[i2] <= !relative_addr[nbits_byte_offset+i2*nbit_addr-1];
          else if(HIGH_LATENCY == 1)
          begin
            delayed_swapped_bit_registered[i2] <= !relative_addr[nbits_byte_offset+i2*nbit_addr-1];
            delayed_swapped_bit[i2] <= delayed_swapped_bit_registered[i2];
          end
          else
          begin
            delayed_swapped_bit_registered1[i2] <= !relative_addr[nbits_byte_offset+i2*nbit_addr-1];
            delayed_swapped_bit_registered[i2] <= delayed_swapped_bit_registered1[i2];
            delayed_swapped_bit[i2] <= delayed_swapped_bit_registered[i2];
          end
        end
    end
  endgenerate
  
  generate
  genvar i3;
    for (i3=0; i3<PORTSIZE_S_addr_ram; i3=i3+1)
    begin : L3
      if(PRIVATE_MEMORY==0 && USE_SPARSE_MEMORY==0)
        assign cs[i3] = (S_addr_ram[(i3+1)*BITSIZE_S_addr_ram-1:i3*BITSIZE_S_addr_ram] >= (address_space_begin)) && (S_addr_ram[(i3+1)*BITSIZE_S_addr_ram-1:i3*BITSIZE_S_addr_ram] < (address_space_begin+address_space_rangesize));
      else if(PRIVATE_MEMORY==0 && nbits_address_space_rangesize < 32)
        assign cs[i3] = S_addr_ram[(i3+1)*BITSIZE_S_addr_ram-1:i3*BITSIZE_S_addr_ram+nbits_address_space_rangesize] == address_space_begin[((nbit_addr-1) < 32 ? (nbit_addr-1) : 31):nbits_address_space_rangesize];
      else
        assign cs[i3] = 1'b0;
    end
  endgenerate
  
  generate
  genvar i4;
    for (i4=0; i4<PORTSIZE_S_oe_ram; i4=i4+1)
    begin : L4
      assign oe_ram_cs[i4] = S_oe_ram[i4] & cs[i4];
    end
  endgenerate
  
  generate
  genvar i5;
    for (i5=0; i5<PORTSIZE_S_we_ram; i5=i5+1)
    begin : L5
      assign we_ram_cs[i5] = S_we_ram[i5] & cs[i5];
    end
  endgenerate
  
  generate
  genvar i6;
    for (i6=0; i6<max_n_rw; i6=i6+1)
    begin : L6
      if(PRIVATE_MEMORY==0 && USE_SPARSE_MEMORY==0 && i6< PORTSIZE_S_addr_ram)
        assign relative_addr[(i6+1)*nbit_addr-1:i6*nbit_addr] = ((i6 < max_n_writes && (sel_STORE[i6]==1'b1 || proxy_sel_STORE[i6]==1'b1)) || (i6 < max_n_reads && (sel_LOAD[i6]==1'b1 || proxy_sel_LOAD[i6]==1'b1))) ? tmp_addr[(i6+1)*BITSIZE_in2-1:i6*BITSIZE_in2]-address_space_begin: S_addr_ram[(i6+1)*BITSIZE_S_addr_ram-1:i6*BITSIZE_S_addr_ram]-address_space_begin;
      else if(PRIVATE_MEMORY==0 && i6< PORTSIZE_S_addr_ram)
        assign relative_addr[(i6)*nbit_addr+nbits_address_space_rangesize-1:i6*nbit_addr] = ((i6 < max_n_writes && (sel_STORE[i6]==1'b1 || proxy_sel_STORE[i6]==1'b1)) || (i6 < max_n_reads && (sel_LOAD[i6]==1'b1 || proxy_sel_LOAD[i6]==1'b1))) ? tmp_addr[(i6)*BITSIZE_in2+nbits_address_space_rangesize-1:i6*BITSIZE_in2] : S_addr_ram[(i6)*BITSIZE_S_addr_ram+nbits_address_space_rangesize-1:i6*BITSIZE_S_addr_ram];
      else if(USE_SPARSE_MEMORY==1)
        assign relative_addr[(i6)*nbit_addr+nbits_address_space_rangesize-1:i6*nbit_addr] = tmp_addr[(i6)*BITSIZE_in2+nbits_address_space_rangesize-1:i6*BITSIZE_in2];
      else
        assign relative_addr[(i6+1)*nbit_addr-1:i6*nbit_addr] = tmp_addr[(i6+1)*BITSIZE_in2-1:i6*BITSIZE_in2]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i7;
    for (i7=0; i7<max_n_rw; i7=i7+1)
    begin : L7_A
      if (n_elements==1)
        assign memory_addr_a[(i7+1)*nbit_read_addr-1:i7*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a[(i7+1)*nbit_read_addr-1:i7*nbit_read_addr] = !relative_addr[nbits_byte_offset+i7*nbit_addr-1] ? relative_addr[nbit_read_addr+nbits_byte_offset-1+i7*nbit_addr:nbits_byte_offset+i7*nbit_addr] : (relative_addr[nbit_read_addr+nbits_byte_offset-1+i7*nbit_addr:nbits_byte_offset+i7*nbit_addr-1]+ 1'b1) >> 1;
    end
  endgenerate
  
  generate
    for (i7=0; i7<max_n_rw; i7=i7+1)
    begin : L7_B
      if (n_elements==1)
        assign memory_addr_b[(i7+1)*nbit_read_addr-1:i7*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_b[(i7+1)*nbit_read_addr-1:i7*nbit_read_addr] = !relative_addr[nbits_byte_offset+i7*nbit_addr-1] ? (relative_addr[nbit_read_addr+nbits_byte_offset-1+i7*nbit_addr:nbits_byte_offset+i7*nbit_addr-1] + 1'b1) >> 1 : relative_addr[nbit_read_addr+nbits_byte_offset-1+i7*nbit_addr:nbits_byte_offset+i7*nbit_addr];
    end
  endgenerate
  
  generate
  genvar i8;
    for (i8=0; i8<max_n_rw; i8=i8+1)
    begin : L8
      if (n_byte_on_databus==2)
        assign byte_offset[(i8+1)*nbits_byte_offset-1:i8*nbits_byte_offset] = {nbits_byte_offset{1'b0}};
      else
        assign byte_offset[(i8+1)*nbits_byte_offset-1:i8*nbits_byte_offset] = {1'b0, relative_addr[nbits_byte_offset+i8*nbit_addr-2:i8*nbit_addr]};
    end
  endgenerate
  
  generate
  genvar i9, i10;
    for (i9=0; i9<max_n_writes; i9=i9+1)
    begin : byte_enable
      if(PRIVATE_MEMORY==0 && i9 < PORTSIZE_S_data_ram_size)
      begin
        assign conv_in[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = proxy_sel_STORE[i9] ? proxy_in3[BITSIZE_proxy_in3+BITSIZE_proxy_in3*i9-1:3+BITSIZE_proxy_in3*i9] : (sel_STORE[i9] ? in3[BITSIZE_in3+BITSIZE_in3*i9-1:3+BITSIZE_in3*i9] : S_data_ram_size[BITSIZE_S_data_ram_size+BITSIZE_S_data_ram_size*i9-1:3+BITSIZE_S_data_ram_size*i9]);
        assign conv_out[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = CONV(conv_in[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus]);
        assign be[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = conv_out[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] << byte_offset[(i9+1)*nbits_byte_offset-1:i9*nbits_byte_offset];
      end
      else
      begin
        assign conv_in[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = proxy_sel_STORE[i9] ? proxy_in3[BITSIZE_proxy_in3+BITSIZE_proxy_in3*i9-1:3+BITSIZE_proxy_in3*i9] : in3[BITSIZE_in3+BITSIZE_in3*i9-1:3+BITSIZE_in3*i9];
        assign conv_out[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = CONV(conv_in[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus]);
        assign be[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] = conv_out[(i9+1)*n_byte_on_databus-1:i9*n_byte_on_databus] << byte_offset[(i9+1)*nbits_byte_offset-1:i9*nbits_byte_offset];
      end
    end
  endgenerate
  
  generate
    for (i9=0; i9<max_n_writes; i9=i9+1)
    begin : L9_swapped
      for (i10=0; i10<n_byte_on_databus/2; i10=i10+1)
      begin  : byte_enable_swapped
        assign be_swapped[i10+i9*n_byte_on_databus] = !relative_addr[nbits_byte_offset+i9*nbit_addr-1] ? be[i10+i9*n_byte_on_databus] : be[i10+i9*n_byte_on_databus+n_byte_on_databus/2];
        assign be_swapped[i10+i9*n_byte_on_databus+n_byte_on_databus/2] =  !relative_addr[nbits_byte_offset+i9*nbit_addr-1] ? be[i10+i9*n_byte_on_databus+n_byte_on_databus/2] : be[i10+i9*n_byte_on_databus];
      end
    end
  endgenerate
  
  generate
  genvar i13;
    for (i13=0; i13<PORTSIZE_S_Wdata_ram; i13=i13+1)
    begin : L13
      if (BITSIZE_S_Wdata_ram < memory_bitsize)
        assign S_Wdata_ram_int[memory_bitsize*(i13+1)-1:memory_bitsize*i13] = {{memory_bitsize-BITSIZE_S_Wdata_ram{1'b0}}, S_Wdata_ram[(i13+1)*BITSIZE_S_Wdata_ram-1:BITSIZE_S_Wdata_ram*i13]};
      else
        assign S_Wdata_ram_int[memory_bitsize*(i13+1)-1:memory_bitsize*i13] = S_Wdata_ram[memory_bitsize+BITSIZE_S_Wdata_ram*i13-1:BITSIZE_S_Wdata_ram*i13];
    end
  endgenerate
  
  generate
  genvar i14;
    for (i14=0; i14<max_n_writes; i14=i14+1)
    begin : L14
      if(PRIVATE_MEMORY==0 && i14 < PORTSIZE_S_Wdata_ram)
        assign din_value_aggregated[(i14+1)*memory_bitsize-1:i14*memory_bitsize] = proxy_sel_STORE[i14] ? proxy_in1[(i14+1)*BITSIZE_proxy_in1-1:i14*BITSIZE_proxy_in1] << byte_offset[(i14+1)*nbits_byte_offset-1:i14*nbits_byte_offset]*8 : (sel_STORE[i14] ? in1[(i14+1)*BITSIZE_in1-1:i14*BITSIZE_in1] << byte_offset[(i14+1)*nbits_byte_offset-1:i14*nbits_byte_offset]*8 : S_Wdata_ram_int[memory_bitsize*(i14+1)-1:memory_bitsize*i14] << byte_offset[(i14+1)*nbits_byte_offset-1:i14*nbits_byte_offset]*8);
      else
        assign din_value_aggregated[(i14+1)*memory_bitsize-1:i14*memory_bitsize] = proxy_sel_STORE[i14] ? proxy_in1[(i14+1)*BITSIZE_proxy_in1-1:i14*BITSIZE_proxy_in1] << byte_offset[(i14+1)*nbits_byte_offset-1:i14*nbits_byte_offset]*8 : in1[(i14+1)*BITSIZE_in1-1:i14*BITSIZE_in1] << byte_offset[(i14+1)*nbits_byte_offset-1:i14*nbits_byte_offset]*8;
    end
  endgenerate
  
  generate
    for (i14=0; i14<max_n_writes; i14=i14+1)
    begin : L14_swapped
      assign din_value_aggregated_swapped[(i14)*memory_bitsize+memory_bitsize/2-1:i14*memory_bitsize] = !relative_addr[nbits_byte_offset+i14*nbit_addr-1] ? din_value_aggregated[(i14)*memory_bitsize+memory_bitsize/2-1:i14*memory_bitsize] : din_value_aggregated[(i14+1)*memory_bitsize-1:i14*memory_bitsize+memory_bitsize/2];
      assign din_value_aggregated_swapped[(i14+1)*memory_bitsize-1:i14*memory_bitsize+memory_bitsize/2] = !relative_addr[nbits_byte_offset+i14*nbit_addr-1] ?  din_value_aggregated[(i14+1)*memory_bitsize-1:i14*memory_bitsize+memory_bitsize/2] : din_value_aggregated[(i14)*memory_bitsize+memory_bitsize/2-1:i14*memory_bitsize];
    end
  endgenerate
  
  generate
  genvar i15;
    for (i15=0; i15<max_n_reads; i15=i15+1)
    begin : L15
      assign out1_shifted[(i15+1)*memory_bitsize-1:i15*memory_bitsize] = dout[(i15+1)*memory_bitsize-1:i15*memory_bitsize] >> delayed_byte_offset[(i15+1)*nbits_byte_offset-1:i15*nbits_byte_offset]*8;
    end
  endgenerate
  
  generate
  genvar i20;
    for (i20=0; i20<max_n_reads; i20=i20+1)
    begin : L20
      assign out1[(i20+1)*BITSIZE_out1-1:i20*BITSIZE_out1] = out1_shifted[i20*memory_bitsize+BITSIZE_out1-1:i20*memory_bitsize];
      assign proxy_out1[(i20+1)*BITSIZE_proxy_out1-1:i20*BITSIZE_proxy_out1] = out1_shifted[i20*memory_bitsize+BITSIZE_proxy_out1-1:i20*memory_bitsize];
    end
  endgenerate
  
  generate
  genvar i16;
    for (i16=0; i16<PORTSIZE_S_oe_ram; i16=i16+1)
    begin : L16
      always @(posedge clock )
      begin
        if(reset == 1'b0)
          begin
            oe_ram_cs_delayed[i16] <= 1'b0;
            if(HIGH_LATENCY != 0) oe_ram_cs_delayed_registered[i16] <= 1'b0;
            if(HIGH_LATENCY == 2) oe_ram_cs_delayed_registered1[i16] <= 1'b0;
          end
        else
          if(HIGH_LATENCY == 0)
          begin
            oe_ram_cs_delayed[i16] <= oe_ram_cs[i16] & (!oe_ram_cs_delayed[i16] | BUS_PIPELINED);
          end
          else if(HIGH_LATENCY == 1)
          begin
            oe_ram_cs_delayed_registered[i16] <= oe_ram_cs[i16] & ((!oe_ram_cs_delayed_registered[i16] & !oe_ram_cs_delayed[i16]) | BUS_PIPELINED);
            oe_ram_cs_delayed[i16] <= oe_ram_cs_delayed_registered[i16];
          end
          else
          begin
            oe_ram_cs_delayed_registered1[i16] <= oe_ram_cs[i16] & ((!oe_ram_cs_delayed_registered1[i16] & !oe_ram_cs_delayed_registered[i16] & !oe_ram_cs_delayed[i16]) | BUS_PIPELINED);
            oe_ram_cs_delayed_registered[i16] <= oe_ram_cs_delayed_registered1[i16];
            oe_ram_cs_delayed[i16] <= oe_ram_cs_delayed_registered[i16];
          end
        end
      end
  endgenerate
  
  always @(posedge clock)
  begin
    if(HIGH_LATENCY == 0)
      delayed_byte_offset <= byte_offset[nbits_byte_offset*max_n_reads-1:0];
    else if(HIGH_LATENCY == 1)
    begin
      delayed_byte_offset_registered <= byte_offset[nbits_byte_offset*max_n_reads-1:0];
      delayed_byte_offset <= delayed_byte_offset_registered;
    end
    else
    begin
      delayed_byte_offset_registered1 <= byte_offset[nbits_byte_offset*max_n_reads-1:0];
      delayed_byte_offset_registered <= delayed_byte_offset_registered1;
      delayed_byte_offset <= delayed_byte_offset_registered;
    end
  end
  
  
  generate
  genvar i17;
    for (i17=0; i17<PORTSIZE_S_we_ram; i17=i17+1)
    begin : L17
      always @(posedge clock )
      begin
        if(reset == 1'b0)
          we_ram_cs_delayed[i17] <= 1'b0;
        else
          we_ram_cs_delayed[i17] <= we_ram_cs[i17] & !we_ram_cs_delayed[i17];
      end
    end
  endgenerate
  
  generate
  genvar i18;
    for (i18=0; i18<PORTSIZE_Sout_Rdata_ram; i18=i18+1)
    begin : L18
      if(PRIVATE_MEMORY==1)
        assign Sout_Rdata_ram[(i18+1)*BITSIZE_Sout_Rdata_ram-1:i18*BITSIZE_Sout_Rdata_ram] = Sin_Rdata_ram[(i18+1)*BITSIZE_Sin_Rdata_ram-1:i18*BITSIZE_Sin_Rdata_ram];
      else if (BITSIZE_Sout_Rdata_ram <= memory_bitsize)
        assign Sout_Rdata_ram[(i18+1)*BITSIZE_Sout_Rdata_ram-1:i18*BITSIZE_Sout_Rdata_ram] = oe_ram_cs_delayed[i18] ? out1_shifted[BITSIZE_Sout_Rdata_ram+i18*memory_bitsize-1:i18*memory_bitsize] : Sin_Rdata_ram[(i18+1)*BITSIZE_Sin_Rdata_ram-1:i18*BITSIZE_Sin_Rdata_ram];
      else
        assign Sout_Rdata_ram[(i18+1)*BITSIZE_Sout_Rdata_ram-1:i18*BITSIZE_Sout_Rdata_ram] = oe_ram_cs_delayed[i18] ? {{BITSIZE_S_Wdata_ram-memory_bitsize{1'b0}}, out1_shifted[(i18+1)*memory_bitsize-1:i18*memory_bitsize]} : Sin_Rdata_ram[(i18+1)*BITSIZE_Sin_Rdata_ram-1:i18*BITSIZE_Sin_Rdata_ram];
    end
  endgenerate
  
  generate
  genvar i19;
    for (i19=0; i19<PORTSIZE_Sout_DataRdy; i19=i19+1)
    begin : L19
      if(PRIVATE_MEMORY==0)
        assign Sout_DataRdy[i19] = (i19 < PORTSIZE_S_oe_ram && oe_ram_cs_delayed[i19]) | Sin_DataRdy[i19] | (i19 < PORTSIZE_S_we_ram && we_ram_cs_delayed[i19]);
      else
        assign Sout_DataRdy[i19] = Sin_DataRdy[i19];
    end
  endgenerate
  
  generate
  genvar i21;
    for (i21=0; i21<PORTSIZE_bram_write; i21=i21+1)
    begin : L21
      if(i21 < PORTSIZE_S_we_ram)
        assign bram_write[i21] = (sel_STORE[i21] || proxy_sel_STORE[i21] || we_ram_cs[i21]);
      else
        assign bram_write[i21] = (sel_STORE[i21] || proxy_sel_STORE[i21]);
    end
    endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _D6645161344
`define _D6645161344
`include "simulation/verilog/pmi/pmi_ram_dp_true_be.v"
`endif //_D6645161344
`timescale 1ns / 1ps
module BRAM_MEMORY_NN_PMI(clock,
  bram_write,
  memory_addr_a,
  din_value_aggregated_swapped,
  be_swapped,
  dout_a);
  parameter BITSIZE_bram_write=1, PORTSIZE_bram_write=2,
    BITSIZE_dout_a=1, PORTSIZE_dout_a=2,
    BITSIZE_memory_addr_a=1, PORTSIZE_memory_addr_a=2,
    BITSIZE_din_value_aggregated_swapped=1, PORTSIZE_din_value_aggregated_swapped=2,
    BITSIZE_be_swapped=1, PORTSIZE_be_swapped=2,
    MEMORY_INIT_file="array.mem",
    BRAM_BITSIZE=32,
    nbit_read_addr=32,
    n_byte_on_databus=4,
    n_elements=4,
    max_n_reads=2,
    max_n_writes=2,
    memory_offset=16,
    n_byte_on_databus_offset=2,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input [PORTSIZE_bram_write-1:0] bram_write;
  input [(PORTSIZE_memory_addr_a*BITSIZE_memory_addr_a)+(-1):0] memory_addr_a;
  input [(PORTSIZE_din_value_aggregated_swapped*BITSIZE_din_value_aggregated_swapped)+(-1):0] din_value_aggregated_swapped;
  input [(PORTSIZE_be_swapped*BITSIZE_be_swapped)+(-1):0] be_swapped;
  // OUT
  output [(PORTSIZE_dout_a*BITSIZE_dout_a)+(-1):0] dout_a;
  
  reg [PORTSIZE_bram_write-1:0] bram_write1;
  reg [(PORTSIZE_memory_addr_a*BITSIZE_memory_addr_a)+(-1):0] memory_addr_a1;
  reg [(PORTSIZE_din_value_aggregated_swapped*BITSIZE_din_value_aggregated_swapped)+(-1):0] din_value_aggregated_swapped1;
  reg [(PORTSIZE_be_swapped*BITSIZE_be_swapped)+(-1):0] be_swapped1;
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         memory_addr_a1 <= memory_addr_a;
         bram_write1 <= bram_write;
         be_swapped1 <= be_swapped;
         din_value_aggregated_swapped1 <= din_value_aggregated_swapped;
      end
    end
  endgenerate
  
  generate
  if(BRAM_BITSIZE == 8)
  begin
    reg [(n_byte_on_databus/2)*8-1:0] dout_a_tmp;
    reg [(n_byte_on_databus/2)*8-1:0] dout_b_tmp;
    reg [(n_byte_on_databus/2)*8-1:0] dout_a_registered;
    reg [(n_byte_on_databus/2)*8-1:0] dout_b_registered;
    reg [(n_byte_on_databus/2)*8-1:0] memory [0:n_elements-1]/* synthesis syn_ramstyle = "no_rw_check" */ ;
    assign dout_a[BRAM_BITSIZE-1:0] = dout_a_tmp;
    assign dout_a[2*BRAM_BITSIZE-1:BRAM_BITSIZE] = dout_b_tmp;
    initial
    begin
      $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
    end
    if(n_elements == 1)
    begin
      always @(posedge clock)
      begin
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[0] && be_swapped[n_byte_on_databus_offset])
              memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]] <= din_value_aggregated_swapped[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset];
          end
          else
          begin
            if (bram_write1[0] && be_swapped1[n_byte_on_databus_offset])
              memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]] <= din_value_aggregated_swapped1[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset];
          end
        end
        if(HIGH_LATENCY == 0)
          dout_a_tmp <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_a_registered <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
        else
        begin
          dout_a_registered <= memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[1] && be_swapped[n_byte_on_databus+n_byte_on_databus_offset])
              memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]] <= din_value_aggregated_swapped[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset];
          end
          else
          begin
            if (bram_write1[1] && be_swapped1[n_byte_on_databus+n_byte_on_databus_offset])
              memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]] <= din_value_aggregated_swapped1[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset];
          end
        end
        if(HIGH_LATENCY == 0)
          dout_b_tmp <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_b_registered <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
        else
        begin
          dout_b_registered <= memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
      end
    end
    else
    begin
      always @(posedge clock)
      begin
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[0] && be_swapped[n_byte_on_databus_offset])
              memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]] <= din_value_aggregated_swapped[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset];
          end
          else
          begin
            if (bram_write1[0] && be_swapped1[n_byte_on_databus_offset])
              memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]] <= din_value_aggregated_swapped1[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset];
          end
        end
        if(HIGH_LATENCY == 0)
          dout_a_tmp <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_a_registered <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
        else
        begin
          dout_a_registered <= memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
      end
      always @(posedge clock)
      begin
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[1] && be_swapped[n_byte_on_databus+n_byte_on_databus_offset])
              memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]] <= din_value_aggregated_swapped[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset];
          end
          else
          begin
            if (bram_write1[1] && be_swapped1[n_byte_on_databus+n_byte_on_databus_offset])
              memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]] <= din_value_aggregated_swapped1[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset];
          end
        end
        if(HIGH_LATENCY == 0)
          dout_b_tmp <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_b_registered <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
        else
        begin
          dout_b_registered <= memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
      end
    end
  end
  else
  begin
    if(n_elements == 1)
    begin
      reg [(n_byte_on_databus/2)*8-1:0] dout_a_tmp;
      reg [(n_byte_on_databus/2)*8-1:0] dout_b_tmp;
      reg [(n_byte_on_databus/2)*8-1:0] dout_a_registered;
      reg [(n_byte_on_databus/2)*8-1:0] dout_b_registered;
      reg [(n_byte_on_databus/2)*8-1:0] memory [0:n_elements-1]/* synthesis syn_ramstyle = "no_rw_check" */ ;
      assign dout_a[BRAM_BITSIZE-1:0] = dout_a_tmp;
      assign dout_a[2*BRAM_BITSIZE-1:BRAM_BITSIZE] = dout_b_tmp;
      initial
      begin
        $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
      end
      always @(posedge clock)
      begin
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[0])
            begin : L11_write
              integer i11;
              for (i11=0; i11<n_byte_on_databus/2; i11=i11+1)
              begin
                if(be_swapped[i11+n_byte_on_databus_offset])
                  memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]][i11*8+:8] <= din_value_aggregated_swapped[i11*8+memory_offset+:8];
              end
            end
          end
          else
          begin
            if (bram_write1[0])
            begin : L11_write1
              integer i11;
              for (i11=0; i11<n_byte_on_databus/2; i11=i11+1)
              begin
                if(be_swapped1[i11+n_byte_on_databus_offset])
                  memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]][i11*8+:8] <= din_value_aggregated_swapped1[i11*8+memory_offset+:8];
              end
            end
          end
        end
        if(HIGH_LATENCY == 0)
          dout_a_tmp <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_a_registered <= memory[memory_addr_a[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
        else
        begin
          dout_a_registered <= memory[memory_addr_a1[BITSIZE_memory_addr_a-1:0]];
          dout_a_tmp <= dout_a_registered;
        end
        if(READ_ONLY_MEMORY==0)
        begin
          if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
          begin
            if (bram_write[1])
            begin : L22_write
              integer i22;
              for (i22=0; i22<n_byte_on_databus/2; i22=i22+1)
              begin
                if(be_swapped[i22+n_byte_on_databus+n_byte_on_databus_offset])
                  memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]][i22*8+:8] <= din_value_aggregated_swapped[2*BRAM_BITSIZE+memory_offset+i22*8+:8];
              end
            end
          end
          else
          begin
            if (bram_write1[1])
            begin : L22_write1
              integer i22;
              for (i22=0; i22<n_byte_on_databus/2; i22=i22+1)
              begin
                if(be_swapped1[i22+n_byte_on_databus+n_byte_on_databus_offset])
                  memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]][i22*8+:8] <= din_value_aggregated_swapped1[2*BRAM_BITSIZE+memory_offset+i22*8+:8];
              end
            end
          end
        end
        if(HIGH_LATENCY == 0)
          dout_b_tmp <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_b_registered <= memory[memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
        else
        begin
          dout_b_registered <= memory[memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]];
          dout_b_tmp <= dout_b_registered;
        end
      end
    end
    else
      if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
      begin
        pmi_ram_dp_true_be #(.pmi_addr_depth_a(n_elements),
          .pmi_addr_width_a(BITSIZE_memory_addr_a),
          .pmi_data_width_a((n_byte_on_databus/2)*8),
          .pmi_addr_depth_b(n_elements),
          .pmi_addr_width_b(BITSIZE_memory_addr_a),
          .pmi_data_width_b((n_byte_on_databus/2)*8),
          .pmi_regmode_a(HIGH_LATENCY== 0 ? "noreg" : "reg"),
          .pmi_regmode_b(HIGH_LATENCY== 0 ? "noreg" : "reg"),
          .pmi_gsr("disable"),
          .pmi_resetmode("sync"),
          .pmi_optimization("speed"),
          .pmi_init_file(MEMORY_INIT_file),
          .pmi_init_file_format("binary"),
          .pmi_write_mode_a("normal"),
          .pmi_write_mode_b("normal"),
          .pmi_byte_size(8),
          .pmi_family("ECP3"),
          .module_type("pmi_ram_dp_true_be")) pmi_ram_dp_true_be_instance
         (.DataInA(din_value_aggregated_swapped[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset]),
          .DataInB(din_value_aggregated_swapped[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset]),
          .AddressA(memory_addr_a[BITSIZE_memory_addr_a-1:0]),
          .AddressB(memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]),
          .ClockA(clock),
          .ClockB(clock),
          .ClockEnA(1'b1),
          .ClockEnB(1'b1),
          .WrA(bram_write[0] && READ_ONLY_MEMORY==0),
          .WrB(bram_write[1] && READ_ONLY_MEMORY==0),
          .ResetA(1'b0),
          .ResetB(1'b0),
          .ByteEnA(be_swapped[n_byte_on_databus/2+n_byte_on_databus_offset-1:n_byte_on_databus_offset]),
          .ByteEnB(be_swapped[n_byte_on_databus/2+n_byte_on_databus+n_byte_on_databus_offset-1:n_byte_on_databus+n_byte_on_databus_offset]),
          .QA(dout_a[BRAM_BITSIZE-1:0]),
          .QB(dout_a[2*BRAM_BITSIZE-1:BRAM_BITSIZE])) /*synthesis syn_black_box*/;
      end
      else
      begin
        pmi_ram_dp_true_be #(.pmi_addr_depth_a(n_elements),
          .pmi_addr_width_a(BITSIZE_memory_addr_a),
          .pmi_data_width_a((n_byte_on_databus/2)*8),
          .pmi_addr_depth_b(n_elements),
          .pmi_addr_width_b(BITSIZE_memory_addr_a),
          .pmi_data_width_b((n_byte_on_databus/2)*8),
          .pmi_regmode_a(HIGH_LATENCY== 0 ? "noreg" : "reg"),
          .pmi_regmode_b(HIGH_LATENCY== 0 ? "noreg" : "reg"),
          .pmi_gsr("disable"),
          .pmi_resetmode("sync"),
          .pmi_optimization("speed"),
          .pmi_init_file(MEMORY_INIT_file),
          .pmi_init_file_format("binary"),
          .pmi_write_mode_a("normal"),
          .pmi_write_mode_b("normal"),
          .pmi_byte_size(8),
          .pmi_family("ECP3"),
          .module_type("pmi_ram_dp_true_be")) pmi_ram_dp_true_be_instance
         (.DataInA(din_value_aggregated_swapped1[(n_byte_on_databus/2)*8+memory_offset-1:memory_offset]),
          .DataInB(din_value_aggregated_swapped1[2*BRAM_BITSIZE+(n_byte_on_databus/2)*8+memory_offset-1:2*BRAM_BITSIZE+memory_offset]),
          .AddressA(memory_addr_a1[BITSIZE_memory_addr_a-1:0]),
          .AddressB(memory_addr_a1[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]),
          .ClockA(clock),
          .ClockB(clock),
          .ClockEnA(1'b1),
          .ClockEnB(1'b1),
          .WrA(bram_write1[0] && READ_ONLY_MEMORY==0),
          .WrB(bram_write1[1] && READ_ONLY_MEMORY==0),
          .ResetA(1'b0),
          .ResetB(1'b0),
          .ByteEnA(be_swapped1[n_byte_on_databus/2+n_byte_on_databus_offset-1:n_byte_on_databus_offset]),
          .ByteEnB(be_swapped1[n_byte_on_databus/2+n_byte_on_databus+n_byte_on_databus_offset-1:n_byte_on_databus+n_byte_on_databus_offset]),
          .QA(dout_a[BRAM_BITSIZE-1:0]),
          .QB(dout_a[2*BRAM_BITSIZE-1:BRAM_BITSIZE])) /*synthesis syn_black_box*/;
      end
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_BRAM_NN_PMI(clock,
  reset,
  in1,
  in2,
  in3,
  out1,
  sel_LOAD,
  sel_STORE,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  Sin_Rdata_ram,
  Sout_Rdata_ram,
  S_data_ram_size,
  Sin_DataRdy,
  Sout_DataRdy,
  proxy_in1,
  proxy_in2,
  proxy_in3,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_S_oe_ram=1, PORTSIZE_S_oe_ram=2,
    BITSIZE_S_we_ram=1, PORTSIZE_S_we_ram=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_S_addr_ram=1, PORTSIZE_S_addr_ram=2,
    BITSIZE_S_Wdata_ram=8, PORTSIZE_S_Wdata_ram=2,
    BITSIZE_Sin_Rdata_ram=8, PORTSIZE_Sin_Rdata_ram=2,
    BITSIZE_Sout_Rdata_ram=8, PORTSIZE_Sout_Rdata_ram=2,
    BITSIZE_S_data_ram_size=1, PORTSIZE_S_data_ram_size=2,
    BITSIZE_Sin_DataRdy=1, PORTSIZE_Sin_DataRdy=2,
    BITSIZE_Sout_DataRdy=1, PORTSIZE_Sout_DataRdy=2,
    MEMORY_INIT_file_a="array_a.mem",
    MEMORY_INIT_file_b="array_b.mem",
    n_elements=1,
    data_size=32,
    address_space_begin=0,
    address_space_rangesize=4,
    BUS_PIPELINED=1,
    BRAM_BITSIZE=32,
    PRIVATE_MEMORY=0,
    READ_ONLY_MEMORY=0,
    USE_SPARSE_MEMORY=1,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2=1, PORTSIZE_proxy_in2=2,
    BITSIZE_proxy_in3=1, PORTSIZE_proxy_in3=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_S_oe_ram-1:0] S_oe_ram;
  input [PORTSIZE_S_we_ram-1:0] S_we_ram;
  input [(PORTSIZE_S_addr_ram*BITSIZE_S_addr_ram)+(-1):0] S_addr_ram;
  input [(PORTSIZE_S_Wdata_ram*BITSIZE_S_Wdata_ram)+(-1):0] S_Wdata_ram;
  input [(PORTSIZE_Sin_Rdata_ram*BITSIZE_Sin_Rdata_ram)+(-1):0] Sin_Rdata_ram;
  input [(PORTSIZE_S_data_ram_size*BITSIZE_S_data_ram_size)+(-1):0] S_data_ram_size;
  input [PORTSIZE_Sin_DataRdy-1:0] Sin_DataRdy;
  input [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  input [(PORTSIZE_proxy_in2*BITSIZE_proxy_in2)+(-1):0] proxy_in2;
  input [(PORTSIZE_proxy_in3*BITSIZE_proxy_in3)+(-1):0] proxy_in3;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  parameter n_bytes = (n_elements*data_size)/8;
  parameter memory_bitsize = 2*BRAM_BITSIZE;
  parameter n_byte_on_databus = memory_bitsize/8;
  parameter n_elements_bus = n_bytes/(n_byte_on_databus) + (n_bytes%(n_byte_on_databus) == 0 ? 0 : 1);
  `ifdef _SIM_HAVE_CLOG2
    localparam nbit_read_addr = n_elements_bus == 1 ? 1 : $clog2(n_elements_bus);
  `else
    localparam nbit_read_addr = n_elements_bus == 1 ? 1 : log2(n_elements_bus);
  `endif
  parameter max_n_writes = PORTSIZE_sel_STORE > PORTSIZE_S_we_ram ? PORTSIZE_sel_STORE : PORTSIZE_S_we_ram;
  parameter max_n_reads = PORTSIZE_sel_LOAD > PORTSIZE_S_oe_ram ? PORTSIZE_sel_LOAD : PORTSIZE_S_oe_ram;
  parameter max_n_rw = max_n_writes > max_n_reads ? max_n_writes : max_n_reads;
  
  wire [max_n_writes-1:0] bram_write;
  
  wire [nbit_read_addr*max_n_rw-1:0] memory_addr_a;
  wire [nbit_read_addr*max_n_rw-1:0] memory_addr_b;
  wire [n_byte_on_databus*max_n_writes-1:0] be_swapped;
  
  wire [memory_bitsize*max_n_writes-1:0] din_value_aggregated_swapped;
  wire [(memory_bitsize/2)*max_n_reads-1:0] dout_a;
  wire [(memory_bitsize/2)*max_n_reads-1:0] dout_b;
  
  
  BRAM_MEMORY_NN_PMI #(.PORTSIZE_bram_write(max_n_writes),
    .BITSIZE_bram_write(1),
    .BITSIZE_dout_a(memory_bitsize/2),
    .PORTSIZE_dout_a(max_n_reads),
    .BITSIZE_memory_addr_a(nbit_read_addr),
    .PORTSIZE_memory_addr_a(max_n_rw),
    .BITSIZE_din_value_aggregated_swapped(memory_bitsize),
    .PORTSIZE_din_value_aggregated_swapped(max_n_writes),
    .BITSIZE_be_swapped(n_byte_on_databus),
    .PORTSIZE_be_swapped(max_n_writes),
    .MEMORY_INIT_file(MEMORY_INIT_file_a),
    .BRAM_BITSIZE(BRAM_BITSIZE),
    .nbit_read_addr(nbit_read_addr),
    .n_byte_on_databus(n_byte_on_databus),
    .n_elements(n_elements_bus),
    .max_n_reads(max_n_reads),
    .max_n_writes(max_n_writes),
    .memory_offset(0),
    .n_byte_on_databus_offset(0),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .HIGH_LATENCY(HIGH_LATENCY)) BRAM_MEMORY_NN_instance_a(.clock(clock),
    .bram_write(bram_write),
    .memory_addr_a(memory_addr_a),
    .din_value_aggregated_swapped(din_value_aggregated_swapped),
    .be_swapped(be_swapped),
    .dout_a(dout_a));
  
  generate
    if (n_bytes > BRAM_BITSIZE/8)
    begin : SECOND_MEMORY
      BRAM_MEMORY_NN_PMI #(.PORTSIZE_bram_write(max_n_writes),
    .BITSIZE_bram_write(1),
    .BITSIZE_dout_a((memory_bitsize/2)),
    .PORTSIZE_dout_a(max_n_reads),
    .BITSIZE_memory_addr_a(nbit_read_addr),
    .PORTSIZE_memory_addr_a(max_n_rw),
    .BITSIZE_din_value_aggregated_swapped(memory_bitsize),
    .PORTSIZE_din_value_aggregated_swapped(max_n_writes),
    .BITSIZE_be_swapped(n_byte_on_databus),
    .PORTSIZE_be_swapped(max_n_writes),
    .MEMORY_INIT_file(MEMORY_INIT_file_b),
    .BRAM_BITSIZE(BRAM_BITSIZE),
    .nbit_read_addr(nbit_read_addr),
    .n_byte_on_databus(n_byte_on_databus),
    .n_elements(n_elements_bus),
    .max_n_reads(max_n_reads),
    .max_n_writes(max_n_writes),
    .memory_offset(memory_bitsize/2),
    .n_byte_on_databus_offset(n_byte_on_databus/2),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .HIGH_LATENCY(HIGH_LATENCY)) BRAM_MEMORY_NN_instance_b(.clock(clock),
    .bram_write(bram_write),
    .memory_addr_a(memory_addr_b),
    .din_value_aggregated_swapped(din_value_aggregated_swapped),
    .be_swapped(be_swapped),
    .dout_a(dout_b));
    end
  else
    assign dout_b = {(memory_bitsize/2)*max_n_reads{1'b0}};
  endgenerate
  
  ADDRESS_DECODING_LOGIC_NN #(.BITSIZE_in1(BITSIZE_in1),
    .PORTSIZE_in1(PORTSIZE_in1),
    .BITSIZE_in2(BITSIZE_in2),
    .PORTSIZE_in2(PORTSIZE_in2),
    .BITSIZE_in3(BITSIZE_in3),
    .PORTSIZE_in3(PORTSIZE_in3),
    .BITSIZE_sel_LOAD(BITSIZE_sel_LOAD),
    .PORTSIZE_sel_LOAD(PORTSIZE_sel_LOAD),
    .BITSIZE_sel_STORE(BITSIZE_sel_STORE),
    .PORTSIZE_sel_STORE(PORTSIZE_sel_STORE),
    .BITSIZE_out1(BITSIZE_out1),
    .PORTSIZE_out1(PORTSIZE_out1),
    .BITSIZE_S_oe_ram(BITSIZE_S_oe_ram),
    .PORTSIZE_S_oe_ram(PORTSIZE_S_oe_ram),
    .BITSIZE_S_we_ram(BITSIZE_S_we_ram),
    .PORTSIZE_S_we_ram(PORTSIZE_S_we_ram),
    .BITSIZE_Sin_DataRdy(BITSIZE_Sin_DataRdy),
    .PORTSIZE_Sin_DataRdy(PORTSIZE_Sin_DataRdy),
    .BITSIZE_Sout_DataRdy(BITSIZE_Sout_DataRdy),
    .PORTSIZE_Sout_DataRdy(PORTSIZE_Sout_DataRdy),
    .BITSIZE_S_addr_ram(BITSIZE_S_addr_ram),
    .PORTSIZE_S_addr_ram(PORTSIZE_S_addr_ram),
    .BITSIZE_S_Wdata_ram(BITSIZE_S_Wdata_ram),
    .PORTSIZE_S_Wdata_ram(PORTSIZE_S_Wdata_ram),
    .BITSIZE_Sin_Rdata_ram(BITSIZE_Sin_Rdata_ram),
    .PORTSIZE_Sin_Rdata_ram(PORTSIZE_Sin_Rdata_ram),
    .BITSIZE_Sout_Rdata_ram(BITSIZE_Sout_Rdata_ram),
    .PORTSIZE_Sout_Rdata_ram(PORTSIZE_Sout_Rdata_ram),
    .BITSIZE_S_data_ram_size(BITSIZE_S_data_ram_size),
    .PORTSIZE_S_data_ram_size(PORTSIZE_S_data_ram_size),
    .address_space_begin(address_space_begin),
    .address_space_rangesize(address_space_rangesize),
    .BUS_PIPELINED(BUS_PIPELINED),
    .BRAM_BITSIZE(BRAM_BITSIZE),
    .PRIVATE_MEMORY(PRIVATE_MEMORY),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .USE_SPARSE_MEMORY(USE_SPARSE_MEMORY),
    .BITSIZE_proxy_in1(BITSIZE_proxy_in1),
    .PORTSIZE_proxy_in1(PORTSIZE_proxy_in1),
    .BITSIZE_proxy_in2(BITSIZE_proxy_in2),
    .PORTSIZE_proxy_in2(PORTSIZE_proxy_in2),
    .BITSIZE_proxy_in3(BITSIZE_proxy_in3),
    .PORTSIZE_proxy_in3(PORTSIZE_proxy_in3),
    .BITSIZE_proxy_sel_LOAD(BITSIZE_proxy_sel_LOAD),
    .PORTSIZE_proxy_sel_LOAD(PORTSIZE_proxy_sel_LOAD),
    .BITSIZE_proxy_sel_STORE(BITSIZE_proxy_sel_STORE),
    .PORTSIZE_proxy_sel_STORE(PORTSIZE_proxy_sel_STORE),
    .BITSIZE_proxy_out1(BITSIZE_proxy_out1),
    .PORTSIZE_proxy_out1(PORTSIZE_proxy_out1),
    .BITSIZE_dout_a(memory_bitsize/2),
    .PORTSIZE_dout_a(max_n_reads),
    .BITSIZE_dout_b(memory_bitsize/2),
    .PORTSIZE_dout_b(max_n_reads),
    .BITSIZE_memory_addr_a(nbit_read_addr),
    .PORTSIZE_memory_addr_a(max_n_rw),
    .BITSIZE_memory_addr_b(nbit_read_addr),
    .PORTSIZE_memory_addr_b(max_n_rw),
    .BITSIZE_din_value_aggregated_swapped(memory_bitsize),
    .PORTSIZE_din_value_aggregated_swapped(max_n_writes),
    .BITSIZE_be_swapped(n_byte_on_databus),
    .PORTSIZE_be_swapped(max_n_writes),
    .BITSIZE_bram_write(1),
    .PORTSIZE_bram_write(max_n_writes),
    .nbit_read_addr(nbit_read_addr),
    .n_byte_on_databus(n_byte_on_databus),
    .n_elements(n_elements_bus),
    .max_n_reads(max_n_reads),
    .max_n_writes(max_n_writes),
    .max_n_rw(max_n_rw),
    .HIGH_LATENCY(HIGH_LATENCY)) ADDRESS_DECODING_LOGIC_NN_instance (.clock(clock),
    .reset(reset),
    .in1(in1),
    .in2(in2),
    .in3(in3),
    .out1(out1),
    .sel_LOAD(sel_LOAD),
    .sel_STORE(sel_STORE),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .Sout_Rdata_ram(Sout_Rdata_ram),
    .S_data_ram_size(S_data_ram_size),
    .Sin_DataRdy(Sin_DataRdy),
    .Sout_DataRdy(Sout_DataRdy),
    .proxy_in1(proxy_in1),
    .proxy_in2(proxy_in2),
    .proxy_in3(proxy_in3),
    .proxy_sel_LOAD(proxy_sel_LOAD),
    .proxy_sel_STORE(proxy_sel_STORE),
    .proxy_out1(proxy_out1),
    .dout_a(dout_a),
    .dout_b(dout_b),
    .memory_addr_a(memory_addr_a),
    .memory_addr_b(memory_addr_b),
    .din_value_aggregated_swapped(din_value_aggregated_swapped),
    .be_swapped(be_swapped),
    .bram_write(bram_write));
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_BRAM_NN(clock,
  reset,
  in1,
  in2,
  in3,
  in4,
  sel_LOAD,
  sel_STORE,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  Sin_Rdata_ram,
  S_data_ram_size,
  Sin_DataRdy,
  proxy_in1,
  proxy_in2,
  proxy_in3,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  out1,
  Sout_Rdata_ram,
  Sout_DataRdy,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_in4=1, PORTSIZE_in4=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_S_oe_ram=1, PORTSIZE_S_oe_ram=2,
    BITSIZE_S_we_ram=1, PORTSIZE_S_we_ram=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_S_addr_ram=1, PORTSIZE_S_addr_ram=2,
    BITSIZE_S_Wdata_ram=8, PORTSIZE_S_Wdata_ram=2,
    BITSIZE_Sin_Rdata_ram=8, PORTSIZE_Sin_Rdata_ram=2,
    BITSIZE_Sout_Rdata_ram=8, PORTSIZE_Sout_Rdata_ram=2,
    BITSIZE_S_data_ram_size=1, PORTSIZE_S_data_ram_size=2,
    BITSIZE_Sin_DataRdy=1, PORTSIZE_Sin_DataRdy=2,
    BITSIZE_Sout_DataRdy=1, PORTSIZE_Sout_DataRdy=2,
    MEMORY_INIT_file_a="array_b.mem",
    MEMORY_INIT_file_b="array_b.mem",
    n_elements=1,
    data_size=32,
    address_space_begin=0,
    address_space_rangesize=4,
    BUS_PIPELINED=1,
    BRAM_BITSIZE=32,
    PRIVATE_MEMORY=0,
    READ_ONLY_MEMORY=0,
    USE_SPARSE_MEMORY=1,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2=1, PORTSIZE_proxy_in2=2,
    BITSIZE_proxy_in3=1, PORTSIZE_proxy_in3=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_in4-1:0] in4;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_S_oe_ram-1:0] S_oe_ram;
  input [PORTSIZE_S_we_ram-1:0] S_we_ram;
  input [(PORTSIZE_S_addr_ram*BITSIZE_S_addr_ram)+(-1):0] S_addr_ram;
  input [(PORTSIZE_S_Wdata_ram*BITSIZE_S_Wdata_ram)+(-1):0] S_Wdata_ram;
  input [(PORTSIZE_Sin_Rdata_ram*BITSIZE_Sin_Rdata_ram)+(-1):0] Sin_Rdata_ram;
  input [(PORTSIZE_S_data_ram_size*BITSIZE_S_data_ram_size)+(-1):0] S_data_ram_size;
  input [PORTSIZE_Sin_DataRdy-1:0] Sin_DataRdy;
  input [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  input [(PORTSIZE_proxy_in2*BITSIZE_proxy_in2)+(-1):0] proxy_in2;
  input [(PORTSIZE_proxy_in3*BITSIZE_proxy_in3)+(-1):0] proxy_in3;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  ARRAY_1D_STD_BRAM_NN_PMI #(
    .BITSIZE_in1(BITSIZE_in1),
    .PORTSIZE_in1(PORTSIZE_in1),
    .BITSIZE_in2(BITSIZE_in2),
    .PORTSIZE_in2(PORTSIZE_in2),
    .BITSIZE_in3(BITSIZE_in3),
    .PORTSIZE_in3(PORTSIZE_in3),
    .BITSIZE_sel_LOAD(BITSIZE_sel_LOAD),
    .PORTSIZE_sel_LOAD(PORTSIZE_sel_LOAD),
    .BITSIZE_sel_STORE(BITSIZE_sel_STORE),
    .PORTSIZE_sel_STORE(PORTSIZE_sel_STORE),
    .BITSIZE_S_oe_ram(BITSIZE_S_oe_ram),
    .PORTSIZE_S_oe_ram(PORTSIZE_S_oe_ram),
    .BITSIZE_S_we_ram(BITSIZE_S_we_ram),
    .PORTSIZE_S_we_ram(PORTSIZE_S_we_ram),
    .BITSIZE_out1(BITSIZE_out1),
    .PORTSIZE_out1(PORTSIZE_out1),
    .BITSIZE_S_addr_ram(BITSIZE_S_addr_ram),
    .PORTSIZE_S_addr_ram(PORTSIZE_S_addr_ram),
    .BITSIZE_S_Wdata_ram(BITSIZE_S_Wdata_ram),
    .PORTSIZE_S_Wdata_ram(PORTSIZE_S_Wdata_ram),
    .BITSIZE_Sin_Rdata_ram(BITSIZE_Sin_Rdata_ram),
    .PORTSIZE_Sin_Rdata_ram(PORTSIZE_Sin_Rdata_ram),
    .BITSIZE_Sout_Rdata_ram(BITSIZE_Sout_Rdata_ram),
    .PORTSIZE_Sout_Rdata_ram(PORTSIZE_Sout_Rdata_ram),
    .BITSIZE_S_data_ram_size(BITSIZE_S_data_ram_size),
    .PORTSIZE_S_data_ram_size(PORTSIZE_S_data_ram_size),
    .BITSIZE_Sin_DataRdy(BITSIZE_Sin_DataRdy),
    .PORTSIZE_Sin_DataRdy(PORTSIZE_Sin_DataRdy),
    .BITSIZE_Sout_DataRdy(BITSIZE_Sout_DataRdy),
    .PORTSIZE_Sout_DataRdy(PORTSIZE_Sout_DataRdy),
    .MEMORY_INIT_file_a(MEMORY_INIT_file_a),
    .MEMORY_INIT_file_b(MEMORY_INIT_file_b),
    .n_elements(n_elements),
    .data_size(data_size),
    .address_space_begin(address_space_begin),
    .address_space_rangesize(address_space_rangesize),
    .BUS_PIPELINED(BUS_PIPELINED),
    .BRAM_BITSIZE(BRAM_BITSIZE),
    .PRIVATE_MEMORY(PRIVATE_MEMORY),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .USE_SPARSE_MEMORY(USE_SPARSE_MEMORY),
    .BITSIZE_proxy_in1(BITSIZE_proxy_in1),
    .PORTSIZE_proxy_in1(PORTSIZE_proxy_in1),
    .BITSIZE_proxy_in2(BITSIZE_proxy_in2),
    .PORTSIZE_proxy_in2(PORTSIZE_proxy_in2),
    .BITSIZE_proxy_in3(BITSIZE_proxy_in3),
    .PORTSIZE_proxy_in3(PORTSIZE_proxy_in3),
    .BITSIZE_proxy_sel_LOAD(BITSIZE_proxy_sel_LOAD),
    .PORTSIZE_proxy_sel_LOAD(PORTSIZE_proxy_sel_LOAD),
    .BITSIZE_proxy_sel_STORE(BITSIZE_proxy_sel_STORE),
    .PORTSIZE_proxy_sel_STORE(PORTSIZE_proxy_sel_STORE),
    .BITSIZE_proxy_out1(BITSIZE_proxy_out1),
    .PORTSIZE_proxy_out1(PORTSIZE_proxy_out1),
    .HIGH_LATENCY(0)) ARRAY_1D_STD_BRAM_NN_instance (.out1(out1),
    .Sout_Rdata_ram(Sout_Rdata_ram),
    .Sout_DataRdy(Sout_DataRdy),
    .proxy_out1(proxy_out1),
    .clock(clock),
    .reset(reset),
    .in1(in1),
    .in2(in2),
    .in3(in3),
    .sel_LOAD(sel_LOAD & in4),
    .sel_STORE(sel_STORE & in4),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .S_data_ram_size(S_data_ram_size),
    .Sin_DataRdy(Sin_DataRdy),
    .proxy_in1(proxy_in1),
    .proxy_in2(proxy_in2),
    .proxy_in3(proxy_in3),
    .proxy_sel_LOAD(proxy_sel_LOAD),
    .proxy_sel_STORE(proxy_sel_STORE));
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module UIdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){1'b0}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module IIdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){in1[BITSIZE_in1-1]}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module IUdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){in1[BITSIZE_in1-1]}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module UUdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){1'b0}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module read_cond_FU(in1,
  out1);
  parameter BITSIZE_in1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output out1;
  assign out1 = in1 != {BITSIZE_in1{1'b0}};
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module addr_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module BMEMORY_CTRLN(clock,
  in1,
  in2,
  in3,
  in4,
  sel_LOAD,
  sel_STORE,
  out1,
  Min_oe_ram,
  Mout_oe_ram,
  Min_we_ram,
  Mout_we_ram,
  Min_addr_ram,
  Mout_addr_ram,
  M_Rdata_ram,
  Min_Wdata_ram,
  Mout_Wdata_ram,
  Min_data_ram_size,
  Mout_data_ram_size,
  M_DataRdy);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_in4=1, PORTSIZE_in4=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_Min_oe_ram=1, PORTSIZE_Min_oe_ram=2,
    BITSIZE_Min_we_ram=1, PORTSIZE_Min_we_ram=2,
    BITSIZE_Mout_oe_ram=1, PORTSIZE_Mout_oe_ram=2,
    BITSIZE_Mout_we_ram=1, PORTSIZE_Mout_we_ram=2,
    BITSIZE_M_DataRdy=1, PORTSIZE_M_DataRdy=2,
    BITSIZE_Min_addr_ram=1, PORTSIZE_Min_addr_ram=2,
    BITSIZE_Mout_addr_ram=1, PORTSIZE_Mout_addr_ram=2,
    BITSIZE_M_Rdata_ram=8, PORTSIZE_M_Rdata_ram=2,
    BITSIZE_Min_Wdata_ram=8, PORTSIZE_Min_Wdata_ram=2,
    BITSIZE_Mout_Wdata_ram=8, PORTSIZE_Mout_Wdata_ram=2,
    BITSIZE_Min_data_ram_size=1, PORTSIZE_Min_data_ram_size=2,
    BITSIZE_Mout_data_ram_size=1, PORTSIZE_Mout_data_ram_size=2;
  // IN
  input clock;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_in4-1:0] in4;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_Min_oe_ram-1:0] Min_oe_ram;
  input [PORTSIZE_Min_we_ram-1:0] Min_we_ram;
  input [(PORTSIZE_Min_addr_ram*BITSIZE_Min_addr_ram)+(-1):0] Min_addr_ram;
  input [(PORTSIZE_M_Rdata_ram*BITSIZE_M_Rdata_ram)+(-1):0] M_Rdata_ram;
  input [(PORTSIZE_Min_Wdata_ram*BITSIZE_Min_Wdata_ram)+(-1):0] Min_Wdata_ram;
  input [(PORTSIZE_Min_data_ram_size*BITSIZE_Min_data_ram_size)+(-1):0] Min_data_ram_size;
  input [PORTSIZE_M_DataRdy-1:0] M_DataRdy;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [PORTSIZE_Mout_oe_ram-1:0] Mout_oe_ram;
  output [PORTSIZE_Mout_we_ram-1:0] Mout_we_ram;
  output [(PORTSIZE_Mout_addr_ram*BITSIZE_Mout_addr_ram)+(-1):0] Mout_addr_ram;
  output [(PORTSIZE_Mout_Wdata_ram*BITSIZE_Mout_Wdata_ram)+(-1):0] Mout_Wdata_ram;
  output [(PORTSIZE_Mout_data_ram_size*BITSIZE_Mout_data_ram_size)+(-1):0] Mout_data_ram_size;
  
  parameter max_n_writes = PORTSIZE_sel_STORE > PORTSIZE_Mout_we_ram ? PORTSIZE_sel_STORE : PORTSIZE_Mout_we_ram;
  parameter max_n_reads = PORTSIZE_sel_LOAD > PORTSIZE_Mout_oe_ram ? PORTSIZE_sel_STORE : PORTSIZE_Mout_oe_ram;
  parameter max_n_rw = max_n_writes > max_n_reads ? max_n_writes : max_n_reads;
  wire  [(PORTSIZE_in2*BITSIZE_in2)-1:0] tmp_addr;
  wire [PORTSIZE_sel_LOAD-1:0] int_sel_LOAD;
  wire [PORTSIZE_sel_STORE-1:0] int_sel_STORE;
  assign int_sel_LOAD = sel_LOAD & in4;
  assign int_sel_STORE = sel_STORE & in4;
  assign tmp_addr = in2;
  generate
  genvar i;
    for (i=0; i<max_n_rw; i=i+1)
    begin : L0
      assign Mout_addr_ram[(i+1)*BITSIZE_Mout_addr_ram-1:i*BITSIZE_Mout_addr_ram] = ((i < PORTSIZE_sel_LOAD && int_sel_LOAD[i]) || (i < PORTSIZE_sel_STORE && int_sel_STORE[i])) ? (tmp_addr[(i+1)*BITSIZE_in2-1:i*BITSIZE_in2]) : Min_addr_ram[(i+1)*BITSIZE_Min_addr_ram-1:i*BITSIZE_Min_addr_ram];
    end
    endgenerate
  assign Mout_oe_ram = int_sel_LOAD | Min_oe_ram;
  assign Mout_we_ram = int_sel_STORE | Min_we_ram;
  generate
    for (i=0; i<max_n_reads; i=i+1)
    begin : L1
      assign out1[(i+1)*BITSIZE_out1-1:i*BITSIZE_out1] = M_Rdata_ram[i*BITSIZE_M_Rdata_ram+BITSIZE_out1-1:i*BITSIZE_M_Rdata_ram];
  end
  endgenerate
  generate
    for (i=0; i<max_n_rw; i=i+1)
    begin : L2
      assign Mout_Wdata_ram[(i+1)*BITSIZE_Mout_Wdata_ram-1:i*BITSIZE_Mout_Wdata_ram] = int_sel_STORE[i] ? in1[(i+1)*BITSIZE_in1-1:i*BITSIZE_in1] : Min_Wdata_ram[(i+1)*BITSIZE_Min_Wdata_ram-1:i*BITSIZE_Min_Wdata_ram];
  end
  endgenerate
  generate
    for (i=0; i<max_n_rw; i=i+1)
    begin : L3
      assign Mout_data_ram_size[(i+1)*BITSIZE_Mout_data_ram_size-1:i*BITSIZE_Mout_data_ram_size] = ((i < PORTSIZE_sel_LOAD && int_sel_LOAD[i]) || (i < PORTSIZE_sel_STORE && int_sel_STORE[i])) ? (in3[(i+1)*BITSIZE_in3-1:i*BITSIZE_in3]) : Min_data_ram_size[(i+1)*BITSIZE_Min_data_ram_size-1:i*BITSIZE_Min_data_ram_size];
    end
    endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_and_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 & in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_ior_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 | in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_eq_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 == in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_lshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 << in2[arg2_bitsize-1:0];
    else
      assign out1 = in1 << in2;
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`ifndef _D1482747348
`define _D1482747348
`include "simulation/verilog/pmi/pmi_dsp_mult.v"
`endif //_D1482747348
`timescale 1ns / 1ps
module ui_mult_expr_FU(clock,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PIPE_PARAMETER=0;
  // IN
  input clock;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  wire [BITSIZE_in1+BITSIZE_in2-1:0] out1_tmp;
  assign out1 = out1_tmp;
  pmi_dsp_mult #(
    .pmi_dataa_width(BITSIZE_in1),
     .pmi_datab_width(BITSIZE_in2),
     .pmi_additional_pipeline((PIPE_PARAMETER > 2) ? PIPE_PARAMETER-2 : 0),
     .pmi_input_reg((PIPE_PARAMETER > 0) ? "on" : "off"),
     .pmi_output_reg((PIPE_PARAMETER > 1) ? "on" : "off"),
     .pmi_family("ECP3"),
     .pmi_gsr("enable"),
     .pmi_source_control_a("parallel"),
     .pmi_source_control_b("parallel"),
     .pmi_reg_inputa_clk("CLK0"),
     .pmi_reg_inputa_ce("CE0"),
     .pmi_reg_inputa_rst("RST0"),
     .pmi_reg_inputb_clk("CLK0"),
     .pmi_reg_inputb_ce("CE0"),
     .pmi_reg_inputb_rst("RST0"),
     .pmi_reg_pipeline_clk("CLK0"),
     .pmi_reg_pipeline_ce("CE0"),
     .pmi_reg_pipeline_rst("RST0"),
     .pmi_reg_output_clk("CLK0"),
     .pmi_reg_output_ce("CE0"),
     .pmi_reg_output_rst("RST0"),
     .pmi_reg_signeda_clk("CLK0"),
     .pmi_reg_signeda_ce("CE0"),
     .pmi_reg_signeda_rst("RST0"),
     .pmi_reg_signedb_clk("CLK0"),
     .pmi_reg_signedb_ce("CE0"),
     .pmi_reg_signedb_rst("RST0"),
     .pmi_pipelined_mode((PIPE_PARAMETER > 2) ? "on" : "off"),
     .module_type("pmi_dsp_mult")) pmi_umul_instance
    (.A(in1),
     .B(in2),
     .SRIA(18'd0),
     .SRIB(18'd0),
     .CLK0(clock),
     .CLK1(clock),
     .CLK2(clock),
     .CLK3(clock),
     .CE0(1'b1),
     .CE1(1'b1),
     .CE2(1'b1),
     .CE3(1'b1),
     .RST0(1'b0),
     .RST1(1'b0),
     .RST2(1'b0),
     .RST3(1'b0),
     .SignA(1'b0),
     .SignB(1'b0),
     .SourceA(1'b0),
     .SourceB(1'b0),
     .P(out1_tmp),
     .SROA(),
     .SROB())/*synthesis syn_black_box*/;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_ne_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 + in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_pointer_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    LSB_PARAMETER=-1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  wire [BITSIZE_out1-1:0] in1_tmp;
  wire [BITSIZE_out1-1:0] in2_tmp;
  assign in1_tmp = in1;
  assign in2_tmp = in2;generate if (BITSIZE_out1 > LSB_PARAMETER) assign out1[BITSIZE_out1-1:LSB_PARAMETER] = (in1_tmp[BITSIZE_out1-1:LSB_PARAMETER] + in2_tmp[BITSIZE_out1-1:LSB_PARAMETER]); else assign out1 = 0; endgenerate
  generate if (LSB_PARAMETER != 0 && BITSIZE_out1 > LSB_PARAMETER) assign out1[LSB_PARAMETER-1:0] = 0; endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_rshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 >> (in2[arg2_bitsize-1:0]);
    else
      assign out1 = in1 >> in2;
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module SPROXY_CTRLN(in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  sel_LOAD,
  sel_STORE,
  out1,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  output [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  output [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  output [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  output [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  output [PORTSIZE_proxy_in4r-1:0] proxy_in4r;
  output [PORTSIZE_proxy_in4w-1:0] proxy_in4w;
  output [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  output [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  
  wire [PORTSIZE_sel_LOAD-1:0] int_sel_LOAD;
  wire [PORTSIZE_sel_STORE-1:0] int_sel_STORE;
  assign int_sel_LOAD = sel_LOAD & in4r;
  assign int_sel_STORE = sel_STORE & in4w;
  generate
  genvar i0;
  for (i0=0; i0<PORTSIZE_out1; i0=i0+1)
    begin : L0
      assign out1[(i0+1)*BITSIZE_out1-1:i0*BITSIZE_out1] = proxy_out1[(i0+1)*BITSIZE_proxy_out1-1:i0*BITSIZE_proxy_out1];
    end
  endgenerate
  generate
  genvar i1;
  for (i1=0; i1<PORTSIZE_in1; i1=i1+1)
    begin : L1
      assign proxy_in1[(i1+1)*BITSIZE_proxy_in1-1:i1*BITSIZE_proxy_in1] = int_sel_STORE[i1] ? in1[(i1+1)*BITSIZE_in1-1:i1*BITSIZE_in1] : 0;
    end
  endgenerate
  generate
  genvar i2r;
  for (i2r=0; i2r<PORTSIZE_in2r; i2r=i2r+1)
    begin : L2r
      assign proxy_in2r[(i2r+1)*BITSIZE_proxy_in2r-1:i2r*BITSIZE_proxy_in2r] = int_sel_LOAD[i2r] ? in2r[(i2r+1)*BITSIZE_in2r-1:i2r*BITSIZE_in2r] : 0;
    end
  endgenerate
  
  generate
  genvar i2w;
  for (i2w=0; i2w<PORTSIZE_in2w; i2w=i2w+1)
    begin : L2w
      assign proxy_in2w[(i2w+1)*BITSIZE_proxy_in2w-1:i2w*BITSIZE_proxy_in2w] = int_sel_STORE[i2w] ? in2w[(i2w+1)*BITSIZE_in2w-1:i2w*BITSIZE_in2w] : 0;
    end
  endgenerate
  
  generate
  genvar i3r;
  for (i3r=0; i3r<PORTSIZE_in3r; i3r=i3r+1)
    begin : L3r
      assign proxy_in3r[(i3r+1)*BITSIZE_proxy_in3r-1:i3r*BITSIZE_proxy_in3r] = int_sel_LOAD[i3r] ? in3r[(i3r+1)*BITSIZE_in3r-1:i3r*BITSIZE_in3r] : 0;
    end
  endgenerate
  
  generate
  genvar i3w;
  for (i3w=0; i3w<PORTSIZE_in3w; i3w=i3w+1)
    begin : L3w
      assign proxy_in3w[(i3w+1)*BITSIZE_proxy_in3w-1:i3w*BITSIZE_proxy_in3w] = int_sel_STORE[i3w] ? in3w[(i3w+1)*BITSIZE_in3w-1:i3w*BITSIZE_in3w] : 0;
    end
  endgenerate
  
  assign proxy_in4r = int_sel_LOAD;
  assign proxy_in4w = int_sel_STORE;
  assign proxy_sel_LOAD = int_sel_LOAD;
  assign proxy_sel_STORE = int_sel_STORE;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module DPROXY_CTRLN(in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  sel_LOAD,
  sel_STORE,
  out1,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  output [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  output [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  output [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  output [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  output [PORTSIZE_proxy_in4r-1:0] proxy_in4r;
  output [PORTSIZE_proxy_in4w-1:0] proxy_in4w;
  output [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  output [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  
  SPROXY_CTRLN #(
    .BITSIZE_in1(BITSIZE_in1),
    .PORTSIZE_in1(PORTSIZE_in1),
    .BITSIZE_in2r(BITSIZE_in2r),
    .PORTSIZE_in2r(PORTSIZE_in2r),
    .BITSIZE_in2w(BITSIZE_in2w),
    .PORTSIZE_in2w(PORTSIZE_in2w),
    .BITSIZE_in3r(BITSIZE_in3r),
    .PORTSIZE_in3r(PORTSIZE_in3r),
    .BITSIZE_in3w(BITSIZE_in3w),
    .PORTSIZE_in3w(PORTSIZE_in3w),
    .BITSIZE_in4r(BITSIZE_in4r),
    .PORTSIZE_in4r(PORTSIZE_in4r),
    .BITSIZE_in4w(BITSIZE_in4w),
    .PORTSIZE_in4w(PORTSIZE_in4w),
    .BITSIZE_sel_LOAD(BITSIZE_sel_LOAD),
    .PORTSIZE_sel_LOAD(PORTSIZE_sel_LOAD),
    .BITSIZE_sel_STORE(BITSIZE_sel_STORE),
    .PORTSIZE_sel_STORE(PORTSIZE_sel_STORE),
    .BITSIZE_out1(BITSIZE_out1),
    .PORTSIZE_out1(PORTSIZE_out1),
    .BITSIZE_proxy_in1(BITSIZE_proxy_in1),
    .PORTSIZE_proxy_in1(PORTSIZE_proxy_in1),
    .BITSIZE_proxy_in2r(BITSIZE_proxy_in2r),
    .PORTSIZE_proxy_in2r(PORTSIZE_proxy_in2r),
    .BITSIZE_proxy_in2w(BITSIZE_proxy_in2w),
    .PORTSIZE_proxy_in2w(PORTSIZE_proxy_in2w),
    .BITSIZE_proxy_in3r(BITSIZE_proxy_in3r),
    .PORTSIZE_proxy_in3r(PORTSIZE_proxy_in3r),
    .BITSIZE_proxy_in3w(BITSIZE_proxy_in3w),
    .PORTSIZE_proxy_in3w(PORTSIZE_proxy_in3w),
    .BITSIZE_proxy_in4r(BITSIZE_proxy_in4r),
    .PORTSIZE_proxy_in4r(PORTSIZE_proxy_in4r),
    .BITSIZE_proxy_in4w(BITSIZE_proxy_in4w),
    .PORTSIZE_proxy_in4w(PORTSIZE_proxy_in4w),
    .BITSIZE_proxy_sel_LOAD(BITSIZE_proxy_sel_LOAD),
    .PORTSIZE_proxy_sel_LOAD(PORTSIZE_proxy_sel_LOAD),
    .BITSIZE_proxy_sel_STORE(BITSIZE_proxy_sel_STORE),
    .PORTSIZE_proxy_sel_STORE(PORTSIZE_proxy_sel_STORE),
    .BITSIZE_proxy_out1(BITSIZE_proxy_out1),
    .PORTSIZE_proxy_out1(PORTSIZE_proxy_out1)
  ) SPROXY_CTRLN_i0 (
    .out1(out1),
    .proxy_in1(proxy_in1),
    .proxy_in2r(proxy_in2r),
    .proxy_in2w(proxy_in2w),
    .proxy_in3r(proxy_in3r),
    .proxy_in3w(proxy_in3w),
    .proxy_in4r(proxy_in4r),
    .proxy_in4w(proxy_in4w),
    .proxy_sel_LOAD(proxy_sel_LOAD),
    .proxy_sel_STORE(proxy_sel_STORE),
    .in1(in1),
    .in2r(in2r),
    .in2w(in2w),
    .in3r(in3r),
    .in3w(in3w),
    .in4r(in4r),
    .in4w(in4w),
    .sel_LOAD(sel_LOAD),
    .sel_STORE(sel_STORE),
    .proxy_out1(proxy_out1)
  );

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module lut_expr_FU(in1,
  in2,
  in3,
  in4,
  in5,
  in6,
  in7,
  in8,
  in9,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input in2;
  input in3;
  input in4;
  input in5;
  input in6;
  input in7;
  input in8;
  input in9;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  reg[7:0] cleaned_in0;
  wire [7:0] in0;
  wire[BITSIZE_in1-1:0] shifted_s;
  assign in0 = {in9, in8, in7, in6, in5, in4, in3, in2};
  generate
    genvar i0;
    for (i0=0; i0<8; i0=i0+1)
    begin : L0
          always @(*)
          begin
             if (in0[i0] == 1'b1)
                cleaned_in0[i0] = 1'b1;
             else
                cleaned_in0[i0] = 1'b0;
          end
    end
  endgenerate
  assign shifted_s = in1 >> cleaned_in0;
  assign out1[0] = shifted_s[0];
  generate
     if(BITSIZE_out1 > 1)
       assign out1[BITSIZE_out1-1:1] = 0;
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_ge_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 >= in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_gt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 > in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_lt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 < in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>, Christian Pilato <christian.pilato@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module MUX_GATE(sel,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input sel;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = sel ? in1 : in2;
endmodule

// Datapath RTL description for __internal_free
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_free(clock,
  reset,
  in_port_ap,
  M_Rdata_ram,
  M_DataRdy,
  proxy_out1_394369,
  proxy_in1_394369,
  proxy_in2r_394369,
  proxy_in2w_394369,
  proxy_in3r_394369,
  proxy_in3w_394369,
  proxy_in4r_394369,
  proxy_in4w_394369,
  proxy_sel_LOAD_394369,
  proxy_sel_STORE_394369,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  fuselector_BMEMORY_CTRLN_25_i0_LOAD,
  fuselector_BMEMORY_CTRLN_25_i0_STORE,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1,
  selector_MUX_36_reg_0_0_0_0,
  selector_MUX_38_reg_10_0_0_0,
  selector_MUX_44_reg_3_0_0_0,
  selector_MUX_48_reg_7_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION___internal_free_393453_393467,
  OUT_CONDITION___internal_free_393453_393475,
  OUT_CONDITION___internal_free_393453_393479,
  OUT_CONDITION___internal_free_393453_393486,
  OUT_CONDITION___internal_free_393453_393501);
  parameter MEM_var_394369_428532=524288;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_ap;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] proxy_out1_394369;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  input fuselector_BMEMORY_CTRLN_25_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_25_i0_STORE;
  input fuselector_DPROXY_CTRLN_0_i0_LOAD;
  input fuselector_DPROXY_CTRLN_0_i0_STORE;
  input selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0;
  input selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1;
  input selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0;
  input selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1;
  input selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2;
  input selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0;
  input selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1;
  input selector_MUX_36_reg_0_0_0_0;
  input selector_MUX_38_reg_10_0_0_0;
  input selector_MUX_44_reg_3_0_0_0;
  input selector_MUX_48_reg_7_0_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
  input wrenable_reg_2;
  input wrenable_reg_3;
  input wrenable_reg_4;
  input wrenable_reg_5;
  input wrenable_reg_6;
  input wrenable_reg_7;
  input wrenable_reg_8;
  input wrenable_reg_9;
  // OUT
  output [63:0] proxy_in1_394369;
  output [63:0] proxy_in2r_394369;
  output [63:0] proxy_in2w_394369;
  output [11:0] proxy_in3r_394369;
  output [11:0] proxy_in3w_394369;
  output [1:0] proxy_in4r_394369;
  output [1:0] proxy_in4w_394369;
  output [1:0] proxy_sel_LOAD_394369;
  output [1:0] proxy_sel_STORE_394369;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  output OUT_CONDITION___internal_free_393453_393467;
  output OUT_CONDITION___internal_free_393453_393475;
  output OUT_CONDITION___internal_free_393453_393479;
  output OUT_CONDITION___internal_free_393453_393486;
  output OUT_CONDITION___internal_free_393453_393501;
  // Component and signal declarations
  wire [31:0] null_out_signal_BMEMORY_CTRLN_25_i0_out1_1;
  wire [31:0] null_out_signal_DPROXY_CTRLN_0_i0_out1_1;
  wire [31:0] out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0;
  wire [31:0] out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1;
  wire [31:0] out_MUX_36_reg_0_0_0_0;
  wire [31:0] out_MUX_38_reg_10_0_0_0;
  wire [31:0] out_MUX_44_reg_3_0_0_0;
  wire [31:0] out_MUX_48_reg_7_0_0_0;
  wire out_UUdata_converter_FU_10_i0_fu___internal_free_393453_393466;
  wire out_UUdata_converter_FU_15_i0_fu___internal_free_393453_393474;
  wire out_UUdata_converter_FU_20_i0_fu___internal_free_393453_393478;
  wire out_UUdata_converter_FU_23_i0_fu___internal_free_393453_393485;
  wire out_UUdata_converter_FU_8_i0_fu___internal_free_393453_393500;
  wire [31:0] out_addr_expr_FU_11_i0_fu___internal_free_393453_429854;
  wire out_const_0;
  wire [6:0] out_const_1;
  wire out_const_2;
  wire [2:0] out_const_3;
  wire [3:0] out_const_4;
  wire [1:0] out_const_5;
  wire [3:0] out_const_6;
  wire [31:0] out_const_7;
  wire [31:0] out_const_8;
  wire [19:0] out_const_9;
  wire [5:0] out_conv_out_const_1_7_6;
  wire [31:0] out_conv_out_const_9_20_32;
  wire out_lut_expr_FU_14_i0_fu___internal_free_393453_430311;
  wire out_lut_expr_FU_16_i0_fu___internal_free_393453_430326;
  wire out_lut_expr_FU_19_i0_fu___internal_free_393453_430329;
  wire out_read_cond_FU_12_i0_fu___internal_free_393453_393467;
  wire out_read_cond_FU_17_i0_fu___internal_free_393453_393475;
  wire out_read_cond_FU_21_i0_fu___internal_free_393453_393479;
  wire out_read_cond_FU_24_i0_fu___internal_free_393453_393486;
  wire out_read_cond_FU_9_i0_fu___internal_free_393453_393501;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_10_reg_10;
  wire [31:0] out_reg_11_reg_11;
  wire [31:0] out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [31:0] out_reg_14_reg_14;
  wire [31:0] out_reg_1_reg_1;
  wire [31:0] out_reg_2_reg_2;
  wire [31:0] out_reg_3_reg_3;
  wire out_reg_4_reg_4;
  wire out_reg_5_reg_5;
  wire out_reg_6_reg_6;
  wire [31:0] out_reg_7_reg_7;
  wire [31:0] out_reg_8_reg_8;
  wire [31:0] out_reg_9_reg_9;
  wire out_ui_eq_expr_FU_32_0_32_26_i0_fu___internal_free_393453_429847;
  wire out_ui_eq_expr_FU_32_32_32_27_i0_fu___internal_free_393453_429843;
  wire out_ui_eq_expr_FU_32_32_32_27_i1_fu___internal_free_393453_429876;
  wire out_ui_ge_expr_FU_32_32_32_28_i0_fu___internal_free_393453_429868;
  wire out_ui_gt_expr_FU_32_32_32_29_i0_fu___internal_free_393453_429857;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_30_i0_fu___internal_free_393453_429841;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_30_i1_fu___internal_free_393453_429874;
  wire out_ui_lt_expr_FU_32_32_32_31_i0_fu___internal_free_393453_429860;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_32_i0_fu___internal_free_393453_393489;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_32_i1_fu___internal_free_393453_393502;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_33_i0_fu___internal_free_393453_393468;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_34_i0_fu___internal_free_393453_393482;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_35_i0_fu___internal_free_393453_393487;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_35_i1_fu___internal_free_393453_393497;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_36_i0_fu___internal_free_393453_393484;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_36_i1_fu___internal_free_393453_393499;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  
  BMEMORY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_Min_oe_ram(1),
    .PORTSIZE_Min_oe_ram(2),
    .BITSIZE_Min_we_ram(1),
    .PORTSIZE_Min_we_ram(2),
    .BITSIZE_Mout_oe_ram(1),
    .PORTSIZE_Mout_oe_ram(2),
    .BITSIZE_Mout_we_ram(1),
    .PORTSIZE_Mout_we_ram(2),
    .BITSIZE_M_DataRdy(1),
    .PORTSIZE_M_DataRdy(2),
    .BITSIZE_Min_addr_ram(32),
    .PORTSIZE_Min_addr_ram(2),
    .BITSIZE_Mout_addr_ram(32),
    .PORTSIZE_Mout_addr_ram(2),
    .BITSIZE_M_Rdata_ram(32),
    .PORTSIZE_M_Rdata_ram(2),
    .BITSIZE_Min_Wdata_ram(32),
    .PORTSIZE_Min_Wdata_ram(2),
    .BITSIZE_Mout_Wdata_ram(32),
    .PORTSIZE_Mout_Wdata_ram(2),
    .BITSIZE_Min_data_ram_size(6),
    .PORTSIZE_Min_data_ram_size(2),
    .BITSIZE_Mout_data_ram_size(6),
    .PORTSIZE_Mout_data_ram_size(2)) BMEMORY_CTRLN_25_i0 (.out1({null_out_signal_BMEMORY_CTRLN_25_i0_out1_1,
      out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0}),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1}),
    .in3({6'b000000,
      out_conv_out_const_1_7_6}),
    .in4({1'b0,
      out_const_2}),
    .sel_LOAD({1'b0,
      fuselector_BMEMORY_CTRLN_25_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_BMEMORY_CTRLN_25_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  DPROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) DPROXY_CTRLN_0_i0 (.out1({null_out_signal_DPROXY_CTRLN_0_i0_out1_1,
      out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0}),
    .proxy_in1(proxy_in1_394369),
    .proxy_in2r(proxy_in2r_394369),
    .proxy_in2w(proxy_in2w_394369),
    .proxy_in3r(proxy_in3r_394369),
    .proxy_in3w(proxy_in3w_394369),
    .proxy_in4r(proxy_in4r_394369),
    .proxy_in4w(proxy_in4w_394369),
    .proxy_sel_LOAD(proxy_sel_LOAD_394369),
    .proxy_sel_STORE(proxy_sel_STORE_394369),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_2_reg_2}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_2_reg_2}),
    .in3r({6'b000000,
      out_conv_out_const_1_7_6}),
    .in3w({6'b000000,
      out_conv_out_const_1_7_6}),
    .in4r({1'b0,
      out_const_2}),
    .in4w({1'b0,
      out_const_2}),
    .sel_LOAD({1'b0,
      fuselector_DPROXY_CTRLN_0_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_DPROXY_CTRLN_0_i0_STORE}),
    .proxy_out1(proxy_out1_394369));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_25_i0_0_0_0 (.out1(out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0),
    .sel(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in2(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_25_i0_0_0_1 (.out1(out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1),
    .sel(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1),
    .in1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in2(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_25_i0_0_1_0 (.out1(out_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0),
    .sel(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0),
    .in1(out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0),
    .in2(out_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_25_i0_1_0_0 (.out1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0),
    .in1(out_reg_9_reg_9),
    .in2(out_reg_8_reg_8));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_25_i0_1_0_1 (.out1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1),
    .in1(out_reg_3_reg_3),
    .in2(out_reg_13_reg_13));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_25_i0_1_0_2 (.out1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2),
    .sel(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2),
    .in1(out_reg_1_reg_1),
    .in2(out_reg_0_reg_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_25_i0_1_1_0 (.out1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0),
    .in1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0),
    .in2(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 (.out1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1),
    .in1(out_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2),
    .in2(out_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_36_reg_0_0_0_0 (.out1(out_MUX_36_reg_0_0_0_0),
    .sel(selector_MUX_36_reg_0_0_0_0),
    .in1(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0),
    .in2(out_ui_pointer_plus_expr_FU_32_0_32_33_i0_fu___internal_free_393453_393468));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_38_reg_10_0_0_0 (.out1(out_MUX_38_reg_10_0_0_0),
    .sel(selector_MUX_38_reg_10_0_0_0),
    .in1(out_reg_12_reg_12),
    .in2(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_44_reg_3_0_0_0 (.out1(out_MUX_44_reg_3_0_0_0),
    .sel(selector_MUX_44_reg_3_0_0_0),
    .in1(out_reg_13_reg_13),
    .in2(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_48_reg_7_0_0_0 (.out1(out_MUX_48_reg_7_0_0_0),
    .sel(selector_MUX_48_reg_7_0_0_0),
    .in1(out_reg_13_reg_13),
    .in2(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_reg_0_reg_0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_3_reg_3));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_7_reg_7));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_ui_plus_expr_FU_32_32_32_32_i1_fu___internal_free_393453_393502));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_ui_plus_expr_FU_32_32_32_32_i0_fu___internal_free_393453_393489));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1110)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111100)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(20),
    .value(MEM_var_394369_428532)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_1_7_6 (.out1(out_conv_out_const_1_7_6),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(20),
    .BITSIZE_out1(32)) conv_out_const_9_20_32 (.out1(out_conv_out_const_9_20_32),
    .in1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_393466 (.out1(out_UUdata_converter_FU_10_i0_fu___internal_free_393453_393466),
    .in1(out_ui_eq_expr_FU_32_0_32_26_i0_fu___internal_free_393453_429847));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_free_393453_393467 (.out1(out_read_cond_FU_12_i0_fu___internal_free_393453_393467),
    .in1(out_UUdata_converter_FU_10_i0_fu___internal_free_393453_393466));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393468 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_33_i0_fu___internal_free_393453_393468),
    .in1(in_port_ap),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_393474 (.out1(out_UUdata_converter_FU_15_i0_fu___internal_free_393453_393474),
    .in1(out_lut_expr_FU_14_i0_fu___internal_free_393453_430311));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_free_393453_393475 (.out1(out_read_cond_FU_17_i0_fu___internal_free_393453_393475),
    .in1(out_UUdata_converter_FU_15_i0_fu___internal_free_393453_393474));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_393478 (.out1(out_UUdata_converter_FU_20_i0_fu___internal_free_393453_393478),
    .in1(out_lut_expr_FU_19_i0_fu___internal_free_393453_430329));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_free_393453_393479 (.out1(out_read_cond_FU_21_i0_fu___internal_free_393453_393479),
    .in1(out_UUdata_converter_FU_20_i0_fu___internal_free_393453_393478));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393482 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_34_i0_fu___internal_free_393453_393482),
    .in1(in_port_ap),
    .in2(out_const_8));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393484 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_36_i0_fu___internal_free_393453_393484),
    .in1(out_reg_0_reg_0),
    .in2(out_ui_lshift_expr_FU_32_0_32_30_i1_fu___internal_free_393453_429874));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_393485 (.out1(out_UUdata_converter_FU_23_i0_fu___internal_free_393453_393485),
    .in1(out_ui_eq_expr_FU_32_32_32_27_i1_fu___internal_free_393453_429876));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_free_393453_393486 (.out1(out_read_cond_FU_24_i0_fu___internal_free_393453_393486),
    .in1(out_UUdata_converter_FU_23_i0_fu___internal_free_393453_393485));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393487 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_35_i0_fu___internal_free_393453_393487),
    .in1(out_reg_7_reg_7),
    .in2(out_const_3));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu___internal_free_393453_393489 (.out1(out_ui_plus_expr_FU_32_32_32_32_i0_fu___internal_free_393453_393489),
    .in1(out_reg_13_reg_13),
    .in2(out_reg_10_reg_10));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393497 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_35_i1_fu___internal_free_393453_393497),
    .in1(out_reg_3_reg_3),
    .in2(out_const_3));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_free_393453_393499 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_36_i1_fu___internal_free_393453_393499),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_30_i0_fu___internal_free_393453_429841));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_393500 (.out1(out_UUdata_converter_FU_8_i0_fu___internal_free_393453_393500),
    .in1(out_ui_eq_expr_FU_32_32_32_27_i0_fu___internal_free_393453_429843));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_free_393453_393501 (.out1(out_read_cond_FU_9_i0_fu___internal_free_393453_393501),
    .in1(out_UUdata_converter_FU_8_i0_fu___internal_free_393453_393500));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu___internal_free_393453_393502 (.out1(out_ui_plus_expr_FU_32_32_32_32_i1_fu___internal_free_393453_393502),
    .in1(out_reg_10_reg_10),
    .in2(out_reg_13_reg_13));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu___internal_free_393453_429841 (.out1(out_ui_lshift_expr_FU_32_0_32_30_i0_fu___internal_free_393453_429841),
    .in1(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0),
    .in2(out_const_5));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_free_393453_429843 (.out1(out_ui_eq_expr_FU_32_32_32_27_i0_fu___internal_free_393453_429843),
    .in1(out_reg_14_reg_14),
    .in2(out_reg_0_reg_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu___internal_free_393453_429847 (.out1(out_ui_eq_expr_FU_32_0_32_26_i0_fu___internal_free_393453_429847),
    .in1(in_port_ap),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu___internal_free_393453_429854 (.out1(out_addr_expr_FU_11_i0_fu___internal_free_393453_429854),
    .in1(out_conv_out_const_9_20_32));
  ui_gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_free_393453_429857 (.out1(out_ui_gt_expr_FU_32_32_32_29_i0_fu___internal_free_393453_429857),
    .in1(out_reg_0_reg_0),
    .in2(out_reg_3_reg_3));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_free_393453_429860 (.out1(out_ui_lt_expr_FU_32_32_32_31_i0_fu___internal_free_393453_429860),
    .in1(out_reg_0_reg_0),
    .in2(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0));
  ui_ge_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_free_393453_429868 (.out1(out_ui_ge_expr_FU_32_32_32_28_i0_fu___internal_free_393453_429868),
    .in1(out_reg_3_reg_3),
    .in2(out_reg_13_reg_13));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu___internal_free_393453_429874 (.out1(out_ui_lshift_expr_FU_32_0_32_30_i1_fu___internal_free_393453_429874),
    .in1(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0),
    .in2(out_const_5));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_free_393453_429876 (.out1(out_ui_eq_expr_FU_32_32_32_27_i1_fu___internal_free_393453_429876),
    .in1(out_reg_11_reg_11),
    .in2(out_reg_7_reg_7));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu___internal_free_393453_430311 (.out1(out_lut_expr_FU_14_i0_fu___internal_free_393453_430311),
    .in1(out_const_4),
    .in2(out_reg_5_reg_5),
    .in3(out_reg_4_reg_4),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu___internal_free_393453_430326 (.out1(out_lut_expr_FU_16_i0_fu___internal_free_393453_430326),
    .in1(out_const_6),
    .in2(out_reg_5_reg_5),
    .in3(out_reg_4_reg_4),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu___internal_free_393453_430329 (.out1(out_lut_expr_FU_19_i0_fu___internal_free_393453_430329),
    .in1(out_const_4),
    .in2(out_ui_ge_expr_FU_32_32_32_28_i0_fu___internal_free_393453_429868),
    .in3(out_reg_6_reg_6),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_36_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_34_i0_fu___internal_free_393453_393482),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_38_reg_10_0_0_0),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_36_i0_fu___internal_free_393453_393484),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_32_i0_fu___internal_free_393453_393489),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_BMEMORY_CTRLN_25_i0_BMEMORY_CTRLN_25_i0),
    .wenable(wrenable_reg_13));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_36_i1_fu___internal_free_393453_393499),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_11_i0_fu___internal_free_393453_429854),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_44_reg_3_0_0_0),
    .wenable(wrenable_reg_3));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_gt_expr_FU_32_32_32_29_i0_fu___internal_free_393453_429857),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lt_expr_FU_32_32_32_31_i0_fu___internal_free_393453_429860),
    .wenable(wrenable_reg_5));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_16_i0_fu___internal_free_393453_430326),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_48_reg_7_0_0_0),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_35_i0_fu___internal_free_393453_393487),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_35_i1_fu___internal_free_393453_393497),
    .wenable(wrenable_reg_9));
  // io-signal post fix
  assign OUT_CONDITION___internal_free_393453_393467 = out_read_cond_FU_12_i0_fu___internal_free_393453_393467;
  assign OUT_CONDITION___internal_free_393453_393475 = out_read_cond_FU_17_i0_fu___internal_free_393453_393475;
  assign OUT_CONDITION___internal_free_393453_393479 = out_read_cond_FU_21_i0_fu___internal_free_393453_393479;
  assign OUT_CONDITION___internal_free_393453_393486 = out_read_cond_FU_24_i0_fu___internal_free_393453_393486;
  assign OUT_CONDITION___internal_free_393453_393501 = out_read_cond_FU_9_i0_fu___internal_free_393453_393501;

endmodule

// FSM based controller description for __internal_free
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller___internal_free(done_port,
  fuselector_BMEMORY_CTRLN_25_i0_LOAD,
  fuselector_BMEMORY_CTRLN_25_i0_STORE,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1,
  selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0,
  selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1,
  selector_MUX_36_reg_0_0_0_0,
  selector_MUX_38_reg_10_0_0_0,
  selector_MUX_44_reg_3_0_0_0,
  selector_MUX_48_reg_7_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION___internal_free_393453_393467,
  OUT_CONDITION___internal_free_393453_393475,
  OUT_CONDITION___internal_free_393453_393479,
  OUT_CONDITION___internal_free_393453_393486,
  OUT_CONDITION___internal_free_393453_393501,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION___internal_free_393453_393467;
  input OUT_CONDITION___internal_free_393453_393475;
  input OUT_CONDITION___internal_free_393453_393479;
  input OUT_CONDITION___internal_free_393453_393486;
  input OUT_CONDITION___internal_free_393453_393501;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_BMEMORY_CTRLN_25_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_25_i0_STORE;
  output fuselector_DPROXY_CTRLN_0_i0_LOAD;
  output fuselector_DPROXY_CTRLN_0_i0_STORE;
  output selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0;
  output selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1;
  output selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0;
  output selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1;
  output selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2;
  output selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0;
  output selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1;
  output selector_MUX_36_reg_0_0_0_0;
  output selector_MUX_38_reg_10_0_0_0;
  output selector_MUX_44_reg_3_0_0_0;
  output selector_MUX_48_reg_7_0_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_2;
  output wrenable_reg_3;
  output wrenable_reg_4;
  output wrenable_reg_5;
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [4:0] S_10 = 5'd10,
    S_11 = 5'd11,
    S_27 = 5'd27,
    S_12 = 5'd12,
    S_13 = 5'd13,
    S_14 = 5'd14,
    S_15 = 5'd15,
    S_16 = 5'd16,
    S_17 = 5'd17,
    S_18 = 5'd18,
    S_19 = 5'd19,
    S_20 = 5'd20,
    S_21 = 5'd21,
    S_22 = 5'd22,
    S_23 = 5'd23,
    S_24 = 5'd24,
    S_25 = 5'd25,
    S_26 = 5'd26,
    S_3 = 5'd3,
    S_4 = 5'd4,
    S_5 = 5'd5,
    S_6 = 5'd6,
    S_7 = 5'd7,
    S_8 = 5'd8,
    S_9 = 5'd9,
    S_0 = 5'd0,
    S_1 = 5'd1,
    S_2 = 5'd2;
  reg [4:0] _present_state=S_10, _next_state;
  reg done_port;
  reg fuselector_BMEMORY_CTRLN_25_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_25_i0_STORE;
  reg fuselector_DPROXY_CTRLN_0_i0_LOAD;
  reg fuselector_DPROXY_CTRLN_0_i0_STORE;
  reg selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0;
  reg selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1;
  reg selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0;
  reg selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1;
  reg selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2;
  reg selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0;
  reg selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1;
  reg selector_MUX_36_reg_0_0_0_0;
  reg selector_MUX_38_reg_10_0_0_0;
  reg selector_MUX_44_reg_3_0_0_0;
  reg selector_MUX_48_reg_7_0_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_2;
  reg wrenable_reg_3;
  reg wrenable_reg_4;
  reg wrenable_reg_5;
  reg wrenable_reg_6;
  reg wrenable_reg_7;
  reg wrenable_reg_8;
  reg wrenable_reg_9;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_10;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_25_i0_STORE = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0 = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1 = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 = 1'b0;
    selector_MUX_36_reg_0_0_0_0 = 1'b0;
    selector_MUX_38_reg_10_0_0_0 = 1'b0;
    selector_MUX_44_reg_3_0_0_0 = 1'b0;
    selector_MUX_48_reg_7_0_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_9 = 1'b0;
    case (_present_state)
      S_10 :
        if(start_port == 1'b1)
        begin
          _next_state = S_11;
        end
        else
        begin
          _next_state = S_10;
        end
      S_11 :
        begin
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_2 = 1'b1;
          if (OUT_CONDITION___internal_free_393453_393467 == 1'b0)
            begin
              _next_state = S_12;
            end
          else
            begin
              _next_state = S_27;
              done_port = 1'b1;
              wrenable_reg_0 = 1'b0;
              wrenable_reg_1 = 1'b0;
              wrenable_reg_2 = 1'b0;
            end
        end
      S_27 :
        begin
          _next_state = S_10;
        end
      S_12 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          wrenable_reg_3 = 1'b1;
          _next_state = S_13;
        end
      S_13 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1 = 1'b1;
          wrenable_reg_4 = 1'b1;
          _next_state = S_14;
        end
      S_14 :
        begin
          wrenable_reg_13 = 1'b1;
          wrenable_reg_5 = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          selector_MUX_48_reg_7_0_0_0 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          if (OUT_CONDITION___internal_free_393453_393475 == 1'b1)
            begin
              _next_state = S_17;
              wrenable_reg_6 = 1'b0;
            end
          else
            begin
              _next_state = S_16;
              selector_MUX_48_reg_7_0_0_0 = 1'b0;
              wrenable_reg_7 = 1'b0;
            end
        end
      S_16 :
        begin
          selector_MUX_44_reg_3_0_0_0 = 1'b1;
          selector_MUX_48_reg_7_0_0_0 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_7 = 1'b1;
          if (OUT_CONDITION___internal_free_393453_393479 == 1'b1)
            begin
              _next_state = S_17;
              selector_MUX_44_reg_3_0_0_0 = 1'b0;
              wrenable_reg_3 = 1'b0;
            end
          else
            begin
              _next_state = S_13;
              selector_MUX_48_reg_7_0_0_0 = 1'b0;
              wrenable_reg_7 = 1'b0;
            end
        end
      S_17 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_18;
        end
      S_18 :
        begin
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          _next_state = S_19;
        end
      S_19 :
        begin
          if (OUT_CONDITION___internal_free_393453_393486 == 1'b1)
            begin
              _next_state = S_20;
            end
          else
            begin
              _next_state = S_3;
            end
        end
      S_20 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0 = 1'b1;
          _next_state = S_21;
        end
      S_21 :
        begin
          wrenable_reg_13 = 1'b1;
          _next_state = S_22;
        end
      S_22 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_STORE = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 = 1'b1;
          wrenable_reg_12 = 1'b1;
          _next_state = S_23;
        end
      S_23 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1 = 1'b1;
          _next_state = S_24;
        end
      S_24 :
        begin
          wrenable_reg_13 = 1'b1;
          _next_state = S_25;
        end
      S_25 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          _next_state = S_26;
        end
      S_26 :
        begin
          selector_MUX_38_reg_10_0_0_0 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_7 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0 = 1'b1;
          _next_state = S_5;
        end
      S_5 :
        begin
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          _next_state = S_6;
        end
      S_6 :
        begin
          if (OUT_CONDITION___internal_free_393453_393501 == 1'b1)
            begin
              _next_state = S_7;
            end
          else
            begin
              _next_state = S_0;
            end
        end
      S_7 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0 = 1'b1;
          _next_state = S_8;
        end
      S_8 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1 = 1'b1;
          _next_state = S_9;
        end
      S_9 :
        begin
          selector_MUX_36_reg_0_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          _next_state = S_0;
        end
      S_0 :
        begin
          fuselector_BMEMORY_CTRLN_25_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0 = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1 = 1'b1;
          _next_state = S_1;
        end
      S_1 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b1;
          _next_state = S_2;
          done_port = 1'b1;
        end
      S_2 :
        begin
          _next_state = S_10;
        end
      default :
        begin
          _next_state = S_10;
        end
    endcase
  end
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Marco Lattuada <marco.lattuada@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module flipflop_AR(clock,
  reset,
  in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input in1;
  // OUT
  output out1;
  
  reg reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock or negedge reset)
    if (reset == 1'b0)
      reg_out1 <= {BITSIZE_out1{1'b0}};
    else
      reg_out1 <= in1;
endmodule

// Top component for __internal_free
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module __internal_free(clock,
  reset,
  start_port,
  done_port,
  ap,
  M_Rdata_ram,
  M_DataRdy,
  proxy_out1_394369,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  proxy_in1_394369,
  proxy_in2r_394369,
  proxy_in2w_394369,
  proxy_in3r_394369,
  proxy_in3w_394369,
  proxy_in4r_394369,
  proxy_in4w_394369,
  proxy_sel_LOAD_394369,
  proxy_sel_STORE_394369,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  parameter MEM_var_394369_428532=524288;
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] ap;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] proxy_out1_394369;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  // OUT
  output done_port;
  output [63:0] proxy_in1_394369;
  output [63:0] proxy_in2r_394369;
  output [63:0] proxy_in2w_394369;
  output [11:0] proxy_in3r_394369;
  output [11:0] proxy_in3w_394369;
  output [1:0] proxy_in4r_394369;
  output [1:0] proxy_in4w_394369;
  output [1:0] proxy_sel_LOAD_394369;
  output [1:0] proxy_sel_STORE_394369;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  // Component and signal declarations
  wire OUT_CONDITION___internal_free_393453_393467;
  wire OUT_CONDITION___internal_free_393453_393475;
  wire OUT_CONDITION___internal_free_393453_393479;
  wire OUT_CONDITION___internal_free_393453_393486;
  wire OUT_CONDITION___internal_free_393453_393501;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_BMEMORY_CTRLN_25_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_25_i0_STORE;
  wire fuselector_DPROXY_CTRLN_0_i0_LOAD;
  wire fuselector_DPROXY_CTRLN_0_i0_STORE;
  wire [31:0] in_port_ap_SIGI1;
  wire [31:0] in_port_ap_SIGI2;
  wire selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0;
  wire selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1;
  wire selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0;
  wire selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1;
  wire selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2;
  wire selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0;
  wire selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1;
  wire selector_MUX_36_reg_0_0_0_0;
  wire selector_MUX_38_reg_10_0_0_0;
  wire selector_MUX_44_reg_3_0_0_0;
  wire selector_MUX_48_reg_7_0_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_2;
  wire wrenable_reg_3;
  wire wrenable_reg_4;
  wire wrenable_reg_5;
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller___internal_free Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_BMEMORY_CTRLN_25_i0_LOAD(fuselector_BMEMORY_CTRLN_25_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_25_i0_STORE(fuselector_BMEMORY_CTRLN_25_i0_STORE),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1),
    .selector_MUX_36_reg_0_0_0_0(selector_MUX_36_reg_0_0_0_0),
    .selector_MUX_38_reg_10_0_0_0(selector_MUX_38_reg_10_0_0_0),
    .selector_MUX_44_reg_3_0_0_0(selector_MUX_44_reg_3_0_0_0),
    .selector_MUX_48_reg_7_0_0_0(selector_MUX_48_reg_7_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION___internal_free_393453_393467(OUT_CONDITION___internal_free_393453_393467),
    .OUT_CONDITION___internal_free_393453_393475(OUT_CONDITION___internal_free_393453_393475),
    .OUT_CONDITION___internal_free_393453_393479(OUT_CONDITION___internal_free_393453_393479),
    .OUT_CONDITION___internal_free_393453_393486(OUT_CONDITION___internal_free_393453_393486),
    .OUT_CONDITION___internal_free_393453_393501(OUT_CONDITION___internal_free_393453_393501),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_free #(.MEM_var_394369_428532(MEM_var_394369_428532)) Datapath_i (.proxy_in1_394369(proxy_in1_394369),
    .proxy_in2r_394369(proxy_in2r_394369),
    .proxy_in2w_394369(proxy_in2w_394369),
    .proxy_in3r_394369(proxy_in3r_394369),
    .proxy_in3w_394369(proxy_in3w_394369),
    .proxy_in4r_394369(proxy_in4r_394369),
    .proxy_in4w_394369(proxy_in4w_394369),
    .proxy_sel_LOAD_394369(proxy_sel_LOAD_394369),
    .proxy_sel_STORE_394369(proxy_sel_STORE_394369),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION___internal_free_393453_393467(OUT_CONDITION___internal_free_393453_393467),
    .OUT_CONDITION___internal_free_393453_393475(OUT_CONDITION___internal_free_393453_393475),
    .OUT_CONDITION___internal_free_393453_393479(OUT_CONDITION___internal_free_393453_393479),
    .OUT_CONDITION___internal_free_393453_393486(OUT_CONDITION___internal_free_393453_393486),
    .OUT_CONDITION___internal_free_393453_393501(OUT_CONDITION___internal_free_393453_393501),
    .clock(clock),
    .reset(reset),
    .in_port_ap(in_port_ap_SIGI2),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .proxy_out1_394369(proxy_out1_394369),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .fuselector_BMEMORY_CTRLN_25_i0_LOAD(fuselector_BMEMORY_CTRLN_25_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_25_i0_STORE(fuselector_BMEMORY_CTRLN_25_i0_STORE),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_0_1),
    .selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0(selector_MUX_0_BMEMORY_CTRLN_25_i0_0_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_0_2),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1(selector_MUX_1_BMEMORY_CTRLN_25_i0_1_1_1),
    .selector_MUX_36_reg_0_0_0_0(selector_MUX_36_reg_0_0_0_0),
    .selector_MUX_38_reg_10_0_0_0(selector_MUX_38_reg_10_0_0_0),
    .selector_MUX_44_reg_3_0_0_0(selector_MUX_44_reg_3_0_0_0),
    .selector_MUX_48_reg_7_0_0_0(selector_MUX_48_reg_7_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) in_port_ap_REG (.out1(in_port_ap_SIGI2),
    .clock(clock),
    .reset(reset),
    .in1(in_port_ap_SIGI1));
  // io-signal post fix
  assign in_port_ap_SIGI1 = ap;
  assign done_port = done_delayed_REG_signal_out;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module PROXY_CTRLN(in1,
  in2,
  in3,
  in4,
  sel_LOAD,
  sel_STORE,
  out1,
  proxy_in1,
  proxy_in2,
  proxy_in3,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_in4=1, PORTSIZE_in4=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2=1, PORTSIZE_proxy_in2=2,
    BITSIZE_proxy_in3=1, PORTSIZE_proxy_in3=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_in4-1:0] in4;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  output [(PORTSIZE_proxy_in2*BITSIZE_proxy_in2)+(-1):0] proxy_in2;
  output [(PORTSIZE_proxy_in3*BITSIZE_proxy_in3)+(-1):0] proxy_in3;
  output [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  output [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  
  wire [PORTSIZE_sel_STORE-1:0] int_sel_STORE;
  wire [PORTSIZE_sel_LOAD-1:0] int_sel_LOAD;
  assign int_sel_STORE = sel_STORE & in4;
  assign int_sel_LOAD = sel_LOAD & in4;
  generate
  genvar i0;
  for (i0=0; i0<PORTSIZE_out1; i0=i0+1)
    begin : L0
      assign out1[(i0+1)*BITSIZE_out1-1:i0*BITSIZE_out1] = proxy_out1[(i0+1)*BITSIZE_proxy_out1-1:i0*BITSIZE_proxy_out1];
    end
  endgenerate
  generate
  genvar i1;
  for (i1=0; i1<PORTSIZE_in1; i1=i1+1)
    begin : L1
      assign proxy_in1[(i1+1)*BITSIZE_proxy_in1-1:i1*BITSIZE_proxy_in1] = int_sel_STORE[i1] ? in1[(i1+1)*BITSIZE_in1-1:i1*BITSIZE_in1] : 0;
    end
  endgenerate
  generate
  genvar i2;
  for (i2=0; i2<PORTSIZE_in2; i2=i2+1)
    begin : L2
      assign proxy_in2[(i2+1)*BITSIZE_proxy_in2-1:i2*BITSIZE_proxy_in2] = int_sel_LOAD[i2]|int_sel_STORE[i2] ? in2[(i2+1)*BITSIZE_in2-1:i2*BITSIZE_in2] : 0;
    end
  endgenerate
  generate
  genvar i3;
  for (i3=0; i3<PORTSIZE_in3; i3=i3+1)
    begin : L3
      assign proxy_in3[(i3+1)*BITSIZE_proxy_in3-1:i3*BITSIZE_proxy_in3] = int_sel_LOAD[i3]|int_sel_STORE[i3] ? in3[(i3+1)*BITSIZE_in3-1:i3*BITSIZE_in3] : 0;
    end
  endgenerate
  assign proxy_sel_LOAD = int_sel_LOAD;
  assign proxy_sel_STORE = int_sel_STORE;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_ior_concat_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1,
    OFFSET_PARAMETER=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  localparam nbit_out = BITSIZE_out1 > OFFSET_PARAMETER ? BITSIZE_out1 : 1+OFFSET_PARAMETER;
  wire [nbit_out-1:0] tmp_in1;
  wire [OFFSET_PARAMETER-1:0] tmp_in2;
  generate
    if(BITSIZE_in1 >= nbit_out)
      assign tmp_in1=in1[nbit_out-1:0];
    else
      assign tmp_in1={{(nbit_out-BITSIZE_in1){1'b0}},in1};
  endgenerate
  generate
    if(BITSIZE_in2 >= OFFSET_PARAMETER)
      assign tmp_in2=in2[OFFSET_PARAMETER-1:0];
    else
      assign tmp_in2={{(OFFSET_PARAMETER-BITSIZE_in2){1'b0}},in2};
  endgenerate
  assign out1 = {tmp_in1[nbit_out-1:OFFSET_PARAMETER] , tmp_in2};
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_max_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 > in2 ? in1 : in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_minus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 - in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module bus_merger(in1,
  out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_out1=1;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  function [BITSIZE_out1-1:0] merge;
    input [BITSIZE_in1*PORTSIZE_in1-1:0] m;
    reg [BITSIZE_out1-1:0] res;
    integer i1;
  begin
    res={BITSIZE_in1{1'b0}};
    for(i1 = 0; i1 < PORTSIZE_in1; i1 = i1 + 1)
    begin
      res = res | m[i1*BITSIZE_in1 +:BITSIZE_in1];
    end
    merge = res;
  end
  endfunction
  
  assign out1 = merge(in1);
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module join_signal(in1,
  out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_out1=1;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  generate
  genvar i1;
  for (i1=0; i1<PORTSIZE_in1; i1=i1+1)
    begin : L1
      assign out1[(i1+1)*(BITSIZE_out1/PORTSIZE_in1)-1:i1*(BITSIZE_out1/PORTSIZE_in1)] = in1[(i1+1)*BITSIZE_in1-1:i1*BITSIZE_in1];
    end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module split_signal(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1, PORTSIZE_out1=2;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  assign out1 = in1;
endmodule

// Datapath RTL description for __internal_malloc
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_malloc(clock,
  reset,
  in_port_nbytes,
  return_port,
  M_Rdata_ram,
  M_DataRdy,
  proxy_out1_394369,
  proxy_in1_394369,
  proxy_in2r_394369,
  proxy_in2w_394369,
  proxy_in3r_394369,
  proxy_in3w_394369,
  proxy_in4r_394369,
  proxy_in4w_394369,
  proxy_sel_LOAD_394369,
  proxy_sel_STORE_394369,
  proxy_out1_394372,
  proxy_in1_394372,
  proxy_in2_394372,
  proxy_in3_394372,
  proxy_sel_LOAD_394372,
  proxy_sel_STORE_394372,
  proxy_out1_394377,
  proxy_in1_394377,
  proxy_in2_394377,
  proxy_in3_394377,
  proxy_sel_LOAD_394377,
  proxy_sel_STORE_394377,
  proxy_out1_395271,
  proxy_in1_395271,
  proxy_in2r_395271,
  proxy_in2w_395271,
  proxy_in3r_395271,
  proxy_in3w_395271,
  proxy_in4r_395271,
  proxy_in4w_395271,
  proxy_sel_LOAD_395271,
  proxy_sel_STORE_395271,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  fuselector_BMEMORY_CTRLN_57_i0_LOAD,
  fuselector_BMEMORY_CTRLN_57_i0_STORE,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  fuselector_DPROXY_CTRLN_3_i0_LOAD,
  fuselector_DPROXY_CTRLN_3_i0_STORE,
  selector_IN_UNBOUNDED___internal_malloc_393256_393314,
  selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0,
  selector_MUX_49_gimple_return_FU_45_i0_0_0_0,
  selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0,
  selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0,
  selector_MUX_61_reg_12_0_0_0,
  selector_MUX_63_reg_14_0_0_0,
  selector_MUX_64_reg_15_0_0_0,
  selector_MUX_64_reg_15_0_0_1,
  selector_MUX_65_reg_16_0_0_0,
  selector_MUX_69_reg_2_0_0_0,
  selector_MUX_73_reg_23_0_0_0,
  selector_MUX_74_reg_24_0_0_0,
  fuselector_PROXY_CTRLN_1_i0_LOAD,
  fuselector_PROXY_CTRLN_1_i0_STORE,
  fuselector_PROXY_CTRLN_1_i1_LOAD,
  fuselector_PROXY_CTRLN_1_i1_STORE,
  fuselector_PROXY_CTRLN_2_i0_LOAD,
  fuselector_PROXY_CTRLN_2_i0_STORE,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION___internal_malloc_393256_393268,
  OUT_CONDITION___internal_malloc_393256_393276,
  OUT_CONDITION___internal_malloc_393256_393288,
  OUT_CONDITION___internal_malloc_393256_393306,
  OUT_CONDITION___internal_malloc_393256_393309,
  OUT_CONDITION___internal_malloc_393256_393318,
  OUT_CONDITION___internal_malloc_393256_393327,
  OUT_UNBOUNDED___internal_malloc_393256_393314);
  parameter MEM_var_394369_428532=524288,
    MEM_var_394372_428532=524288,
    MEM_var_394377_428532=1048576,
    MEM_var_395271_428532=524288;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_nbytes;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] proxy_out1_394369;
  input [63:0] proxy_out1_394372;
  input [63:0] proxy_out1_394377;
  input [63:0] proxy_out1_395271;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  input fuselector_BMEMORY_CTRLN_57_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_57_i0_STORE;
  input fuselector_DPROXY_CTRLN_0_i0_LOAD;
  input fuselector_DPROXY_CTRLN_0_i0_STORE;
  input fuselector_DPROXY_CTRLN_3_i0_LOAD;
  input fuselector_DPROXY_CTRLN_3_i0_STORE;
  input selector_IN_UNBOUNDED___internal_malloc_393256_393314;
  input selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0;
  input selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1;
  input selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0;
  input selector_MUX_49_gimple_return_FU_45_i0_0_0_0;
  input selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0;
  input selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0;
  input selector_MUX_61_reg_12_0_0_0;
  input selector_MUX_63_reg_14_0_0_0;
  input selector_MUX_64_reg_15_0_0_0;
  input selector_MUX_64_reg_15_0_0_1;
  input selector_MUX_65_reg_16_0_0_0;
  input selector_MUX_69_reg_2_0_0_0;
  input selector_MUX_73_reg_23_0_0_0;
  input selector_MUX_74_reg_24_0_0_0;
  input fuselector_PROXY_CTRLN_1_i0_LOAD;
  input fuselector_PROXY_CTRLN_1_i0_STORE;
  input fuselector_PROXY_CTRLN_1_i1_LOAD;
  input fuselector_PROXY_CTRLN_1_i1_STORE;
  input fuselector_PROXY_CTRLN_2_i0_LOAD;
  input fuselector_PROXY_CTRLN_2_i0_STORE;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
  input wrenable_reg_15;
  input wrenable_reg_16;
  input wrenable_reg_17;
  input wrenable_reg_18;
  input wrenable_reg_19;
  input wrenable_reg_2;
  input wrenable_reg_20;
  input wrenable_reg_21;
  input wrenable_reg_22;
  input wrenable_reg_23;
  input wrenable_reg_24;
  input wrenable_reg_25;
  input wrenable_reg_26;
  input wrenable_reg_27;
  input wrenable_reg_28;
  input wrenable_reg_29;
  input wrenable_reg_3;
  input wrenable_reg_30;
  input wrenable_reg_4;
  input wrenable_reg_5;
  input wrenable_reg_6;
  input wrenable_reg_7;
  input wrenable_reg_8;
  input wrenable_reg_9;
  // OUT
  output [31:0] return_port;
  output [63:0] proxy_in1_394369;
  output [63:0] proxy_in2r_394369;
  output [63:0] proxy_in2w_394369;
  output [11:0] proxy_in3r_394369;
  output [11:0] proxy_in3w_394369;
  output [1:0] proxy_in4r_394369;
  output [1:0] proxy_in4w_394369;
  output [1:0] proxy_sel_LOAD_394369;
  output [1:0] proxy_sel_STORE_394369;
  output [63:0] proxy_in1_394372;
  output [63:0] proxy_in2_394372;
  output [11:0] proxy_in3_394372;
  output [1:0] proxy_sel_LOAD_394372;
  output [1:0] proxy_sel_STORE_394372;
  output [63:0] proxy_in1_394377;
  output [63:0] proxy_in2_394377;
  output [11:0] proxy_in3_394377;
  output [1:0] proxy_sel_LOAD_394377;
  output [1:0] proxy_sel_STORE_394377;
  output [63:0] proxy_in1_395271;
  output [63:0] proxy_in2r_395271;
  output [63:0] proxy_in2w_395271;
  output [11:0] proxy_in3r_395271;
  output [11:0] proxy_in3w_395271;
  output [1:0] proxy_in4r_395271;
  output [1:0] proxy_in4w_395271;
  output [1:0] proxy_sel_LOAD_395271;
  output [1:0] proxy_sel_STORE_395271;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  output OUT_CONDITION___internal_malloc_393256_393268;
  output OUT_CONDITION___internal_malloc_393256_393276;
  output OUT_CONDITION___internal_malloc_393256_393288;
  output OUT_CONDITION___internal_malloc_393256_393306;
  output OUT_CONDITION___internal_malloc_393256_393309;
  output OUT_CONDITION___internal_malloc_393256_393318;
  output OUT_CONDITION___internal_malloc_393256_393327;
  output OUT_UNBOUNDED___internal_malloc_393256_393314;
  // Component and signal declarations
  wire [31:0] null_out_signal_BMEMORY_CTRLN_57_i0_out1_1;
  wire [31:0] null_out_signal_DPROXY_CTRLN_0_i0_out1_1;
  wire [31:0] null_out_signal_DPROXY_CTRLN_3_i0_out1_1;
  wire [31:0] null_out_signal_PROXY_CTRLN_1_i0_out1_0;
  wire [31:0] null_out_signal_PROXY_CTRLN_1_i0_out1_1;
  wire [7:0] null_out_signal_PROXY_CTRLN_2_i0_out1_0;
  wire [7:0] null_out_signal_PROXY_CTRLN_2_i0_out1_1;
  wire [31:0] out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0;
  wire [31:0] out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0;
  wire [31:0] out_DPROXY_CTRLN_3_i0_DPROXY_CTRLN_3_i0;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0;
  wire [31:0] out_MUX_49_gimple_return_FU_45_i0_0_0_0;
  wire [31:0] out_MUX_4_DPROXY_CTRLN_0_i0_0_0_0;
  wire [31:0] out_MUX_5_DPROXY_CTRLN_0_i0_1_0_0;
  wire [31:0] out_MUX_61_reg_12_0_0_0;
  wire [31:0] out_MUX_63_reg_14_0_0_0;
  wire [31:0] out_MUX_64_reg_15_0_0_0;
  wire [31:0] out_MUX_64_reg_15_0_0_1;
  wire [31:0] out_MUX_65_reg_16_0_0_0;
  wire [31:0] out_MUX_69_reg_2_0_0_0;
  wire [31:0] out_MUX_73_reg_23_0_0_0;
  wire [31:0] out_MUX_74_reg_24_0_0_0;
  wire out_UUdata_converter_FU_15_i0_fu___internal_malloc_393256_393287;
  wire out_UUdata_converter_FU_24_i0_fu___internal_malloc_393256_393326;
  wire out_UUdata_converter_FU_33_i0_fu___internal_malloc_393256_393305;
  wire out_UUdata_converter_FU_41_i0_fu___internal_malloc_393256_393275;
  wire out_UUdata_converter_FU_43_i0_fu___internal_malloc_393256_393317;
  wire out_UUdata_converter_FU_50_i0_fu___internal_malloc_393256_393267;
  wire out_UUdata_converter_FU_55_i0_fu___internal_malloc_393256_393308;
  wire [31:0] out_addr_expr_FU_49_i0_fu___internal_malloc_393256_429828;
  wire [31:0] out_addr_expr_FU_51_i0_fu___internal_malloc_393256_429740;
  wire [31:0] out_addr_expr_FU_52_i0_fu___internal_malloc_393256_429732;
  wire [31:0] out_addr_expr_FU_53_i0_fu___internal_malloc_393256_429799;
  wire out_const_0;
  wire [31:0] out_const_1;
  wire [1:0] out_const_10;
  wire [18:0] out_const_11;
  wire [2:0] out_const_12;
  wire [19:0] out_const_13;
  wire [31:0] out_const_14;
  wire [19:0] out_const_15;
  wire [6:0] out_const_2;
  wire out_const_3;
  wire [1:0] out_const_4;
  wire [2:0] out_const_5;
  wire [3:0] out_const_6;
  wire [4:0] out_const_7;
  wire [2:0] out_const_8;
  wire [31:0] out_const_9;
  wire [10:0] out_conv_in_port_nbytes_32_11;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [31:0] out_conv_out_const_13_20_32;
  wire [31:0] out_conv_out_const_15_20_32;
  wire [5:0] out_conv_out_const_2_7_6;
  wire [31:0] out_conv_out_reg_1_reg_1_8_32;
  wire [31:0] out_conv_out_reg_3_reg_3_8_32;
  wire out_read_cond_FU_16_i0_fu___internal_malloc_393256_393288;
  wire out_read_cond_FU_25_i0_fu___internal_malloc_393256_393327;
  wire out_read_cond_FU_34_i0_fu___internal_malloc_393256_393306;
  wire out_read_cond_FU_42_i0_fu___internal_malloc_393256_393276;
  wire out_read_cond_FU_44_i0_fu___internal_malloc_393256_393318;
  wire out_read_cond_FU_54_i0_fu___internal_malloc_393256_393268;
  wire out_read_cond_FU_56_i0_fu___internal_malloc_393256_393309;
  wire [7:0] out_reg_0_reg_0;
  wire [31:0] out_reg_10_reg_10;
  wire out_reg_11_reg_11;
  wire [31:0] out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [31:0] out_reg_14_reg_14;
  wire [31:0] out_reg_15_reg_15;
  wire [31:0] out_reg_16_reg_16;
  wire [31:0] out_reg_17_reg_17;
  wire [31:0] out_reg_18_reg_18;
  wire [31:0] out_reg_19_reg_19;
  wire [7:0] out_reg_1_reg_1;
  wire [31:0] out_reg_20_reg_20;
  wire [31:0] out_reg_21_reg_21;
  wire out_reg_22_reg_22;
  wire [31:0] out_reg_23_reg_23;
  wire [31:0] out_reg_24_reg_24;
  wire [31:0] out_reg_25_reg_25;
  wire [31:0] out_reg_26_reg_26;
  wire [31:0] out_reg_27_reg_27;
  wire [31:0] out_reg_28_reg_28;
  wire [31:0] out_reg_29_reg_29;
  wire [31:0] out_reg_2_reg_2;
  wire [31:0] out_reg_30_reg_30;
  wire [7:0] out_reg_3_reg_3;
  wire [31:0] out_reg_4_reg_4;
  wire [31:0] out_reg_5_reg_5;
  wire [31:0] out_reg_6_reg_6;
  wire [7:0] out_reg_7_reg_7;
  wire [31:0] out_reg_8_reg_8;
  wire [31:0] out_reg_9_reg_9;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_58_i0_fu___internal_malloc_393256_430271;
  wire [7:0] out_ui_bit_ior_concat_expr_FU_59_i0_fu___internal_malloc_393256_393265;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_60_i0_fu___internal_malloc_393256_393307;
  wire out_ui_eq_expr_FU_32_0_32_61_i0_fu___internal_malloc_393256_429794;
  wire out_ui_eq_expr_FU_32_0_32_61_i1_fu___internal_malloc_393256_429824;
  wire out_ui_eq_expr_FU_32_32_32_62_i0_fu___internal_malloc_393256_429718;
  wire out_ui_eq_expr_FU_32_32_32_62_i1_fu___internal_malloc_393256_429724;
  wire out_ui_gt_expr_FU_32_32_32_63_i0_fu___internal_malloc_393256_429721;
  wire out_ui_gt_expr_FU_32_32_32_63_i1_fu___internal_malloc_393256_429780;
  wire [10:0] out_ui_lshift_expr_FU_16_0_16_64_i0_fu___internal_malloc_393256_393282;
  wire [10:0] out_ui_lshift_expr_FU_16_0_16_65_i0_fu___internal_malloc_393256_430242;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_66_i0_fu___internal_malloc_393256_429817;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_66_i1_fu___internal_malloc_393256_430267;
  wire [7:0] out_ui_lshift_expr_FU_8_0_8_67_i0_fu___internal_malloc_393256_430252;
  wire out_ui_lt_expr_FU_32_0_32_68_i0_fu___internal_malloc_393256_429831;
  wire [7:0] out_ui_max_expr_FU_8_0_8_69_i0_fu___internal_malloc_393256_393281;
  wire [31:0] out_ui_minus_expr_FU_32_32_32_70_i0_fu___internal_malloc_393256_393292;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_71_i0_fu___internal_malloc_393256_430264;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i0_fu___internal_malloc_393256_393273;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i1_fu___internal_malloc_393256_393291;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i2_fu___internal_malloc_393256_393295;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i3_fu___internal_malloc_393256_393311;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i4_fu___internal_malloc_393256_393324;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_72_i5_fu___internal_malloc_393256_429754;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_73_i0_fu___internal_malloc_393256_393300;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_73_i1_fu___internal_malloc_393256_393313;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_74_i0_fu___internal_malloc_393256_393294;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_74_i1_fu___internal_malloc_393256_393310;
  wire [7:0] out_ui_rshift_expr_FU_16_0_16_75_i0_fu___internal_malloc_393256_393264;
  wire [5:0] out_ui_rshift_expr_FU_16_0_16_76_i0_fu___internal_malloc_393256_430235;
  wire [7:0] out_ui_rshift_expr_FU_16_0_16_77_i0_fu___internal_malloc_393256_430262;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_78_i0_fu___internal_malloc_393256_430258;
  wire [5:0] out_ui_rshift_expr_FU_8_0_8_79_i0_fu___internal_malloc_393256_430247;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  wire [31:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6;
  wire [31:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7;
  wire [31:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8;
  wire s_done_fu___internal_malloc_393256_393314;
  wire [63:0] sig_in_bus_mergerMout_Wdata_ram0_0;
  wire [63:0] sig_in_bus_mergerMout_Wdata_ram0_1;
  wire [63:0] sig_in_bus_mergerMout_addr_ram1_0;
  wire [63:0] sig_in_bus_mergerMout_addr_ram1_1;
  wire [11:0] sig_in_bus_mergerMout_data_ram_size2_0;
  wire [11:0] sig_in_bus_mergerMout_data_ram_size2_1;
  wire [1:0] sig_in_bus_mergerMout_oe_ram3_0;
  wire [1:0] sig_in_bus_mergerMout_oe_ram3_1;
  wire [1:0] sig_in_bus_mergerMout_we_ram4_0;
  wire [1:0] sig_in_bus_mergerMout_we_ram4_1;
  wire [63:0] sig_in_bus_mergerproxy_in1_3943695_0;
  wire [63:0] sig_in_bus_mergerproxy_in1_3943695_1;
  wire [63:0] sig_in_bus_mergerproxy_in2r_39436911_0;
  wire [63:0] sig_in_bus_mergerproxy_in2r_39436911_1;
  wire [63:0] sig_in_bus_mergerproxy_in2w_39436913_0;
  wire [63:0] sig_in_bus_mergerproxy_in2w_39436913_1;
  wire [11:0] sig_in_bus_mergerproxy_in3r_39436917_0;
  wire [11:0] sig_in_bus_mergerproxy_in3r_39436917_1;
  wire [11:0] sig_in_bus_mergerproxy_in3w_39436919_0;
  wire [11:0] sig_in_bus_mergerproxy_in3w_39436919_1;
  wire [1:0] sig_in_bus_mergerproxy_in4r_39436921_0;
  wire [1:0] sig_in_bus_mergerproxy_in4r_39436921_1;
  wire [1:0] sig_in_bus_mergerproxy_in4w_39436923_0;
  wire [1:0] sig_in_bus_mergerproxy_in4w_39436923_1;
  wire [1:0] sig_in_bus_mergerproxy_sel_LOAD_39436925_0;
  wire [1:0] sig_in_bus_mergerproxy_sel_LOAD_39436925_1;
  wire [1:0] sig_in_bus_mergerproxy_sel_STORE_39436929_0;
  wire [1:0] sig_in_bus_mergerproxy_sel_STORE_39436929_1;
  wire [63:0] sig_in_vector_bus_mergerMout_Wdata_ram0_0;
  wire [63:0] sig_in_vector_bus_mergerMout_Wdata_ram0_1;
  wire [63:0] sig_in_vector_bus_mergerMout_addr_ram1_0;
  wire [63:0] sig_in_vector_bus_mergerMout_addr_ram1_1;
  wire [11:0] sig_in_vector_bus_mergerMout_data_ram_size2_0;
  wire [11:0] sig_in_vector_bus_mergerMout_data_ram_size2_1;
  wire [1:0] sig_in_vector_bus_mergerMout_oe_ram3_0;
  wire [1:0] sig_in_vector_bus_mergerMout_oe_ram3_1;
  wire [1:0] sig_in_vector_bus_mergerMout_we_ram4_0;
  wire [1:0] sig_in_vector_bus_mergerMout_we_ram4_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in1_3943695_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in1_3943695_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2r_39436911_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2r_39436911_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2w_39436913_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2w_39436913_1;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3r_39436917_0;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3r_39436917_1;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3w_39436919_0;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3w_39436919_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4r_39436921_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4r_39436921_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4w_39436923_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4w_39436923_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_STORE_39436929_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_STORE_39436929_1;
  wire [63:0] sig_out_bus_mergerMout_Wdata_ram0_;
  wire [63:0] sig_out_bus_mergerMout_addr_ram1_;
  wire [11:0] sig_out_bus_mergerMout_data_ram_size2_;
  wire [1:0] sig_out_bus_mergerMout_oe_ram3_;
  wire [1:0] sig_out_bus_mergerMout_we_ram4_;
  wire [63:0] sig_out_bus_mergerproxy_in1_3943695_;
  wire [63:0] sig_out_bus_mergerproxy_in2r_39436911_;
  wire [63:0] sig_out_bus_mergerproxy_in2w_39436913_;
  wire [11:0] sig_out_bus_mergerproxy_in3r_39436917_;
  wire [11:0] sig_out_bus_mergerproxy_in3w_39436919_;
  wire [1:0] sig_out_bus_mergerproxy_in4r_39436921_;
  wire [1:0] sig_out_bus_mergerproxy_in4w_39436923_;
  wire [1:0] sig_out_bus_mergerproxy_sel_LOAD_39436925_;
  wire [1:0] sig_out_bus_mergerproxy_sel_STORE_39436929_;
  
  BMEMORY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_Min_oe_ram(1),
    .PORTSIZE_Min_oe_ram(2),
    .BITSIZE_Min_we_ram(1),
    .PORTSIZE_Min_we_ram(2),
    .BITSIZE_Mout_oe_ram(1),
    .PORTSIZE_Mout_oe_ram(2),
    .BITSIZE_Mout_we_ram(1),
    .PORTSIZE_Mout_we_ram(2),
    .BITSIZE_M_DataRdy(1),
    .PORTSIZE_M_DataRdy(2),
    .BITSIZE_Min_addr_ram(32),
    .PORTSIZE_Min_addr_ram(2),
    .BITSIZE_Mout_addr_ram(32),
    .PORTSIZE_Mout_addr_ram(2),
    .BITSIZE_M_Rdata_ram(32),
    .PORTSIZE_M_Rdata_ram(2),
    .BITSIZE_Min_Wdata_ram(32),
    .PORTSIZE_Min_Wdata_ram(2),
    .BITSIZE_Mout_Wdata_ram(32),
    .PORTSIZE_Mout_Wdata_ram(2),
    .BITSIZE_Min_data_ram_size(6),
    .PORTSIZE_Min_data_ram_size(2),
    .BITSIZE_Mout_data_ram_size(6),
    .PORTSIZE_Mout_data_ram_size(2)) BMEMORY_CTRLN_57_i0 (.out1({null_out_signal_BMEMORY_CTRLN_57_i0_out1_1,
      out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0}),
    .Mout_oe_ram(sig_in_vector_bus_mergerMout_oe_ram3_0),
    .Mout_we_ram(sig_in_vector_bus_mergerMout_we_ram4_0),
    .Mout_addr_ram(sig_in_vector_bus_mergerMout_addr_ram1_0),
    .Mout_Wdata_ram(sig_in_vector_bus_mergerMout_Wdata_ram0_0),
    .Mout_data_ram_size(sig_in_vector_bus_mergerMout_data_ram_size2_0),
    .clock(clock),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0}),
    .in3({6'b000000,
      out_conv_out_const_2_7_6}),
    .in4({1'b0,
      out_const_3}),
    .sel_LOAD({1'b0,
      fuselector_BMEMORY_CTRLN_57_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_BMEMORY_CTRLN_57_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  DPROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) DPROXY_CTRLN_0_i0 (.out1({null_out_signal_DPROXY_CTRLN_0_i0_out1_1,
      out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0}),
    .proxy_in1(sig_in_vector_bus_mergerproxy_in1_3943695_0),
    .proxy_in2r(sig_in_vector_bus_mergerproxy_in2r_39436911_0),
    .proxy_in2w(sig_in_vector_bus_mergerproxy_in2w_39436913_0),
    .proxy_in3r(sig_in_vector_bus_mergerproxy_in3r_39436917_0),
    .proxy_in3w(sig_in_vector_bus_mergerproxy_in3w_39436919_0),
    .proxy_in4r(sig_in_vector_bus_mergerproxy_in4r_39436921_0),
    .proxy_in4w(sig_in_vector_bus_mergerproxy_in4w_39436923_0),
    .proxy_sel_LOAD(sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_0),
    .proxy_sel_STORE(sig_in_vector_bus_mergerproxy_sel_STORE_39436929_0),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_4_DPROXY_CTRLN_0_i0_0_0_0}),
    .in2r({32'b00000000000000000000000000000000,
      out_MUX_5_DPROXY_CTRLN_0_i0_1_0_0}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_6_reg_6}),
    .in3r({6'b000000,
      out_conv_out_const_2_7_6}),
    .in3w({6'b000000,
      out_conv_out_const_2_7_6}),
    .in4r({1'b0,
      out_const_3}),
    .in4w({1'b0,
      out_const_3}),
    .sel_LOAD({1'b0,
      fuselector_DPROXY_CTRLN_0_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_DPROXY_CTRLN_0_i0_STORE}),
    .proxy_out1(proxy_out1_394369));
  DPROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) DPROXY_CTRLN_3_i0 (.out1({null_out_signal_DPROXY_CTRLN_3_i0_out1_1,
      out_DPROXY_CTRLN_3_i0_DPROXY_CTRLN_3_i0}),
    .proxy_in1(proxy_in1_395271),
    .proxy_in2r(proxy_in2r_395271),
    .proxy_in2w(proxy_in2w_395271),
    .proxy_in3r(proxy_in3r_395271),
    .proxy_in3w(proxy_in3w_395271),
    .proxy_in4r(proxy_in4r_395271),
    .proxy_in4w(proxy_in4w_395271),
    .proxy_sel_LOAD(proxy_sel_LOAD_395271),
    .proxy_sel_STORE(proxy_sel_STORE_395271),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_4_reg_4}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_4_reg_4}),
    .in3r({6'b000000,
      out_conv_out_const_2_7_6}),
    .in3w({6'b000000,
      out_conv_out_const_2_7_6}),
    .in4r({1'b0,
      out_const_3}),
    .in4w({1'b0,
      out_const_3}),
    .sel_LOAD({1'b0,
      fuselector_DPROXY_CTRLN_3_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_DPROXY_CTRLN_3_i0_STORE}),
    .proxy_out1(proxy_out1_395271));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_57_i0_0_0_0 (.out1(out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0),
    .sel(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in2(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_57_i0_0_0_1 (.out1(out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1),
    .sel(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1),
    .in1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8),
    .in2(out_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_0_0 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0),
    .in1(out_reg_9_reg_9),
    .in2(out_reg_29_reg_29));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_0_1 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1),
    .in1(out_reg_25_reg_25),
    .in2(out_reg_24_reg_24));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_0_2 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2),
    .in1(out_reg_23_reg_23),
    .in2(out_reg_21_reg_21));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_0_3 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_15_reg_15));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_1_0 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0),
    .in1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0),
    .in2(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_1_1 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1),
    .in1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2),
    .in2(out_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 (.out1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0),
    .in1(out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0),
    .in2(out_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_49_gimple_return_FU_45_i0_0_0_0 (.out1(out_MUX_49_gimple_return_FU_45_i0_0_0_0),
    .sel(selector_MUX_49_gimple_return_FU_45_i0_0_0_0),
    .in1(out_reg_30_reg_30),
    .in2(out_conv_out_const_0_1_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_4_DPROXY_CTRLN_0_i0_0_0_0 (.out1(out_MUX_4_DPROXY_CTRLN_0_i0_0_0_0),
    .sel(selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_DPROXY_CTRLN_0_i0_1_0_0 (.out1(out_MUX_5_DPROXY_CTRLN_0_i0_1_0_0),
    .sel(selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0),
    .in1(out_reg_6_reg_6),
    .in2(out_addr_expr_FU_49_i0_fu___internal_malloc_393256_429828));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_61_reg_12_0_0_0 (.out1(out_MUX_61_reg_12_0_0_0),
    .sel(selector_MUX_61_reg_12_0_0_0),
    .in1(out_reg_8_reg_8),
    .in2(out_addr_expr_FU_51_i0_fu___internal_malloc_393256_429740));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_63_reg_14_0_0_0 (.out1(out_MUX_63_reg_14_0_0_0),
    .sel(selector_MUX_63_reg_14_0_0_0),
    .in1(out_reg_2_reg_2),
    .in2(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_64_reg_15_0_0_0 (.out1(out_MUX_64_reg_15_0_0_0),
    .sel(selector_MUX_64_reg_15_0_0_0),
    .in1(out_reg_8_reg_8),
    .in2(out_reg_12_reg_12));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_64_reg_15_0_0_1 (.out1(out_MUX_64_reg_15_0_0_1),
    .sel(selector_MUX_64_reg_15_0_0_1),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_MUX_64_reg_15_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_65_reg_16_0_0_0 (.out1(out_MUX_65_reg_16_0_0_0),
    .sel(selector_MUX_65_reg_16_0_0_0),
    .in1(out_reg_17_reg_17),
    .in2(out_DPROXY_CTRLN_3_i0_DPROXY_CTRLN_3_i0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_69_reg_2_0_0_0 (.out1(out_MUX_69_reg_2_0_0_0),
    .sel(selector_MUX_69_reg_2_0_0_0),
    .in1(out_reg_12_reg_12),
    .in2(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_73_reg_23_0_0_0 (.out1(out_MUX_73_reg_23_0_0_0),
    .sel(selector_MUX_73_reg_23_0_0_0),
    .in1(out_reg_8_reg_8),
    .in2(out_reg_28_reg_28));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_74_reg_24_0_0_0 (.out1(out_MUX_74_reg_24_0_0_0),
    .sel(selector_MUX_74_reg_24_0_0_0),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_15_reg_15));
  PROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(6),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) PROXY_CTRLN_1_i0 (.out1({null_out_signal_PROXY_CTRLN_1_i0_out1_1,
      null_out_signal_PROXY_CTRLN_1_i0_out1_0}),
    .proxy_in1(proxy_in1_394372),
    .proxy_in2(proxy_in2_394372),
    .proxy_in3(proxy_in3_394372),
    .proxy_sel_LOAD(proxy_sel_LOAD_394372),
    .proxy_sel_STORE(proxy_sel_STORE_394372),
    .in1({out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3,
      out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2}),
    .in2({out_reg_13_reg_13,
      out_reg_12_reg_12}),
    .in3({out_conv_out_const_2_7_6,
      out_conv_out_const_2_7_6}),
    .in4({out_const_3,
      out_const_3}),
    .sel_LOAD({fuselector_PROXY_CTRLN_1_i1_LOAD,
      fuselector_PROXY_CTRLN_1_i0_LOAD}),
    .sel_STORE({fuselector_PROXY_CTRLN_1_i1_STORE,
      fuselector_PROXY_CTRLN_1_i0_STORE}),
    .proxy_out1(proxy_out1_394372));
  PROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(6),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) PROXY_CTRLN_2_i0 (.out1({null_out_signal_PROXY_CTRLN_2_i0_out1_1,
      null_out_signal_PROXY_CTRLN_2_i0_out1_0}),
    .proxy_in1(proxy_in1_394377),
    .proxy_in2(proxy_in2_394377),
    .proxy_in3(proxy_in3_394377),
    .proxy_sel_LOAD(proxy_sel_LOAD_394377),
    .proxy_sel_STORE(proxy_sel_STORE_394377),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4}),
    .in2({32'b00000000000000000000000000000000,
      out_reg_19_reg_19}),
    .in3({6'b000000,
      out_conv_out_const_2_7_6}),
    .in4({1'b0,
      out_const_3}),
    .sel_LOAD({1'b0,
      fuselector_PROXY_CTRLN_2_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_PROXY_CTRLN_2_i0_STORE}),
    .proxy_out1(proxy_out1_394377));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_reg_26_reg_26));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_12_reg_12));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_12_reg_12));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_conv_out_reg_3_reg_3_8_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_17_reg_17));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6),
    .in1(out_reg_24_reg_24));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7),
    .in1(out_reg_8_reg_8));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8),
    .in1(out_conv_out_reg_1_reg_1_8_32));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerMout_Wdata_ram0_ (.out1(sig_out_bus_mergerMout_Wdata_ram0_),
    .in1({sig_in_bus_mergerMout_Wdata_ram0_1,
      sig_in_bus_mergerMout_Wdata_ram0_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerMout_addr_ram1_ (.out1(sig_out_bus_mergerMout_addr_ram1_),
    .in1({sig_in_bus_mergerMout_addr_ram1_1,
      sig_in_bus_mergerMout_addr_ram1_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) bus_mergerMout_data_ram_size2_ (.out1(sig_out_bus_mergerMout_data_ram_size2_),
    .in1({sig_in_bus_mergerMout_data_ram_size2_1,
      sig_in_bus_mergerMout_data_ram_size2_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerMout_oe_ram3_ (.out1(sig_out_bus_mergerMout_oe_ram3_),
    .in1({sig_in_bus_mergerMout_oe_ram3_1,
      sig_in_bus_mergerMout_oe_ram3_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerMout_we_ram4_ (.out1(sig_out_bus_mergerMout_we_ram4_),
    .in1({sig_in_bus_mergerMout_we_ram4_1,
      sig_in_bus_mergerMout_we_ram4_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in1_3943695_ (.out1(sig_out_bus_mergerproxy_in1_3943695_),
    .in1({sig_in_bus_mergerproxy_in1_3943695_1,
      sig_in_bus_mergerproxy_in1_3943695_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in2r_39436911_ (.out1(sig_out_bus_mergerproxy_in2r_39436911_),
    .in1({sig_in_bus_mergerproxy_in2r_39436911_1,
      sig_in_bus_mergerproxy_in2r_39436911_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in2w_39436913_ (.out1(sig_out_bus_mergerproxy_in2w_39436913_),
    .in1({sig_in_bus_mergerproxy_in2w_39436913_1,
      sig_in_bus_mergerproxy_in2w_39436913_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) bus_mergerproxy_in3r_39436917_ (.out1(sig_out_bus_mergerproxy_in3r_39436917_),
    .in1({sig_in_bus_mergerproxy_in3r_39436917_1,
      sig_in_bus_mergerproxy_in3r_39436917_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) bus_mergerproxy_in3w_39436919_ (.out1(sig_out_bus_mergerproxy_in3w_39436919_),
    .in1({sig_in_bus_mergerproxy_in3w_39436919_1,
      sig_in_bus_mergerproxy_in3w_39436919_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_in4r_39436921_ (.out1(sig_out_bus_mergerproxy_in4r_39436921_),
    .in1({sig_in_bus_mergerproxy_in4r_39436921_1,
      sig_in_bus_mergerproxy_in4r_39436921_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_in4w_39436923_ (.out1(sig_out_bus_mergerproxy_in4w_39436923_),
    .in1({sig_in_bus_mergerproxy_in4w_39436923_1,
      sig_in_bus_mergerproxy_in4w_39436923_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_sel_LOAD_39436925_ (.out1(sig_out_bus_mergerproxy_sel_LOAD_39436925_),
    .in1({sig_in_bus_mergerproxy_sel_LOAD_39436925_1,
      sig_in_bus_mergerproxy_sel_LOAD_39436925_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_sel_STORE_39436929_ (.out1(sig_out_bus_mergerproxy_sel_STORE_39436929_),
    .in1({sig_in_bus_mergerproxy_sel_STORE_39436929_1,
      sig_in_bus_mergerproxy_sel_STORE_39436929_0}));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b00000000000000000000000000000000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(19),
    .value(19'b1100000000000000001)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(20),
    .value(MEM_var_394369_428532)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(32),
    .value(MEM_var_394372_428532)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(20),
    .value(MEM_var_395271_428532)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(32),
    .value(MEM_var_394377_428532)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) conv_in_port_nbytes_32_11 (.out1(out_conv_in_port_nbytes_32_11),
    .in1(in_port_nbytes));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(20),
    .BITSIZE_out1(32)) conv_out_const_13_20_32 (.out1(out_conv_out_const_13_20_32),
    .in1(out_const_13));
  UUdata_converter_FU #(.BITSIZE_in1(20),
    .BITSIZE_out1(32)) conv_out_const_15_20_32 (.out1(out_conv_out_const_15_20_32),
    .in1(out_const_15));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_2_7_6 (.out1(out_conv_out_const_2_7_6),
    .in1(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_reg_1_reg_1_8_32 (.out1(out_conv_out_reg_1_reg_1_8_32),
    .in1(out_reg_1_reg_1));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_reg_3_reg_3_8_32 (.out1(out_conv_out_reg_3_reg_3_8_32),
    .in1(out_reg_3_reg_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(2),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu___internal_malloc_393256_393264 (.out1(out_ui_rshift_expr_FU_16_0_16_75_i0_fu___internal_malloc_393256_393264),
    .in1(out_ui_lshift_expr_FU_16_0_16_65_i0_fu___internal_malloc_393256_430242),
    .in2(out_const_10));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_in2(1),
    .BITSIZE_in3(2),
    .BITSIZE_out1(8),
    .OFFSET_PARAMETER(2)) fu___internal_malloc_393256_393265 (.out1(out_ui_bit_ior_concat_expr_FU_59_i0_fu___internal_malloc_393256_393265),
    .in1(out_ui_lshift_expr_FU_8_0_8_67_i0_fu___internal_malloc_393256_430252),
    .in2(out_const_3),
    .in3(out_const_4));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393267 (.out1(out_UUdata_converter_FU_50_i0_fu___internal_malloc_393256_393267),
    .in1(out_ui_eq_expr_FU_32_0_32_61_i1_fu___internal_malloc_393256_429824));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393268 (.out1(out_read_cond_FU_54_i0_fu___internal_malloc_393256_393268),
    .in1(out_UUdata_converter_FU_50_i0_fu___internal_malloc_393256_393267));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393273 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i0_fu___internal_malloc_393256_393273),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393275 (.out1(out_UUdata_converter_FU_41_i0_fu___internal_malloc_393256_393275),
    .in1(out_ui_gt_expr_FU_32_32_32_63_i1_fu___internal_malloc_393256_429780));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393276 (.out1(out_read_cond_FU_42_i0_fu___internal_malloc_393256_393276),
    .in1(out_reg_11_reg_11));
  ui_max_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_in2(5),
    .BITSIZE_out1(8)) fu___internal_malloc_393256_393281 (.out1(out_ui_max_expr_FU_8_0_8_69_i0_fu___internal_malloc_393256_393281),
    .in1(out_ui_bit_ior_concat_expr_FU_59_i0_fu___internal_malloc_393256_393265),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_in2(2),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu___internal_malloc_393256_393282 (.out1(out_ui_lshift_expr_FU_16_0_16_64_i0_fu___internal_malloc_393256_393282),
    .in1(out_ui_max_expr_FU_8_0_8_69_i0_fu___internal_malloc_393256_393281),
    .in2(out_const_10));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393287 (.out1(out_UUdata_converter_FU_15_i0_fu___internal_malloc_393256_393287),
    .in1(out_ui_eq_expr_FU_32_32_32_62_i0_fu___internal_malloc_393256_429718));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393288 (.out1(out_read_cond_FU_16_i0_fu___internal_malloc_393256_393288),
    .in1(out_UUdata_converter_FU_15_i0_fu___internal_malloc_393256_393287));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393291 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i1_fu___internal_malloc_393256_393291),
    .in1(out_reg_23_reg_23),
    .in2(out_const_5));
  ui_minus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(32)) fu___internal_malloc_393256_393292 (.out1(out_ui_minus_expr_FU_32_32_32_70_i0_fu___internal_malloc_393256_393292),
    .in1(out_reg_10_reg_10),
    .in2(out_reg_1_reg_1));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393294 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_74_i0_fu___internal_malloc_393256_393294),
    .in1(out_reg_23_reg_23),
    .in2(out_reg_27_reg_27));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393295 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i2_fu___internal_malloc_393256_393295),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_74_i0_fu___internal_malloc_393256_393294),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393300 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_73_i0_fu___internal_malloc_393256_393300),
    .in1(out_reg_23_reg_23),
    .in2(out_const_6));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393305 (.out1(out_UUdata_converter_FU_33_i0_fu___internal_malloc_393256_393305),
    .in1(out_ui_eq_expr_FU_32_32_32_62_i1_fu___internal_malloc_393256_429724));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393306 (.out1(out_read_cond_FU_34_i0_fu___internal_malloc_393256_393306),
    .in1(out_UUdata_converter_FU_33_i0_fu___internal_malloc_393256_393305));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(3)) fu___internal_malloc_393256_393307 (.out1(out_ui_bit_ior_concat_expr_FU_60_i0_fu___internal_malloc_393256_393307),
    .in1(out_ui_lshift_expr_FU_32_0_32_66_i1_fu___internal_malloc_393256_430267),
    .in2(out_ui_bit_and_expr_FU_8_0_8_58_i0_fu___internal_malloc_393256_430271),
    .in3(out_const_10));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393308 (.out1(out_UUdata_converter_FU_55_i0_fu___internal_malloc_393256_393308),
    .in1(out_ui_lt_expr_FU_32_0_32_68_i0_fu___internal_malloc_393256_429831));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393309 (.out1(out_read_cond_FU_56_i0_fu___internal_malloc_393256_393309),
    .in1(out_UUdata_converter_FU_55_i0_fu___internal_malloc_393256_393308));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393310 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_74_i1_fu___internal_malloc_393256_393310),
    .in1(out_reg_5_reg_5),
    .in2(out_reg_16_reg_16));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393311 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i3_fu___internal_malloc_393256_393311),
    .in1(out_reg_18_reg_18),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393313 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_73_i1_fu___internal_malloc_393256_393313),
    .in1(out_reg_18_reg_18),
    .in2(out_const_6));
  __internal_free #(.MEM_var_394369_428532(MEM_var_394369_428532)) fu___internal_malloc_393256_393314 (.done_port(s_done_fu___internal_malloc_393256_393314),
    .proxy_in1_394369(sig_in_vector_bus_mergerproxy_in1_3943695_1),
    .proxy_in2r_394369(sig_in_vector_bus_mergerproxy_in2r_39436911_1),
    .proxy_in2w_394369(sig_in_vector_bus_mergerproxy_in2w_39436913_1),
    .proxy_in3r_394369(sig_in_vector_bus_mergerproxy_in3r_39436917_1),
    .proxy_in3w_394369(sig_in_vector_bus_mergerproxy_in3w_39436919_1),
    .proxy_in4r_394369(sig_in_vector_bus_mergerproxy_in4r_39436921_1),
    .proxy_in4w_394369(sig_in_vector_bus_mergerproxy_in4w_39436923_1),
    .proxy_sel_LOAD_394369(sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_1),
    .proxy_sel_STORE_394369(sig_in_vector_bus_mergerproxy_sel_STORE_39436929_1),
    .Mout_oe_ram(sig_in_vector_bus_mergerMout_oe_ram3_1),
    .Mout_we_ram(sig_in_vector_bus_mergerMout_we_ram4_1),
    .Mout_addr_ram(sig_in_vector_bus_mergerMout_addr_ram1_1),
    .Mout_Wdata_ram(sig_in_vector_bus_mergerMout_Wdata_ram0_1),
    .Mout_data_ram_size(sig_in_vector_bus_mergerMout_data_ram_size2_1),
    .clock(clock),
    .reset(reset),
    .start_port(selector_IN_UNBOUNDED___internal_malloc_393256_393314),
    .ap(out_reg_20_reg_20),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .proxy_out1_394369(proxy_out1_394369),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393317 (.out1(out_UUdata_converter_FU_43_i0_fu___internal_malloc_393256_393317),
    .in1(out_ui_eq_expr_FU_32_0_32_61_i0_fu___internal_malloc_393256_429794));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393318 (.out1(out_read_cond_FU_44_i0_fu___internal_malloc_393256_393318),
    .in1(out_UUdata_converter_FU_43_i0_fu___internal_malloc_393256_393317));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_393324 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i4_fu___internal_malloc_393256_393324),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_393326 (.out1(out_UUdata_converter_FU_24_i0_fu___internal_malloc_393256_393326),
    .in1(out_ui_gt_expr_FU_32_32_32_63_i0_fu___internal_malloc_393256_429721));
  read_cond_FU #(.BITSIZE_in1(1)) fu___internal_malloc_393256_393327 (.out1(out_read_cond_FU_25_i0_fu___internal_malloc_393256_393327),
    .in1(out_reg_22_reg_22));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429718 (.out1(out_ui_eq_expr_FU_32_32_32_62_i0_fu___internal_malloc_393256_429718),
    .in1(out_reg_10_reg_10),
    .in2(out_reg_1_reg_1));
  ui_gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429721 (.out1(out_ui_gt_expr_FU_32_32_32_63_i0_fu___internal_malloc_393256_429721),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .in2(out_reg_0_reg_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429724 (.out1(out_ui_eq_expr_FU_32_32_32_62_i1_fu___internal_malloc_393256_429724),
    .in1(out_reg_15_reg_15),
    .in2(out_reg_14_reg_14));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu___internal_malloc_393256_429732 (.out1(out_addr_expr_FU_52_i0_fu___internal_malloc_393256_429732),
    .in1(out_conv_out_const_15_20_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu___internal_malloc_393256_429740 (.out1(out_addr_expr_FU_51_i0_fu___internal_malloc_393256_429740),
    .in1(out_const_14));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu___internal_malloc_393256_429754 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_72_i5_fu___internal_malloc_393256_429754),
    .in1(out_addr_expr_FU_51_i0_fu___internal_malloc_393256_429740),
    .in2(out_const_5));
  ui_gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429780 (.out1(out_ui_gt_expr_FU_32_32_32_63_i1_fu___internal_malloc_393256_429780),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .in2(out_reg_0_reg_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429794 (.out1(out_ui_eq_expr_FU_32_0_32_61_i0_fu___internal_malloc_393256_429794),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu___internal_malloc_393256_429799 (.out1(out_addr_expr_FU_53_i0_fu___internal_malloc_393256_429799),
    .in1(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu___internal_malloc_393256_429817 (.out1(out_ui_lshift_expr_FU_32_0_32_66_i0_fu___internal_malloc_393256_429817),
    .in1(out_ui_minus_expr_FU_32_32_32_70_i0_fu___internal_malloc_393256_393292),
    .in2(out_const_10));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429824 (.out1(out_ui_eq_expr_FU_32_0_32_61_i1_fu___internal_malloc_393256_429824),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu___internal_malloc_393256_429828 (.out1(out_addr_expr_FU_49_i0_fu___internal_malloc_393256_429828),
    .in1(out_conv_out_const_13_20_32));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(19),
    .BITSIZE_out1(1)) fu___internal_malloc_393256_429831 (.out1(out_ui_lt_expr_FU_32_0_32_68_i0_fu___internal_malloc_393256_429831),
    .in1(out_reg_17_reg_17),
    .in2(out_const_11));
  ui_rshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(3),
    .BITSIZE_out1(6),
    .PRECISION(32)) fu___internal_malloc_393256_430235 (.out1(out_ui_rshift_expr_FU_16_0_16_76_i0_fu___internal_malloc_393256_430235),
    .in1(out_conv_in_port_nbytes_32_11),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_in2(3),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu___internal_malloc_393256_430242 (.out1(out_ui_lshift_expr_FU_16_0_16_65_i0_fu___internal_malloc_393256_430242),
    .in1(out_ui_rshift_expr_FU_16_0_16_76_i0_fu___internal_malloc_393256_430235),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_in2(2),
    .BITSIZE_out1(6),
    .PRECISION(32)) fu___internal_malloc_393256_430247 (.out1(out_ui_rshift_expr_FU_8_0_8_79_i0_fu___internal_malloc_393256_430247),
    .in1(out_ui_rshift_expr_FU_16_0_16_75_i0_fu___internal_malloc_393256_393264),
    .in2(out_const_4));
  ui_lshift_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_in2(2),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu___internal_malloc_393256_430252 (.out1(out_ui_lshift_expr_FU_8_0_8_67_i0_fu___internal_malloc_393256_430252),
    .in1(out_ui_rshift_expr_FU_8_0_8_79_i0_fu___internal_malloc_393256_430247),
    .in2(out_const_4));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu___internal_malloc_393256_430258 (.out1(out_ui_rshift_expr_FU_32_0_32_78_i0_fu___internal_malloc_393256_430258),
    .in1(out_reg_16_reg_16),
    .in2(out_const_10));
  ui_rshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(2),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu___internal_malloc_393256_430262 (.out1(out_ui_rshift_expr_FU_16_0_16_77_i0_fu___internal_malloc_393256_430262),
    .in1(out_ui_lshift_expr_FU_16_0_16_64_i0_fu___internal_malloc_393256_393282),
    .in2(out_const_10));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(8),
    .BITSIZE_out1(29)) fu___internal_malloc_393256_430264 (.out1(out_ui_plus_expr_FU_32_32_32_71_i0_fu___internal_malloc_393256_430264),
    .in1(out_ui_rshift_expr_FU_32_0_32_78_i0_fu___internal_malloc_393256_430258),
    .in2(out_reg_7_reg_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu___internal_malloc_393256_430267 (.out1(out_ui_lshift_expr_FU_32_0_32_66_i1_fu___internal_malloc_393256_430267),
    .in1(out_ui_plus_expr_FU_32_32_32_71_i0_fu___internal_malloc_393256_430264),
    .in2(out_const_10));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu___internal_malloc_393256_430271 (.out1(out_ui_bit_and_expr_FU_8_0_8_58_i0_fu___internal_malloc_393256_430271),
    .in1(out_reg_16_reg_16),
    .in2(out_const_12));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_Wdata_ram0_0 (.out1(sig_in_bus_mergerMout_Wdata_ram0_0),
    .in1(sig_in_vector_bus_mergerMout_Wdata_ram0_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_Wdata_ram0_1 (.out1(sig_in_bus_mergerMout_Wdata_ram0_1),
    .in1(sig_in_vector_bus_mergerMout_Wdata_ram0_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_addr_ram1_0 (.out1(sig_in_bus_mergerMout_addr_ram1_0),
    .in1(sig_in_vector_bus_mergerMout_addr_ram1_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_addr_ram1_1 (.out1(sig_in_bus_mergerMout_addr_ram1_1),
    .in1(sig_in_vector_bus_mergerMout_addr_ram1_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerMout_data_ram_size2_0 (.out1(sig_in_bus_mergerMout_data_ram_size2_0),
    .in1(sig_in_vector_bus_mergerMout_data_ram_size2_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerMout_data_ram_size2_1 (.out1(sig_in_bus_mergerMout_data_ram_size2_1),
    .in1(sig_in_vector_bus_mergerMout_data_ram_size2_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_oe_ram3_0 (.out1(sig_in_bus_mergerMout_oe_ram3_0),
    .in1(sig_in_vector_bus_mergerMout_oe_ram3_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_oe_ram3_1 (.out1(sig_in_bus_mergerMout_oe_ram3_1),
    .in1(sig_in_vector_bus_mergerMout_oe_ram3_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_we_ram4_0 (.out1(sig_in_bus_mergerMout_we_ram4_0),
    .in1(sig_in_vector_bus_mergerMout_we_ram4_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_we_ram4_1 (.out1(sig_in_bus_mergerMout_we_ram4_1),
    .in1(sig_in_vector_bus_mergerMout_we_ram4_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in1_3943695_0 (.out1(sig_in_bus_mergerproxy_in1_3943695_0),
    .in1(sig_in_vector_bus_mergerproxy_in1_3943695_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in1_3943695_1 (.out1(sig_in_bus_mergerproxy_in1_3943695_1),
    .in1(sig_in_vector_bus_mergerproxy_in1_3943695_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2r_39436911_0 (.out1(sig_in_bus_mergerproxy_in2r_39436911_0),
    .in1(sig_in_vector_bus_mergerproxy_in2r_39436911_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2r_39436911_1 (.out1(sig_in_bus_mergerproxy_in2r_39436911_1),
    .in1(sig_in_vector_bus_mergerproxy_in2r_39436911_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2w_39436913_0 (.out1(sig_in_bus_mergerproxy_in2w_39436913_0),
    .in1(sig_in_vector_bus_mergerproxy_in2w_39436913_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2w_39436913_1 (.out1(sig_in_bus_mergerproxy_in2w_39436913_1),
    .in1(sig_in_vector_bus_mergerproxy_in2w_39436913_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3r_39436917_0 (.out1(sig_in_bus_mergerproxy_in3r_39436917_0),
    .in1(sig_in_vector_bus_mergerproxy_in3r_39436917_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3r_39436917_1 (.out1(sig_in_bus_mergerproxy_in3r_39436917_1),
    .in1(sig_in_vector_bus_mergerproxy_in3r_39436917_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3w_39436919_0 (.out1(sig_in_bus_mergerproxy_in3w_39436919_0),
    .in1(sig_in_vector_bus_mergerproxy_in3w_39436919_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3w_39436919_1 (.out1(sig_in_bus_mergerproxy_in3w_39436919_1),
    .in1(sig_in_vector_bus_mergerproxy_in3w_39436919_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4r_39436921_0 (.out1(sig_in_bus_mergerproxy_in4r_39436921_0),
    .in1(sig_in_vector_bus_mergerproxy_in4r_39436921_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4r_39436921_1 (.out1(sig_in_bus_mergerproxy_in4r_39436921_1),
    .in1(sig_in_vector_bus_mergerproxy_in4r_39436921_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4w_39436923_0 (.out1(sig_in_bus_mergerproxy_in4w_39436923_0),
    .in1(sig_in_vector_bus_mergerproxy_in4w_39436923_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4w_39436923_1 (.out1(sig_in_bus_mergerproxy_in4w_39436923_1),
    .in1(sig_in_vector_bus_mergerproxy_in4w_39436923_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_LOAD_39436925_0 (.out1(sig_in_bus_mergerproxy_sel_LOAD_39436925_0),
    .in1(sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_LOAD_39436925_1 (.out1(sig_in_bus_mergerproxy_sel_LOAD_39436925_1),
    .in1(sig_in_vector_bus_mergerproxy_sel_LOAD_39436925_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_STORE_39436929_0 (.out1(sig_in_bus_mergerproxy_sel_STORE_39436929_0),
    .in1(sig_in_vector_bus_mergerproxy_sel_STORE_39436929_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_STORE_39436929_1 (.out1(sig_in_bus_mergerproxy_sel_STORE_39436929_1),
    .in1(sig_in_vector_bus_mergerproxy_sel_STORE_39436929_1));
  register_SE #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_75_i0_fu___internal_malloc_393256_393264),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_59_i0_fu___internal_malloc_393256_393265),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_41_i0_fu___internal_malloc_393256_393275),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_61_reg_12_0_0_0),
    .wenable(wrenable_reg_12));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i5_fu___internal_malloc_393256_429754),
    .wenable(wrenable_reg_13));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_63_reg_14_0_0_0),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_64_reg_15_0_0_1),
    .wenable(wrenable_reg_15));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_65_reg_16_0_0_0),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_60_i0_fu___internal_malloc_393256_393307),
    .wenable(wrenable_reg_17));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_74_i1_fu___internal_malloc_393256_393310),
    .wenable(wrenable_reg_18));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i3_fu___internal_malloc_393256_393311),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_69_reg_2_0_0_0),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_73_i1_fu___internal_malloc_393256_393313),
    .wenable(wrenable_reg_20));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i4_fu___internal_malloc_393256_393324),
    .wenable(wrenable_reg_21));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_24_i0_fu___internal_malloc_393256_393326),
    .wenable(wrenable_reg_22));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_73_reg_23_0_0_0),
    .wenable(wrenable_reg_23));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_74_reg_24_0_0_0),
    .wenable(wrenable_reg_24));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i1_fu___internal_malloc_393256_393291),
    .wenable(wrenable_reg_25));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_minus_expr_FU_32_32_32_70_i0_fu___internal_malloc_393256_393292),
    .wenable(wrenable_reg_26));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_66_i0_fu___internal_malloc_393256_429817),
    .wenable(wrenable_reg_27));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_74_i0_fu___internal_malloc_393256_393294),
    .wenable(wrenable_reg_28));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i2_fu___internal_malloc_393256_393295),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_max_expr_FU_8_0_8_69_i0_fu___internal_malloc_393256_393281),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_73_i0_fu___internal_malloc_393256_393300),
    .wenable(wrenable_reg_30));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_52_i0_fu___internal_malloc_393256_429732),
    .wenable(wrenable_reg_4));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_53_i0_fu___internal_malloc_393256_429799),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_49_i0_fu___internal_malloc_393256_429828),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_77_i0_fu___internal_malloc_393256_430262),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_BMEMORY_CTRLN_57_i0_BMEMORY_CTRLN_57_i0),
    .wenable(wrenable_reg_8));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_72_i0_fu___internal_malloc_393256_393273),
    .wenable(wrenable_reg_9));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_Wdata_ram0_ (.out1(Mout_Wdata_ram),
    .in1(sig_out_bus_mergerMout_Wdata_ram0_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_addr_ram1_ (.out1(Mout_addr_ram),
    .in1(sig_out_bus_mergerMout_addr_ram1_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_data_ram_size2_ (.out1(Mout_data_ram_size),
    .in1(sig_out_bus_mergerMout_data_ram_size2_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_oe_ram3_ (.out1(Mout_oe_ram),
    .in1(sig_out_bus_mergerMout_oe_ram3_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_we_ram4_ (.out1(Mout_we_ram),
    .in1(sig_out_bus_mergerMout_we_ram4_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in1_3943695_ (.out1(proxy_in1_394369),
    .in1(sig_out_bus_mergerproxy_in1_3943695_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in2r_39436911_ (.out1(proxy_in2r_394369),
    .in1(sig_out_bus_mergerproxy_in2r_39436911_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in2w_39436913_ (.out1(proxy_in2w_394369),
    .in1(sig_out_bus_mergerproxy_in2w_39436913_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in3r_39436917_ (.out1(proxy_in3r_394369),
    .in1(sig_out_bus_mergerproxy_in3r_39436917_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in3w_39436919_ (.out1(proxy_in3w_394369),
    .in1(sig_out_bus_mergerproxy_in3w_39436919_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in4r_39436921_ (.out1(proxy_in4r_394369),
    .in1(sig_out_bus_mergerproxy_in4r_39436921_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in4w_39436923_ (.out1(proxy_in4w_394369),
    .in1(sig_out_bus_mergerproxy_in4w_39436923_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_sel_LOAD_39436925_ (.out1(proxy_sel_LOAD_394369),
    .in1(sig_out_bus_mergerproxy_sel_LOAD_39436925_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_sel_STORE_39436929_ (.out1(proxy_sel_STORE_394369),
    .in1(sig_out_bus_mergerproxy_sel_STORE_39436929_));
  // io-signal post fix
  assign return_port = out_MUX_49_gimple_return_FU_45_i0_0_0_0;
  assign OUT_CONDITION___internal_malloc_393256_393268 = out_read_cond_FU_54_i0_fu___internal_malloc_393256_393268;
  assign OUT_CONDITION___internal_malloc_393256_393276 = out_read_cond_FU_42_i0_fu___internal_malloc_393256_393276;
  assign OUT_CONDITION___internal_malloc_393256_393288 = out_read_cond_FU_16_i0_fu___internal_malloc_393256_393288;
  assign OUT_CONDITION___internal_malloc_393256_393306 = out_read_cond_FU_34_i0_fu___internal_malloc_393256_393306;
  assign OUT_CONDITION___internal_malloc_393256_393309 = out_read_cond_FU_56_i0_fu___internal_malloc_393256_393309;
  assign OUT_CONDITION___internal_malloc_393256_393318 = out_read_cond_FU_44_i0_fu___internal_malloc_393256_393318;
  assign OUT_CONDITION___internal_malloc_393256_393327 = out_read_cond_FU_25_i0_fu___internal_malloc_393256_393327;
  assign OUT_UNBOUNDED___internal_malloc_393256_393314 = s_done_fu___internal_malloc_393256_393314;

endmodule

// FSM based controller description for __internal_malloc
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller___internal_malloc(done_port,
  fuselector_BMEMORY_CTRLN_57_i0_LOAD,
  fuselector_BMEMORY_CTRLN_57_i0_STORE,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  fuselector_DPROXY_CTRLN_3_i0_LOAD,
  fuselector_DPROXY_CTRLN_3_i0_STORE,
  selector_IN_UNBOUNDED___internal_malloc_393256_393314,
  selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1,
  selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0,
  selector_MUX_49_gimple_return_FU_45_i0_0_0_0,
  selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0,
  selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0,
  selector_MUX_61_reg_12_0_0_0,
  selector_MUX_63_reg_14_0_0_0,
  selector_MUX_64_reg_15_0_0_0,
  selector_MUX_64_reg_15_0_0_1,
  selector_MUX_65_reg_16_0_0_0,
  selector_MUX_69_reg_2_0_0_0,
  selector_MUX_73_reg_23_0_0_0,
  selector_MUX_74_reg_24_0_0_0,
  fuselector_PROXY_CTRLN_1_i0_LOAD,
  fuselector_PROXY_CTRLN_1_i0_STORE,
  fuselector_PROXY_CTRLN_1_i1_LOAD,
  fuselector_PROXY_CTRLN_1_i1_STORE,
  fuselector_PROXY_CTRLN_2_i0_LOAD,
  fuselector_PROXY_CTRLN_2_i0_STORE,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION___internal_malloc_393256_393268,
  OUT_CONDITION___internal_malloc_393256_393276,
  OUT_CONDITION___internal_malloc_393256_393288,
  OUT_CONDITION___internal_malloc_393256_393306,
  OUT_CONDITION___internal_malloc_393256_393309,
  OUT_CONDITION___internal_malloc_393256_393318,
  OUT_CONDITION___internal_malloc_393256_393327,
  OUT_UNBOUNDED___internal_malloc_393256_393314,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION___internal_malloc_393256_393268;
  input OUT_CONDITION___internal_malloc_393256_393276;
  input OUT_CONDITION___internal_malloc_393256_393288;
  input OUT_CONDITION___internal_malloc_393256_393306;
  input OUT_CONDITION___internal_malloc_393256_393309;
  input OUT_CONDITION___internal_malloc_393256_393318;
  input OUT_CONDITION___internal_malloc_393256_393327;
  input OUT_UNBOUNDED___internal_malloc_393256_393314;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_BMEMORY_CTRLN_57_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_57_i0_STORE;
  output fuselector_DPROXY_CTRLN_0_i0_LOAD;
  output fuselector_DPROXY_CTRLN_0_i0_STORE;
  output fuselector_DPROXY_CTRLN_3_i0_LOAD;
  output fuselector_DPROXY_CTRLN_3_i0_STORE;
  output selector_IN_UNBOUNDED___internal_malloc_393256_393314;
  output selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0;
  output selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1;
  output selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0;
  output selector_MUX_49_gimple_return_FU_45_i0_0_0_0;
  output selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0;
  output selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0;
  output selector_MUX_61_reg_12_0_0_0;
  output selector_MUX_63_reg_14_0_0_0;
  output selector_MUX_64_reg_15_0_0_0;
  output selector_MUX_64_reg_15_0_0_1;
  output selector_MUX_65_reg_16_0_0_0;
  output selector_MUX_69_reg_2_0_0_0;
  output selector_MUX_73_reg_23_0_0_0;
  output selector_MUX_74_reg_24_0_0_0;
  output fuselector_PROXY_CTRLN_1_i0_LOAD;
  output fuselector_PROXY_CTRLN_1_i0_STORE;
  output fuselector_PROXY_CTRLN_1_i1_LOAD;
  output fuselector_PROXY_CTRLN_1_i1_STORE;
  output fuselector_PROXY_CTRLN_2_i0_LOAD;
  output fuselector_PROXY_CTRLN_2_i0_STORE;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_15;
  output wrenable_reg_16;
  output wrenable_reg_17;
  output wrenable_reg_18;
  output wrenable_reg_19;
  output wrenable_reg_2;
  output wrenable_reg_20;
  output wrenable_reg_21;
  output wrenable_reg_22;
  output wrenable_reg_23;
  output wrenable_reg_24;
  output wrenable_reg_25;
  output wrenable_reg_26;
  output wrenable_reg_27;
  output wrenable_reg_28;
  output wrenable_reg_29;
  output wrenable_reg_3;
  output wrenable_reg_30;
  output wrenable_reg_4;
  output wrenable_reg_5;
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [4:0] S_25 = 5'd25,
    S_26 = 5'd26,
    S_9 = 5'd9,
    S_10 = 5'd10,
    S_11 = 5'd11,
    S_12 = 5'd12,
    S_13 = 5'd13,
    S_8 = 5'd8,
    S_7 = 5'd7,
    S_6 = 5'd6,
    S_27 = 5'd27,
    S_29 = 5'd29,
    S_14 = 5'd14,
    S_15 = 5'd15,
    S_16 = 5'd16,
    S_17 = 5'd17,
    S_28 = 5'd28,
    S_1 = 5'd1,
    S_2 = 5'd2,
    S_3 = 5'd3,
    S_4 = 5'd4,
    S_5 = 5'd5,
    S_0 = 5'd0,
    S_23 = 5'd23,
    S_24 = 5'd24,
    S_20 = 5'd20,
    S_21 = 5'd21,
    S_22 = 5'd22,
    S_18 = 5'd18,
    S_19 = 5'd19;
  reg [4:0] _present_state=S_25, _next_state;
  reg done_port;
  reg fuselector_BMEMORY_CTRLN_57_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_57_i0_STORE;
  reg fuselector_DPROXY_CTRLN_0_i0_LOAD;
  reg fuselector_DPROXY_CTRLN_0_i0_STORE;
  reg fuselector_DPROXY_CTRLN_3_i0_LOAD;
  reg fuselector_DPROXY_CTRLN_3_i0_STORE;
  reg selector_IN_UNBOUNDED___internal_malloc_393256_393314;
  reg selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0;
  reg selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1;
  reg selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0;
  reg selector_MUX_49_gimple_return_FU_45_i0_0_0_0;
  reg selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0;
  reg selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0;
  reg selector_MUX_61_reg_12_0_0_0;
  reg selector_MUX_63_reg_14_0_0_0;
  reg selector_MUX_64_reg_15_0_0_0;
  reg selector_MUX_64_reg_15_0_0_1;
  reg selector_MUX_65_reg_16_0_0_0;
  reg selector_MUX_69_reg_2_0_0_0;
  reg selector_MUX_73_reg_23_0_0_0;
  reg selector_MUX_74_reg_24_0_0_0;
  reg fuselector_PROXY_CTRLN_1_i0_LOAD;
  reg fuselector_PROXY_CTRLN_1_i0_STORE;
  reg fuselector_PROXY_CTRLN_1_i1_LOAD;
  reg fuselector_PROXY_CTRLN_1_i1_STORE;
  reg fuselector_PROXY_CTRLN_2_i0_LOAD;
  reg fuselector_PROXY_CTRLN_2_i0_STORE;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_15;
  reg wrenable_reg_16;
  reg wrenable_reg_17;
  reg wrenable_reg_18;
  reg wrenable_reg_19;
  reg wrenable_reg_2;
  reg wrenable_reg_20;
  reg wrenable_reg_21;
  reg wrenable_reg_22;
  reg wrenable_reg_23;
  reg wrenable_reg_24;
  reg wrenable_reg_25;
  reg wrenable_reg_26;
  reg wrenable_reg_27;
  reg wrenable_reg_28;
  reg wrenable_reg_29;
  reg wrenable_reg_3;
  reg wrenable_reg_30;
  reg wrenable_reg_4;
  reg wrenable_reg_5;
  reg wrenable_reg_6;
  reg wrenable_reg_7;
  reg wrenable_reg_8;
  reg wrenable_reg_9;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_25;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_57_i0_STORE = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b0;
    fuselector_DPROXY_CTRLN_3_i0_LOAD = 1'b0;
    fuselector_DPROXY_CTRLN_3_i0_STORE = 1'b0;
    selector_IN_UNBOUNDED___internal_malloc_393256_393314 = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0 = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 = 1'b0;
    selector_MUX_49_gimple_return_FU_45_i0_0_0_0 = 1'b0;
    selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0 = 1'b0;
    selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0 = 1'b0;
    selector_MUX_61_reg_12_0_0_0 = 1'b0;
    selector_MUX_63_reg_14_0_0_0 = 1'b0;
    selector_MUX_64_reg_15_0_0_0 = 1'b0;
    selector_MUX_64_reg_15_0_0_1 = 1'b0;
    selector_MUX_65_reg_16_0_0_0 = 1'b0;
    selector_MUX_69_reg_2_0_0_0 = 1'b0;
    selector_MUX_73_reg_23_0_0_0 = 1'b0;
    selector_MUX_74_reg_24_0_0_0 = 1'b0;
    fuselector_PROXY_CTRLN_1_i0_LOAD = 1'b0;
    fuselector_PROXY_CTRLN_1_i0_STORE = 1'b0;
    fuselector_PROXY_CTRLN_1_i1_LOAD = 1'b0;
    fuselector_PROXY_CTRLN_1_i1_STORE = 1'b0;
    fuselector_PROXY_CTRLN_2_i0_LOAD = 1'b0;
    fuselector_PROXY_CTRLN_2_i0_STORE = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_15 = 1'b0;
    wrenable_reg_16 = 1'b0;
    wrenable_reg_17 = 1'b0;
    wrenable_reg_18 = 1'b0;
    wrenable_reg_19 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_20 = 1'b0;
    wrenable_reg_21 = 1'b0;
    wrenable_reg_22 = 1'b0;
    wrenable_reg_23 = 1'b0;
    wrenable_reg_24 = 1'b0;
    wrenable_reg_25 = 1'b0;
    wrenable_reg_26 = 1'b0;
    wrenable_reg_27 = 1'b0;
    wrenable_reg_28 = 1'b0;
    wrenable_reg_29 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_30 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_9 = 1'b0;
    case (_present_state)
      S_25 :
        if(start_port == 1'b1)
        begin
          _next_state = S_26;
        end
        else
        begin
          _next_state = S_25;
        end
      S_26 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393268 == 1'b1)
            begin
              _next_state = S_8;
              wrenable_reg_2 = 1'b0;
            end
          else
            begin
              _next_state = S_9;
              wrenable_reg_12 = 1'b0;
              wrenable_reg_13 = 1'b0;
            end
        end
      S_9 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3 = 1'b1;
          _next_state = S_10;
        end
      S_10 :
        begin
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_11;
        end
      S_11 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 = 1'b1;
          _next_state = S_12;
        end
      S_12 :
        begin
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          _next_state = S_13;
        end
      S_13 :
        begin
          selector_MUX_61_reg_12_0_0_0 = 1'b1;
          selector_MUX_73_reg_23_0_0_0 = 1'b1;
          selector_MUX_74_reg_24_0_0_0 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_24 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393276 == 1'b1)
            begin
              _next_state = S_0;
              selector_MUX_61_reg_12_0_0_0 = 1'b0;
              wrenable_reg_12 = 1'b0;
            end
          else
            begin
              _next_state = S_7;
              selector_MUX_73_reg_23_0_0_0 = 1'b0;
              selector_MUX_74_reg_24_0_0_0 = 1'b0;
              wrenable_reg_23 = 1'b0;
              wrenable_reg_24 = 1'b0;
            end
        end
      S_8 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b1;
          selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0 = 1'b1;
          selector_MUX_69_reg_2_0_0_0 = 1'b1;
          fuselector_PROXY_CTRLN_1_i0_STORE = 1'b1;
          fuselector_PROXY_CTRLN_1_i1_STORE = 1'b1;
          wrenable_reg_2 = 1'b1;
          _next_state = S_7;
        end
      S_7 :
        begin
          fuselector_DPROXY_CTRLN_3_i0_LOAD = 1'b1;
          selector_MUX_63_reg_14_0_0_0 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_16 = 1'b1;
          _next_state = S_6;
        end
      S_6 :
        begin
          wrenable_reg_17 = 1'b1;
          wrenable_reg_18 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393306 == 1'b1)
            begin
              _next_state = S_27;
            end
          else
            begin
              _next_state = S_1;
              wrenable_reg_17 = 1'b0;
              wrenable_reg_18 = 1'b0;
            end
        end
      S_27 :
        begin
          wrenable_reg_19 = 1'b1;
          wrenable_reg_20 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393309 == 1'b1)
            begin
              _next_state = S_14;
            end
          else
            begin
              _next_state = S_29;
              done_port = 1'b1;
              wrenable_reg_19 = 1'b0;
              wrenable_reg_20 = 1'b0;
            end
        end
      S_29 :
        begin
          _next_state = S_25;
        end
      S_14 :
        begin
          fuselector_PROXY_CTRLN_2_i0_STORE = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          selector_IN_UNBOUNDED___internal_malloc_393256_393314 = 1'b1;
          if (OUT_UNBOUNDED___internal_malloc_393256_393314 == 1'b0)
            begin
              _next_state = S_16;
            end
          else
            begin
              _next_state = S_17;
            end
        end
      S_16 :
        begin
          if (OUT_UNBOUNDED___internal_malloc_393256_393314 == 1'b0)
            begin
              _next_state = S_16;
            end
          else
            begin
              _next_state = S_17;
            end
        end
      S_17 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          fuselector_DPROXY_CTRLN_3_i0_STORE = 1'b1;
          selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0 = 1'b1;
          selector_MUX_64_reg_15_0_0_1 = 1'b1;
          selector_MUX_65_reg_16_0_0_0 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_16 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393318 == 1'b0)
            begin
              _next_state = S_1;
            end
          else
            begin
              _next_state = S_28;
              done_port = 1'b1;
              selector_MUX_64_reg_15_0_0_1 = 1'b0;
              selector_MUX_65_reg_16_0_0_0 = 1'b0;
              wrenable_reg_14 = 1'b0;
              wrenable_reg_15 = 1'b0;
              wrenable_reg_16 = 1'b0;
            end
        end
      S_28 :
        begin
          _next_state = S_25;
        end
      S_1 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b1;
          _next_state = S_2;
        end
      S_2 :
        begin
          wrenable_reg_21 = 1'b1;
          wrenable_reg_8 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          wrenable_reg_10 = 1'b1;
          wrenable_reg_22 = 1'b1;
          _next_state = S_5;
        end
      S_5 :
        begin
          selector_MUX_64_reg_15_0_0_0 = 1'b1;
          selector_MUX_73_reg_23_0_0_0 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_24 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393327 == 1'b1)
            begin
              _next_state = S_0;
              selector_MUX_64_reg_15_0_0_0 = 1'b0;
              wrenable_reg_15 = 1'b0;
            end
          else
            begin
              _next_state = S_6;
              selector_MUX_73_reg_23_0_0_0 = 1'b0;
              wrenable_reg_23 = 1'b0;
              wrenable_reg_24 = 1'b0;
            end
        end
      S_0 :
        begin
          wrenable_reg_25 = 1'b1;
          wrenable_reg_26 = 1'b1;
          wrenable_reg_27 = 1'b1;
          if (OUT_CONDITION___internal_malloc_393256_393288 == 1'b1)
            begin
              _next_state = S_20;
              wrenable_reg_25 = 1'b0;
              wrenable_reg_26 = 1'b0;
              wrenable_reg_27 = 1'b0;
            end
          else
            begin
              _next_state = S_23;
            end
        end
      S_23 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 = 1'b1;
          wrenable_reg_28 = 1'b1;
          wrenable_reg_29 = 1'b1;
          _next_state = S_24;
        end
      S_24 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 = 1'b1;
          wrenable_reg_23 = 1'b1;
          _next_state = S_18;
        end
      S_20 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1 = 1'b1;
          _next_state = S_21;
        end
      S_21 :
        begin
          wrenable_reg_8 = 1'b1;
          _next_state = S_22;
        end
      S_22 :
        begin
          fuselector_BMEMORY_CTRLN_57_i0_STORE = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0 = 1'b1;
          _next_state = S_18;
        end
      S_18 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b1;
          wrenable_reg_30 = 1'b1;
          _next_state = S_19;
          done_port = 1'b1;
        end
      S_19 :
        begin
          selector_MUX_49_gimple_return_FU_45_i0_0_0_0 = 1'b1;
          _next_state = S_25;
        end
      default :
        begin
          _next_state = S_25;
        end
    endcase
  end
endmodule

// Top component for __internal_malloc
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module __internal_malloc(clock,
  reset,
  start_port,
  done_port,
  nbytes,
  return_port,
  M_Rdata_ram,
  M_DataRdy,
  proxy_out1_394369,
  proxy_out1_394372,
  proxy_out1_394377,
  proxy_out1_395271,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  proxy_in1_394369,
  proxy_in2r_394369,
  proxy_in2w_394369,
  proxy_in3r_394369,
  proxy_in3w_394369,
  proxy_in4r_394369,
  proxy_in4w_394369,
  proxy_sel_LOAD_394369,
  proxy_sel_STORE_394369,
  proxy_in1_394372,
  proxy_in2_394372,
  proxy_in3_394372,
  proxy_sel_LOAD_394372,
  proxy_sel_STORE_394372,
  proxy_in1_394377,
  proxy_in2_394377,
  proxy_in3_394377,
  proxy_sel_LOAD_394377,
  proxy_sel_STORE_394377,
  proxy_in1_395271,
  proxy_in2r_395271,
  proxy_in2w_395271,
  proxy_in3r_395271,
  proxy_in3w_395271,
  proxy_in4r_395271,
  proxy_in4w_395271,
  proxy_sel_LOAD_395271,
  proxy_sel_STORE_395271,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  parameter MEM_var_394369_428532=524288,
    MEM_var_394372_428532=524288,
    MEM_var_394377_428532=1048576,
    MEM_var_395271_428532=524288;
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] nbytes;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] proxy_out1_394369;
  input [63:0] proxy_out1_394372;
  input [63:0] proxy_out1_394377;
  input [63:0] proxy_out1_395271;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  // OUT
  output done_port;
  output [31:0] return_port;
  output [63:0] proxy_in1_394369;
  output [63:0] proxy_in2r_394369;
  output [63:0] proxy_in2w_394369;
  output [11:0] proxy_in3r_394369;
  output [11:0] proxy_in3w_394369;
  output [1:0] proxy_in4r_394369;
  output [1:0] proxy_in4w_394369;
  output [1:0] proxy_sel_LOAD_394369;
  output [1:0] proxy_sel_STORE_394369;
  output [63:0] proxy_in1_394372;
  output [63:0] proxy_in2_394372;
  output [11:0] proxy_in3_394372;
  output [1:0] proxy_sel_LOAD_394372;
  output [1:0] proxy_sel_STORE_394372;
  output [63:0] proxy_in1_394377;
  output [63:0] proxy_in2_394377;
  output [11:0] proxy_in3_394377;
  output [1:0] proxy_sel_LOAD_394377;
  output [1:0] proxy_sel_STORE_394377;
  output [63:0] proxy_in1_395271;
  output [63:0] proxy_in2r_395271;
  output [63:0] proxy_in2w_395271;
  output [11:0] proxy_in3r_395271;
  output [11:0] proxy_in3w_395271;
  output [1:0] proxy_in4r_395271;
  output [1:0] proxy_in4w_395271;
  output [1:0] proxy_sel_LOAD_395271;
  output [1:0] proxy_sel_STORE_395271;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  // Component and signal declarations
  wire OUT_CONDITION___internal_malloc_393256_393268;
  wire OUT_CONDITION___internal_malloc_393256_393276;
  wire OUT_CONDITION___internal_malloc_393256_393288;
  wire OUT_CONDITION___internal_malloc_393256_393306;
  wire OUT_CONDITION___internal_malloc_393256_393309;
  wire OUT_CONDITION___internal_malloc_393256_393318;
  wire OUT_CONDITION___internal_malloc_393256_393327;
  wire OUT_UNBOUNDED___internal_malloc_393256_393314;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_BMEMORY_CTRLN_57_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_57_i0_STORE;
  wire fuselector_DPROXY_CTRLN_0_i0_LOAD;
  wire fuselector_DPROXY_CTRLN_0_i0_STORE;
  wire fuselector_DPROXY_CTRLN_3_i0_LOAD;
  wire fuselector_DPROXY_CTRLN_3_i0_STORE;
  wire fuselector_PROXY_CTRLN_1_i0_LOAD;
  wire fuselector_PROXY_CTRLN_1_i0_STORE;
  wire fuselector_PROXY_CTRLN_1_i1_LOAD;
  wire fuselector_PROXY_CTRLN_1_i1_STORE;
  wire fuselector_PROXY_CTRLN_2_i0_LOAD;
  wire fuselector_PROXY_CTRLN_2_i0_STORE;
  wire [31:0] in_port_nbytes_SIGI1;
  wire [31:0] in_port_nbytes_SIGI2;
  wire selector_IN_UNBOUNDED___internal_malloc_393256_393314;
  wire selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0;
  wire selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1;
  wire selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0;
  wire selector_MUX_49_gimple_return_FU_45_i0_0_0_0;
  wire selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0;
  wire selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0;
  wire selector_MUX_61_reg_12_0_0_0;
  wire selector_MUX_63_reg_14_0_0_0;
  wire selector_MUX_64_reg_15_0_0_0;
  wire selector_MUX_64_reg_15_0_0_1;
  wire selector_MUX_65_reg_16_0_0_0;
  wire selector_MUX_69_reg_2_0_0_0;
  wire selector_MUX_73_reg_23_0_0_0;
  wire selector_MUX_74_reg_24_0_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_15;
  wire wrenable_reg_16;
  wire wrenable_reg_17;
  wire wrenable_reg_18;
  wire wrenable_reg_19;
  wire wrenable_reg_2;
  wire wrenable_reg_20;
  wire wrenable_reg_21;
  wire wrenable_reg_22;
  wire wrenable_reg_23;
  wire wrenable_reg_24;
  wire wrenable_reg_25;
  wire wrenable_reg_26;
  wire wrenable_reg_27;
  wire wrenable_reg_28;
  wire wrenable_reg_29;
  wire wrenable_reg_3;
  wire wrenable_reg_30;
  wire wrenable_reg_4;
  wire wrenable_reg_5;
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller___internal_malloc Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_BMEMORY_CTRLN_57_i0_LOAD(fuselector_BMEMORY_CTRLN_57_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_57_i0_STORE(fuselector_BMEMORY_CTRLN_57_i0_STORE),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .fuselector_DPROXY_CTRLN_3_i0_LOAD(fuselector_DPROXY_CTRLN_3_i0_LOAD),
    .fuselector_DPROXY_CTRLN_3_i0_STORE(fuselector_DPROXY_CTRLN_3_i0_STORE),
    .selector_IN_UNBOUNDED___internal_malloc_393256_393314(selector_IN_UNBOUNDED___internal_malloc_393256_393314),
    .selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0),
    .selector_MUX_49_gimple_return_FU_45_i0_0_0_0(selector_MUX_49_gimple_return_FU_45_i0_0_0_0),
    .selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0(selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0),
    .selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0(selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0),
    .selector_MUX_61_reg_12_0_0_0(selector_MUX_61_reg_12_0_0_0),
    .selector_MUX_63_reg_14_0_0_0(selector_MUX_63_reg_14_0_0_0),
    .selector_MUX_64_reg_15_0_0_0(selector_MUX_64_reg_15_0_0_0),
    .selector_MUX_64_reg_15_0_0_1(selector_MUX_64_reg_15_0_0_1),
    .selector_MUX_65_reg_16_0_0_0(selector_MUX_65_reg_16_0_0_0),
    .selector_MUX_69_reg_2_0_0_0(selector_MUX_69_reg_2_0_0_0),
    .selector_MUX_73_reg_23_0_0_0(selector_MUX_73_reg_23_0_0_0),
    .selector_MUX_74_reg_24_0_0_0(selector_MUX_74_reg_24_0_0_0),
    .fuselector_PROXY_CTRLN_1_i0_LOAD(fuselector_PROXY_CTRLN_1_i0_LOAD),
    .fuselector_PROXY_CTRLN_1_i0_STORE(fuselector_PROXY_CTRLN_1_i0_STORE),
    .fuselector_PROXY_CTRLN_1_i1_LOAD(fuselector_PROXY_CTRLN_1_i1_LOAD),
    .fuselector_PROXY_CTRLN_1_i1_STORE(fuselector_PROXY_CTRLN_1_i1_STORE),
    .fuselector_PROXY_CTRLN_2_i0_LOAD(fuselector_PROXY_CTRLN_2_i0_LOAD),
    .fuselector_PROXY_CTRLN_2_i0_STORE(fuselector_PROXY_CTRLN_2_i0_STORE),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION___internal_malloc_393256_393268(OUT_CONDITION___internal_malloc_393256_393268),
    .OUT_CONDITION___internal_malloc_393256_393276(OUT_CONDITION___internal_malloc_393256_393276),
    .OUT_CONDITION___internal_malloc_393256_393288(OUT_CONDITION___internal_malloc_393256_393288),
    .OUT_CONDITION___internal_malloc_393256_393306(OUT_CONDITION___internal_malloc_393256_393306),
    .OUT_CONDITION___internal_malloc_393256_393309(OUT_CONDITION___internal_malloc_393256_393309),
    .OUT_CONDITION___internal_malloc_393256_393318(OUT_CONDITION___internal_malloc_393256_393318),
    .OUT_CONDITION___internal_malloc_393256_393327(OUT_CONDITION___internal_malloc_393256_393327),
    .OUT_UNBOUNDED___internal_malloc_393256_393314(OUT_UNBOUNDED___internal_malloc_393256_393314),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_malloc #(.MEM_var_394369_428532(MEM_var_394369_428532),
    .MEM_var_394372_428532(MEM_var_394372_428532),
    .MEM_var_394377_428532(MEM_var_394377_428532),
    .MEM_var_395271_428532(MEM_var_395271_428532)) Datapath_i (.return_port(return_port),
    .proxy_in1_394369(proxy_in1_394369),
    .proxy_in2r_394369(proxy_in2r_394369),
    .proxy_in2w_394369(proxy_in2w_394369),
    .proxy_in3r_394369(proxy_in3r_394369),
    .proxy_in3w_394369(proxy_in3w_394369),
    .proxy_in4r_394369(proxy_in4r_394369),
    .proxy_in4w_394369(proxy_in4w_394369),
    .proxy_sel_LOAD_394369(proxy_sel_LOAD_394369),
    .proxy_sel_STORE_394369(proxy_sel_STORE_394369),
    .proxy_in1_394372(proxy_in1_394372),
    .proxy_in2_394372(proxy_in2_394372),
    .proxy_in3_394372(proxy_in3_394372),
    .proxy_sel_LOAD_394372(proxy_sel_LOAD_394372),
    .proxy_sel_STORE_394372(proxy_sel_STORE_394372),
    .proxy_in1_394377(proxy_in1_394377),
    .proxy_in2_394377(proxy_in2_394377),
    .proxy_in3_394377(proxy_in3_394377),
    .proxy_sel_LOAD_394377(proxy_sel_LOAD_394377),
    .proxy_sel_STORE_394377(proxy_sel_STORE_394377),
    .proxy_in1_395271(proxy_in1_395271),
    .proxy_in2r_395271(proxy_in2r_395271),
    .proxy_in2w_395271(proxy_in2w_395271),
    .proxy_in3r_395271(proxy_in3r_395271),
    .proxy_in3w_395271(proxy_in3w_395271),
    .proxy_in4r_395271(proxy_in4r_395271),
    .proxy_in4w_395271(proxy_in4w_395271),
    .proxy_sel_LOAD_395271(proxy_sel_LOAD_395271),
    .proxy_sel_STORE_395271(proxy_sel_STORE_395271),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION___internal_malloc_393256_393268(OUT_CONDITION___internal_malloc_393256_393268),
    .OUT_CONDITION___internal_malloc_393256_393276(OUT_CONDITION___internal_malloc_393256_393276),
    .OUT_CONDITION___internal_malloc_393256_393288(OUT_CONDITION___internal_malloc_393256_393288),
    .OUT_CONDITION___internal_malloc_393256_393306(OUT_CONDITION___internal_malloc_393256_393306),
    .OUT_CONDITION___internal_malloc_393256_393309(OUT_CONDITION___internal_malloc_393256_393309),
    .OUT_CONDITION___internal_malloc_393256_393318(OUT_CONDITION___internal_malloc_393256_393318),
    .OUT_CONDITION___internal_malloc_393256_393327(OUT_CONDITION___internal_malloc_393256_393327),
    .OUT_UNBOUNDED___internal_malloc_393256_393314(OUT_UNBOUNDED___internal_malloc_393256_393314),
    .clock(clock),
    .reset(reset),
    .in_port_nbytes(in_port_nbytes_SIGI2),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .proxy_out1_394369(proxy_out1_394369),
    .proxy_out1_394372(proxy_out1_394372),
    .proxy_out1_394377(proxy_out1_394377),
    .proxy_out1_395271(proxy_out1_395271),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .fuselector_BMEMORY_CTRLN_57_i0_LOAD(fuselector_BMEMORY_CTRLN_57_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_57_i0_STORE(fuselector_BMEMORY_CTRLN_57_i0_STORE),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .fuselector_DPROXY_CTRLN_3_i0_LOAD(fuselector_DPROXY_CTRLN_3_i0_LOAD),
    .fuselector_DPROXY_CTRLN_3_i0_STORE(fuselector_DPROXY_CTRLN_3_i0_STORE),
    .selector_IN_UNBOUNDED___internal_malloc_393256_393314(selector_IN_UNBOUNDED___internal_malloc_393256_393314),
    .selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_57_i0_0_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_2),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_0_3),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_0),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_1_1),
    .selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0(selector_MUX_1_BMEMORY_CTRLN_57_i0_1_2_0),
    .selector_MUX_49_gimple_return_FU_45_i0_0_0_0(selector_MUX_49_gimple_return_FU_45_i0_0_0_0),
    .selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0(selector_MUX_4_DPROXY_CTRLN_0_i0_0_0_0),
    .selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0(selector_MUX_5_DPROXY_CTRLN_0_i0_1_0_0),
    .selector_MUX_61_reg_12_0_0_0(selector_MUX_61_reg_12_0_0_0),
    .selector_MUX_63_reg_14_0_0_0(selector_MUX_63_reg_14_0_0_0),
    .selector_MUX_64_reg_15_0_0_0(selector_MUX_64_reg_15_0_0_0),
    .selector_MUX_64_reg_15_0_0_1(selector_MUX_64_reg_15_0_0_1),
    .selector_MUX_65_reg_16_0_0_0(selector_MUX_65_reg_16_0_0_0),
    .selector_MUX_69_reg_2_0_0_0(selector_MUX_69_reg_2_0_0_0),
    .selector_MUX_73_reg_23_0_0_0(selector_MUX_73_reg_23_0_0_0),
    .selector_MUX_74_reg_24_0_0_0(selector_MUX_74_reg_24_0_0_0),
    .fuselector_PROXY_CTRLN_1_i0_LOAD(fuselector_PROXY_CTRLN_1_i0_LOAD),
    .fuselector_PROXY_CTRLN_1_i0_STORE(fuselector_PROXY_CTRLN_1_i0_STORE),
    .fuselector_PROXY_CTRLN_1_i1_LOAD(fuselector_PROXY_CTRLN_1_i1_LOAD),
    .fuselector_PROXY_CTRLN_1_i1_STORE(fuselector_PROXY_CTRLN_1_i1_STORE),
    .fuselector_PROXY_CTRLN_2_i0_LOAD(fuselector_PROXY_CTRLN_2_i0_LOAD),
    .fuselector_PROXY_CTRLN_2_i0_STORE(fuselector_PROXY_CTRLN_2_i0_STORE),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) in_port_nbytes_REG (.out1(in_port_nbytes_SIGI2),
    .clock(clock),
    .reset(reset),
    .in1(in_port_nbytes_SIGI1));
  // io-signal post fix
  assign in_port_nbytes_SIGI1 = nbytes;
  assign done_port = done_delayed_REG_signal_out;

endmodule

// Datapath RTL description for forward
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_forward(clock,
  reset,
  in_port_P0,
  return_port,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  S_data_ram_size,
  M_Rdata_ram,
  M_DataRdy,
  Sin_Rdata_ram,
  Sin_DataRdy,
  Sout_Rdata_ram,
  Sout_DataRdy,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE,
  fuselector_BMEMORY_CTRLN_117_i0_LOAD,
  fuselector_BMEMORY_CTRLN_117_i0_STORE,
  fuselector_BMEMORY_CTRLN_117_i1_LOAD,
  fuselector_BMEMORY_CTRLN_117_i1_STORE,
  selector_IN_UNBOUNDED_forward_428532_428560,
  selector_IN_UNBOUNDED_forward_428532_428681,
  selector_IN_UNBOUNDED_forward_428532_429269,
  selector_IN_UNBOUNDED_forward_428532_429430,
  selector_IN_UNBOUNDED_forward_428532_429684,
  selector_IN_UNBOUNDED_forward_428532_429685,
  selector_IN_UNBOUNDED_forward_428532_429686,
  selector_MUX_101___internal_free_144_i0_0_0_0,
  selector_MUX_101___internal_free_144_i0_0_0_1,
  selector_MUX_102___internal_malloc_145_i0_0_0_0,
  selector_MUX_102___internal_malloc_145_i0_0_0_1,
  selector_MUX_122_reg_2_0_0_0,
  selector_MUX_140_reg_36_0_0_0,
  selector_MUX_172_reg_65_0_0_0,
  selector_MUX_175_reg_68_0_0_0,
  selector_MUX_176_reg_69_0_0_0,
  selector_MUX_178_reg_70_0_0_0,
  selector_MUX_179_reg_71_0_0_0,
  selector_MUX_180_reg_72_0_0_0,
  selector_MUX_181_reg_73_0_0_0,
  selector_MUX_182_reg_74_0_0_0,
  selector_MUX_183_reg_75_0_0_0,
  selector_MUX_184_reg_76_0_0_0,
  selector_MUX_188_reg_8_0_0_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0,
  selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0,
  selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1,
  selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_31,
  wrenable_reg_32,
  wrenable_reg_33,
  wrenable_reg_34,
  wrenable_reg_35,
  wrenable_reg_36,
  wrenable_reg_37,
  wrenable_reg_38,
  wrenable_reg_39,
  wrenable_reg_4,
  wrenable_reg_40,
  wrenable_reg_41,
  wrenable_reg_42,
  wrenable_reg_43,
  wrenable_reg_44,
  wrenable_reg_45,
  wrenable_reg_46,
  wrenable_reg_47,
  wrenable_reg_48,
  wrenable_reg_49,
  wrenable_reg_5,
  wrenable_reg_50,
  wrenable_reg_51,
  wrenable_reg_52,
  wrenable_reg_53,
  wrenable_reg_54,
  wrenable_reg_55,
  wrenable_reg_56,
  wrenable_reg_57,
  wrenable_reg_58,
  wrenable_reg_59,
  wrenable_reg_6,
  wrenable_reg_60,
  wrenable_reg_61,
  wrenable_reg_62,
  wrenable_reg_63,
  wrenable_reg_64,
  wrenable_reg_65,
  wrenable_reg_66,
  wrenable_reg_67,
  wrenable_reg_68,
  wrenable_reg_69,
  wrenable_reg_7,
  wrenable_reg_70,
  wrenable_reg_71,
  wrenable_reg_72,
  wrenable_reg_73,
  wrenable_reg_74,
  wrenable_reg_75,
  wrenable_reg_76,
  wrenable_reg_77,
  wrenable_reg_78,
  wrenable_reg_79,
  wrenable_reg_8,
  wrenable_reg_80,
  wrenable_reg_81,
  wrenable_reg_82,
  wrenable_reg_83,
  wrenable_reg_84,
  wrenable_reg_85,
  wrenable_reg_86,
  wrenable_reg_87,
  wrenable_reg_88,
  wrenable_reg_89,
  wrenable_reg_9,
  wrenable_reg_90,
  wrenable_reg_91,
  OUT_CONDITION_forward_428532_428556,
  OUT_CONDITION_forward_428532_428677,
  OUT_CONDITION_forward_428532_429265,
  OUT_CONDITION_forward_428532_429426,
  OUT_CONDITION_forward_428532_429517,
  OUT_UNBOUNDED_forward_428532_428560,
  OUT_UNBOUNDED_forward_428532_428681,
  OUT_UNBOUNDED_forward_428532_429269,
  OUT_UNBOUNDED_forward_428532_429430,
  OUT_UNBOUNDED_forward_428532_429684,
  OUT_UNBOUNDED_forward_428532_429685,
  OUT_UNBOUNDED_forward_428532_429686);
  parameter MEM_var_394369_428532=524288,
    MEM_var_394372_428532=524288,
    MEM_var_394377_428532=1048576,
    MEM_var_395271_428532=524288,
    MEM_var_428696_428532=524288;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_P0;
  input [1:0] S_oe_ram;
  input [1:0] S_we_ram;
  input [63:0] S_addr_ram;
  input [63:0] S_Wdata_ram;
  input [11:0] S_data_ram_size;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] Sin_Rdata_ram;
  input [1:0] Sin_DataRdy;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE;
  input fuselector_BMEMORY_CTRLN_117_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_117_i0_STORE;
  input fuselector_BMEMORY_CTRLN_117_i1_LOAD;
  input fuselector_BMEMORY_CTRLN_117_i1_STORE;
  input selector_IN_UNBOUNDED_forward_428532_428560;
  input selector_IN_UNBOUNDED_forward_428532_428681;
  input selector_IN_UNBOUNDED_forward_428532_429269;
  input selector_IN_UNBOUNDED_forward_428532_429430;
  input selector_IN_UNBOUNDED_forward_428532_429684;
  input selector_IN_UNBOUNDED_forward_428532_429685;
  input selector_IN_UNBOUNDED_forward_428532_429686;
  input selector_MUX_101___internal_free_144_i0_0_0_0;
  input selector_MUX_101___internal_free_144_i0_0_0_1;
  input selector_MUX_102___internal_malloc_145_i0_0_0_0;
  input selector_MUX_102___internal_malloc_145_i0_0_0_1;
  input selector_MUX_122_reg_2_0_0_0;
  input selector_MUX_140_reg_36_0_0_0;
  input selector_MUX_172_reg_65_0_0_0;
  input selector_MUX_175_reg_68_0_0_0;
  input selector_MUX_176_reg_69_0_0_0;
  input selector_MUX_178_reg_70_0_0_0;
  input selector_MUX_179_reg_71_0_0_0;
  input selector_MUX_180_reg_72_0_0_0;
  input selector_MUX_181_reg_73_0_0_0;
  input selector_MUX_182_reg_74_0_0_0;
  input selector_MUX_183_reg_75_0_0_0;
  input selector_MUX_184_reg_76_0_0_0;
  input selector_MUX_188_reg_8_0_0_0;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0;
  input selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1;
  input selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0;
  input selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0;
  input selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0;
  input selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0;
  input selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1;
  input selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
  input wrenable_reg_15;
  input wrenable_reg_16;
  input wrenable_reg_17;
  input wrenable_reg_18;
  input wrenable_reg_19;
  input wrenable_reg_2;
  input wrenable_reg_20;
  input wrenable_reg_21;
  input wrenable_reg_22;
  input wrenable_reg_23;
  input wrenable_reg_24;
  input wrenable_reg_25;
  input wrenable_reg_26;
  input wrenable_reg_27;
  input wrenable_reg_28;
  input wrenable_reg_29;
  input wrenable_reg_3;
  input wrenable_reg_30;
  input wrenable_reg_31;
  input wrenable_reg_32;
  input wrenable_reg_33;
  input wrenable_reg_34;
  input wrenable_reg_35;
  input wrenable_reg_36;
  input wrenable_reg_37;
  input wrenable_reg_38;
  input wrenable_reg_39;
  input wrenable_reg_4;
  input wrenable_reg_40;
  input wrenable_reg_41;
  input wrenable_reg_42;
  input wrenable_reg_43;
  input wrenable_reg_44;
  input wrenable_reg_45;
  input wrenable_reg_46;
  input wrenable_reg_47;
  input wrenable_reg_48;
  input wrenable_reg_49;
  input wrenable_reg_5;
  input wrenable_reg_50;
  input wrenable_reg_51;
  input wrenable_reg_52;
  input wrenable_reg_53;
  input wrenable_reg_54;
  input wrenable_reg_55;
  input wrenable_reg_56;
  input wrenable_reg_57;
  input wrenable_reg_58;
  input wrenable_reg_59;
  input wrenable_reg_6;
  input wrenable_reg_60;
  input wrenable_reg_61;
  input wrenable_reg_62;
  input wrenable_reg_63;
  input wrenable_reg_64;
  input wrenable_reg_65;
  input wrenable_reg_66;
  input wrenable_reg_67;
  input wrenable_reg_68;
  input wrenable_reg_69;
  input wrenable_reg_7;
  input wrenable_reg_70;
  input wrenable_reg_71;
  input wrenable_reg_72;
  input wrenable_reg_73;
  input wrenable_reg_74;
  input wrenable_reg_75;
  input wrenable_reg_76;
  input wrenable_reg_77;
  input wrenable_reg_78;
  input wrenable_reg_79;
  input wrenable_reg_8;
  input wrenable_reg_80;
  input wrenable_reg_81;
  input wrenable_reg_82;
  input wrenable_reg_83;
  input wrenable_reg_84;
  input wrenable_reg_85;
  input wrenable_reg_86;
  input wrenable_reg_87;
  input wrenable_reg_88;
  input wrenable_reg_89;
  input wrenable_reg_9;
  input wrenable_reg_90;
  input wrenable_reg_91;
  // OUT
  output [31:0] return_port;
  output [63:0] Sout_Rdata_ram;
  output [1:0] Sout_DataRdy;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  output OUT_CONDITION_forward_428532_428556;
  output OUT_CONDITION_forward_428532_428677;
  output OUT_CONDITION_forward_428532_429265;
  output OUT_CONDITION_forward_428532_429426;
  output OUT_CONDITION_forward_428532_429517;
  output OUT_UNBOUNDED_forward_428532_428560;
  output OUT_UNBOUNDED_forward_428532_428681;
  output OUT_UNBOUNDED_forward_428532_429269;
  output OUT_UNBOUNDED_forward_428532_429430;
  output OUT_UNBOUNDED_forward_428532_429684;
  output OUT_UNBOUNDED_forward_428532_429685;
  output OUT_UNBOUNDED_forward_428532_429686;
  // Component and signal declarations
  wire [63:0] Sproxy_out1_394369;
  wire [63:0] Sproxy_out1_394372;
  wire [63:0] Sproxy_out1_394377;
  wire [63:0] Sproxy_out1_395271;
  wire null_out_signal_array_394369_0_Sout_DataRdy_0;
  wire null_out_signal_array_394369_0_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_394369_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_394369_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_394369_0_out1_0;
  wire [31:0] null_out_signal_array_394369_0_out1_1;
  wire [31:0] null_out_signal_array_394372_0_out1_0;
  wire [31:0] null_out_signal_array_394372_0_out1_1;
  wire [7:0] null_out_signal_array_394377_0_out1_0;
  wire [7:0] null_out_signal_array_394377_0_out1_1;
  wire null_out_signal_array_395271_0_Sout_DataRdy_0;
  wire null_out_signal_array_395271_0_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_395271_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_395271_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_395271_0_out1_0;
  wire [31:0] null_out_signal_array_395271_0_out1_1;
  wire null_out_signal_array_428696_0_Sout_DataRdy_0;
  wire null_out_signal_array_428696_0_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_428696_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428696_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428696_0_proxy_out1_0;
  wire [31:0] null_out_signal_array_428696_0_proxy_out1_1;
  wire null_out_signal_array_428696_1_Sout_DataRdy_0;
  wire null_out_signal_array_428696_1_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_428696_1_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428696_1_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428696_1_proxy_out1_0;
  wire [31:0] null_out_signal_array_428696_1_proxy_out1_1;
  wire null_out_signal_array_428696_2_Sout_DataRdy_0;
  wire null_out_signal_array_428696_2_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_428696_2_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428696_2_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428696_2_proxy_out1_0;
  wire [31:0] null_out_signal_array_428696_2_proxy_out1_1;
  wire null_out_signal_array_428696_3_Sout_DataRdy_0;
  wire null_out_signal_array_428696_3_Sout_DataRdy_1;
  wire [31:0] null_out_signal_array_428696_3_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428696_3_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428696_3_proxy_out1_0;
  wire [31:0] null_out_signal_array_428696_3_proxy_out1_1;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_428696_0;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_array_428696_0;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_array_428696_1;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_array_428696_1;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_array_428696_2;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_array_428696_2;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_array_428696_3;
  wire [7:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_array_428696_3;
  wire [15:0] out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0;
  wire [15:0] out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0;
  wire signed [15:0] out_IIdata_converter_FU_100_i0_fu_forward_428532_429488;
  wire signed [15:0] out_IIdata_converter_FU_103_i0_fu_forward_428532_429494;
  wire signed [15:0] out_IIdata_converter_FU_106_i0_fu_forward_428532_429500;
  wire signed [15:0] out_IIdata_converter_FU_109_i0_fu_forward_428532_429506;
  wire signed [7:0] out_IIdata_converter_FU_10_i0_fu_forward_428532_428551;
  wire signed [15:0] out_IIdata_converter_FU_112_i0_fu_forward_428532_429512;
  wire signed [7:0] out_IIdata_converter_FU_27_i0_fu_forward_428532_428630;
  wire signed [7:0] out_IIdata_converter_FU_30_i0_fu_forward_428532_428636;
  wire signed [7:0] out_IIdata_converter_FU_33_i0_fu_forward_428532_428642;
  wire signed [7:0] out_IIdata_converter_FU_36_i0_fu_forward_428532_428648;
  wire signed [7:0] out_IIdata_converter_FU_39_i0_fu_forward_428532_428654;
  wire signed [7:0] out_IIdata_converter_FU_42_i0_fu_forward_428532_428660;
  wire signed [7:0] out_IIdata_converter_FU_45_i0_fu_forward_428532_428666;
  wire signed [7:0] out_IIdata_converter_FU_48_i0_fu_forward_428532_428672;
  wire signed [15:0] out_IIdata_converter_FU_91_i0_fu_forward_428532_429470;
  wire signed [15:0] out_IIdata_converter_FU_94_i0_fu_forward_428532_429476;
  wire signed [15:0] out_IIdata_converter_FU_97_i0_fu_forward_428532_429482;
  wire [31:0] out_IUdata_converter_FU_101_i0_fu_forward_428532_430121;
  wire [31:0] out_IUdata_converter_FU_104_i0_fu_forward_428532_430128;
  wire [31:0] out_IUdata_converter_FU_107_i0_fu_forward_428532_430135;
  wire [31:0] out_IUdata_converter_FU_110_i0_fu_forward_428532_430142;
  wire [31:0] out_IUdata_converter_FU_113_i0_fu_forward_428532_430149;
  wire [15:0] out_IUdata_converter_FU_11_i0_fu_forward_428532_429887;
  wire [15:0] out_IUdata_converter_FU_28_i0_fu_forward_428532_429904;
  wire [15:0] out_IUdata_converter_FU_31_i0_fu_forward_428532_429916;
  wire [15:0] out_IUdata_converter_FU_34_i0_fu_forward_428532_429928;
  wire [15:0] out_IUdata_converter_FU_37_i0_fu_forward_428532_429940;
  wire [15:0] out_IUdata_converter_FU_40_i0_fu_forward_428532_429952;
  wire [15:0] out_IUdata_converter_FU_43_i0_fu_forward_428532_429964;
  wire [15:0] out_IUdata_converter_FU_46_i0_fu_forward_428532_429976;
  wire [15:0] out_IUdata_converter_FU_49_i0_fu_forward_428532_429988;
  wire [31:0] out_IUdata_converter_FU_92_i0_fu_forward_428532_430100;
  wire [31:0] out_IUdata_converter_FU_95_i0_fu_forward_428532_430107;
  wire [31:0] out_IUdata_converter_FU_98_i0_fu_forward_428532_430114;
  wire [31:0] out_MUX_101___internal_free_144_i0_0_0_0;
  wire [31:0] out_MUX_101___internal_free_144_i0_0_0_1;
  wire [31:0] out_MUX_102___internal_malloc_145_i0_0_0_0;
  wire [31:0] out_MUX_102___internal_malloc_145_i0_0_0_1;
  wire [31:0] out_MUX_122_reg_2_0_0_0;
  wire [31:0] out_MUX_140_reg_36_0_0_0;
  wire [31:0] out_MUX_172_reg_65_0_0_0;
  wire [31:0] out_MUX_175_reg_68_0_0_0;
  wire [31:0] out_MUX_176_reg_69_0_0_0;
  wire [31:0] out_MUX_178_reg_70_0_0_0;
  wire [31:0] out_MUX_179_reg_71_0_0_0;
  wire [31:0] out_MUX_180_reg_72_0_0_0;
  wire [31:0] out_MUX_181_reg_73_0_0_0;
  wire [31:0] out_MUX_182_reg_74_0_0_0;
  wire [31:0] out_MUX_183_reg_75_0_0_0;
  wire [31:0] out_MUX_184_reg_76_0_0_0;
  wire [31:0] out_MUX_188_reg_8_0_0_0;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0;
  wire [31:0] out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1;
  wire [31:0] out_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0;
  wire [5:0] out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0;
  wire [6:0] out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0;
  wire [31:0] out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0;
  wire [31:0] out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1;
  wire [6:0] out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0;
  wire signed [15:0] out_UIdata_converter_FU_102_i0_fu_forward_428532_430126;
  wire signed [15:0] out_UIdata_converter_FU_105_i0_fu_forward_428532_430133;
  wire signed [15:0] out_UIdata_converter_FU_108_i0_fu_forward_428532_430140;
  wire signed [15:0] out_UIdata_converter_FU_111_i0_fu_forward_428532_430147;
  wire signed [7:0] out_UIdata_converter_FU_26_i0_fu_forward_428532_429900;
  wire signed [7:0] out_UIdata_converter_FU_29_i0_fu_forward_428532_429912;
  wire signed [7:0] out_UIdata_converter_FU_32_i0_fu_forward_428532_429924;
  wire signed [7:0] out_UIdata_converter_FU_35_i0_fu_forward_428532_429936;
  wire signed [7:0] out_UIdata_converter_FU_38_i0_fu_forward_428532_429948;
  wire signed [7:0] out_UIdata_converter_FU_41_i0_fu_forward_428532_429960;
  wire signed [7:0] out_UIdata_converter_FU_44_i0_fu_forward_428532_429972;
  wire signed [7:0] out_UIdata_converter_FU_47_i0_fu_forward_428532_429984;
  wire signed [15:0] out_UIdata_converter_FU_90_i0_fu_forward_428532_430096;
  wire signed [15:0] out_UIdata_converter_FU_93_i0_fu_forward_428532_430105;
  wire signed [15:0] out_UIdata_converter_FU_96_i0_fu_forward_428532_430112;
  wire signed [15:0] out_UIdata_converter_FU_99_i0_fu_forward_428532_430119;
  wire signed [7:0] out_UIdata_converter_FU_9_i0_fu_forward_428532_429883;
  wire out_UUdata_converter_FU_114_i0_fu_forward_428532_429516;
  wire out_UUdata_converter_FU_12_i0_fu_forward_428532_428555;
  wire [31:0] out_UUdata_converter_FU_14_i0_fu_forward_428532_428610;
  wire [31:0] out_UUdata_converter_FU_15_i0_fu_forward_428532_428599;
  wire out_UUdata_converter_FU_50_i0_fu_forward_428532_428676;
  wire [31:0] out_UUdata_converter_FU_52_i0_fu_forward_428532_429074;
  wire [31:0] out_UUdata_converter_FU_53_i0_fu_forward_428532_429065;
  wire out_UUdata_converter_FU_63_i0_fu_forward_428532_429264;
  wire [31:0] out_UUdata_converter_FU_65_i0_fu_forward_428532_429309;
  wire [31:0] out_UUdata_converter_FU_66_i0_fu_forward_428532_429300;
  wire out_UUdata_converter_FU_69_i0_fu_forward_428532_429425;
  wire [31:0] out_UUdata_converter_FU_71_i0_fu_forward_428532_429450;
  wire [31:0] out_UUdata_converter_FU_72_i0_fu_forward_428532_429441;
  wire [31:0] out___internal_malloc_145_i0___internal_malloc_145_i0;
  wire [31:0] out_addr_expr_FU_16_i0_fu_forward_428532_429995;
  wire out_const_0;
  wire [7:0] out_const_1;
  wire [5:0] out_const_10;
  wire [6:0] out_const_11;
  wire [10:0] out_const_12;
  wire [2:0] out_const_13;
  wire [4:0] out_const_14;
  wire [1:0] out_const_15;
  wire [2:0] out_const_16;
  wire [3:0] out_const_17;
  wire [4:0] out_const_18;
  wire [6:0] out_const_19;
  wire [4:0] out_const_2;
  wire [7:0] out_const_20;
  wire [2:0] out_const_21;
  wire [4:0] out_const_22;
  wire [5:0] out_const_23;
  wire [25:0] out_const_24;
  wire [19:0] out_const_25;
  wire [5:0] out_const_3;
  wire [6:0] out_const_4;
  wire out_const_5;
  wire [1:0] out_const_6;
  wire [2:0] out_const_7;
  wire [3:0] out_const_8;
  wire [4:0] out_const_9;
  wire [7:0] out_conv_out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0_16_8;
  wire [6:0] out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0_6_7;
  wire [5:0] out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1_7_6;
  wire [5:0] out_conv_out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0_7_6;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [31:0] out_conv_out_const_12_11_32;
  wire [31:0] out_conv_out_const_19_7_32;
  wire [31:0] out_conv_out_const_20_8_32;
  wire [31:0] out_conv_out_const_25_20_32;
  wire [5:0] out_conv_out_const_2_5_6;
  wire [6:0] out_conv_out_const_3_6_7;
  wire [31:0] out_conv_out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10_8_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25_16_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26_16_32;
  wire out_read_cond_FU_115_i0_fu_forward_428532_429517;
  wire out_read_cond_FU_13_i0_fu_forward_428532_428556;
  wire out_read_cond_FU_51_i0_fu_forward_428532_428677;
  wire out_read_cond_FU_64_i0_fu_forward_428532_429265;
  wire out_read_cond_FU_70_i0_fu_forward_428532_429426;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_10_reg_10;
  wire [31:0] out_reg_11_reg_11;
  wire [31:0] out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [31:0] out_reg_14_reg_14;
  wire [31:0] out_reg_15_reg_15;
  wire [31:0] out_reg_16_reg_16;
  wire [31:0] out_reg_17_reg_17;
  wire [31:0] out_reg_18_reg_18;
  wire [31:0] out_reg_19_reg_19;
  wire [31:0] out_reg_1_reg_1;
  wire [31:0] out_reg_20_reg_20;
  wire [31:0] out_reg_21_reg_21;
  wire [31:0] out_reg_22_reg_22;
  wire [31:0] out_reg_23_reg_23;
  wire [31:0] out_reg_24_reg_24;
  wire [31:0] out_reg_25_reg_25;
  wire out_reg_26_reg_26;
  wire [15:0] out_reg_27_reg_27;
  wire [15:0] out_reg_28_reg_28;
  wire [15:0] out_reg_29_reg_29;
  wire [31:0] out_reg_2_reg_2;
  wire [15:0] out_reg_30_reg_30;
  wire [15:0] out_reg_31_reg_31;
  wire [15:0] out_reg_32_reg_32;
  wire [15:0] out_reg_33_reg_33;
  wire [15:0] out_reg_34_reg_34;
  wire [31:0] out_reg_35_reg_35;
  wire [31:0] out_reg_36_reg_36;
  wire [31:0] out_reg_37_reg_37;
  wire [31:0] out_reg_38_reg_38;
  wire [31:0] out_reg_39_reg_39;
  wire [31:0] out_reg_3_reg_3;
  wire [31:0] out_reg_40_reg_40;
  wire [31:0] out_reg_41_reg_41;
  wire [31:0] out_reg_42_reg_42;
  wire [31:0] out_reg_43_reg_43;
  wire [31:0] out_reg_44_reg_44;
  wire [31:0] out_reg_45_reg_45;
  wire [31:0] out_reg_46_reg_46;
  wire [31:0] out_reg_47_reg_47;
  wire [31:0] out_reg_48_reg_48;
  wire [31:0] out_reg_49_reg_49;
  wire [31:0] out_reg_4_reg_4;
  wire [31:0] out_reg_50_reg_50;
  wire [31:0] out_reg_51_reg_51;
  wire [31:0] out_reg_52_reg_52;
  wire [31:0] out_reg_53_reg_53;
  wire [31:0] out_reg_54_reg_54;
  wire out_reg_55_reg_55;
  wire [15:0] out_reg_56_reg_56;
  wire [15:0] out_reg_57_reg_57;
  wire [15:0] out_reg_58_reg_58;
  wire [15:0] out_reg_59_reg_59;
  wire out_reg_5_reg_5;
  wire [15:0] out_reg_60_reg_60;
  wire [15:0] out_reg_61_reg_61;
  wire [15:0] out_reg_62_reg_62;
  wire [15:0] out_reg_63_reg_63;
  wire [31:0] out_reg_64_reg_64;
  wire [31:0] out_reg_65_reg_65;
  wire [31:0] out_reg_66_reg_66;
  wire out_reg_67_reg_67;
  wire [31:0] out_reg_68_reg_68;
  wire [31:0] out_reg_69_reg_69;
  wire [15:0] out_reg_6_reg_6;
  wire [31:0] out_reg_70_reg_70;
  wire [31:0] out_reg_71_reg_71;
  wire [31:0] out_reg_72_reg_72;
  wire [31:0] out_reg_73_reg_73;
  wire [31:0] out_reg_74_reg_74;
  wire [31:0] out_reg_75_reg_75;
  wire [31:0] out_reg_76_reg_76;
  wire [31:0] out_reg_77_reg_77;
  wire [31:0] out_reg_78_reg_78;
  wire [31:0] out_reg_79_reg_79;
  wire [31:0] out_reg_7_reg_7;
  wire [31:0] out_reg_80_reg_80;
  wire [31:0] out_reg_81_reg_81;
  wire [31:0] out_reg_82_reg_82;
  wire [31:0] out_reg_83_reg_83;
  wire [31:0] out_reg_84_reg_84;
  wire [31:0] out_reg_85_reg_85;
  wire [31:0] out_reg_86_reg_86;
  wire [31:0] out_reg_87_reg_87;
  wire [31:0] out_reg_88_reg_88;
  wire [31:0] out_reg_89_reg_89;
  wire [31:0] out_reg_8_reg_8;
  wire [31:0] out_reg_90_reg_90;
  wire out_reg_91_reg_91;
  wire [31:0] out_reg_9_reg_9;
  wire [25:0] out_ui_bit_and_expr_FU_32_0_32_118_i0_fu_forward_428532_428602;
  wire [25:0] out_ui_bit_and_expr_FU_32_0_32_118_i1_fu_forward_428532_429068;
  wire [25:0] out_ui_bit_and_expr_FU_32_0_32_118_i2_fu_forward_428532_429303;
  wire [25:0] out_ui_bit_and_expr_FU_32_0_32_118_i3_fu_forward_428532_429444;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_119_i0_fu_forward_428532_428633;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_119_i1_fu_forward_428532_429215;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_119_i2_fu_forward_428532_429473;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_120_i0_fu_forward_428532_428639;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_120_i1_fu_forward_428532_429222;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_120_i2_fu_forward_428532_429479;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_121_i0_fu_forward_428532_428645;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_121_i1_fu_forward_428532_429229;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_121_i2_fu_forward_428532_429485;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_122_i0_fu_forward_428532_428651;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_122_i1_fu_forward_428532_429236;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_122_i2_fu_forward_428532_429491;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_123_i0_fu_forward_428532_428657;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_123_i1_fu_forward_428532_429243;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_123_i2_fu_forward_428532_429497;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_124_i0_fu_forward_428532_428663;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_124_i1_fu_forward_428532_429250;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_124_i2_fu_forward_428532_429503;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_125_i0_fu_forward_428532_428669;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_125_i1_fu_forward_428532_429257;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_125_i2_fu_forward_428532_429509;
  wire out_ui_eq_expr_FU_32_0_32_126_i0_fu_forward_428532_429889;
  wire out_ui_eq_expr_FU_32_0_32_126_i1_fu_forward_428532_429990;
  wire out_ui_eq_expr_FU_32_0_32_126_i2_fu_forward_428532_430068;
  wire out_ui_eq_expr_FU_32_0_32_126_i3_fu_forward_428532_430151;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i0_fu_forward_428532_429885;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i10_fu_forward_428532_430036;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i11_fu_forward_428532_430040;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i12_fu_forward_428532_430044;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i13_fu_forward_428532_430048;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i14_fu_forward_428532_430052;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i15_fu_forward_428532_430056;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i16_fu_forward_428532_430060;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i17_fu_forward_428532_430064;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i18_fu_forward_428532_430093;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i19_fu_forward_428532_430102;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i1_fu_forward_428532_429902;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i20_fu_forward_428532_430109;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i21_fu_forward_428532_430116;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i22_fu_forward_428532_430123;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i23_fu_forward_428532_430130;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i24_fu_forward_428532_430137;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i25_fu_forward_428532_430144;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i2_fu_forward_428532_429914;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i3_fu_forward_428532_429926;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i4_fu_forward_428532_429938;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i5_fu_forward_428532_429950;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i6_fu_forward_428532_429962;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i7_fu_forward_428532_429974;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i8_fu_forward_428532_429986;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_128_i9_fu_forward_428532_430034;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_129_i0_fu_forward_428532_430282;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_129_i1_fu_forward_428532_430289;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_129_i2_fu_forward_428532_430296;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_129_i3_fu_forward_428532_430303;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i0_fu_forward_428532_429211;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i1_fu_forward_428532_429218;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i2_fu_forward_428532_429225;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i3_fu_forward_428532_429232;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i4_fu_forward_428532_429239;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i5_fu_forward_428532_429246;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i6_fu_forward_428532_429253;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_130_i7_fu_forward_428532_429260;
  wire out_ui_ne_expr_FU_32_0_32_131_i0_fu_forward_428532_430090;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_132_i0_fu_forward_428532_428554;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_132_i1_fu_forward_428532_428675;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_132_i2_fu_forward_428532_429263;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_132_i3_fu_forward_428532_429424;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_132_i4_fu_forward_428532_429515;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_133_i0_fu_forward_428532_428606;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_133_i1_fu_forward_428532_429071;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_133_i2_fu_forward_428532_429306;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_133_i3_fu_forward_428532_429447;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i0_fu_forward_428532_429471;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i1_fu_forward_428532_429477;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i2_fu_forward_428532_429483;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i3_fu_forward_428532_429489;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i4_fu_forward_428532_429495;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i5_fu_forward_428532_429501;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i6_fu_forward_428532_429507;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_134_i7_fu_forward_428532_429513;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_135_i0_fu_forward_428532_429577;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_136_i0_fu_forward_428532_429593;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_137_i0_fu_forward_428532_429610;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_138_i0_fu_forward_428532_429627;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_139_i0_fu_forward_428532_429644;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_140_i0_fu_forward_428532_429661;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_141_i0_fu_forward_428532_429678;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i0_fu_forward_428532_428549;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i10_fu_forward_428532_428652;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i11_fu_forward_428532_428655;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i12_fu_forward_428532_428658;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i13_fu_forward_428532_428661;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i14_fu_forward_428532_428664;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i15_fu_forward_428532_428667;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i16_fu_forward_428532_428670;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i17_fu_forward_428532_428673;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i18_fu_forward_428532_429206;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i19_fu_forward_428532_429209;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i1_fu_forward_428532_428552;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i20_fu_forward_428532_429212;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i21_fu_forward_428532_429216;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i22_fu_forward_428532_429219;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i23_fu_forward_428532_429223;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i24_fu_forward_428532_429226;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i25_fu_forward_428532_429230;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i26_fu_forward_428532_429233;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i27_fu_forward_428532_429237;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i28_fu_forward_428532_429240;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i29_fu_forward_428532_429244;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i2_fu_forward_428532_428628;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i30_fu_forward_428532_429247;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i31_fu_forward_428532_429251;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i32_fu_forward_428532_429254;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i33_fu_forward_428532_429258;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i34_fu_forward_428532_429261;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i35_fu_forward_428532_429422;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i36_fu_forward_428532_429468;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i37_fu_forward_428532_429474;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i38_fu_forward_428532_429480;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i39_fu_forward_428532_429486;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i3_fu_forward_428532_428631;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i40_fu_forward_428532_429492;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i41_fu_forward_428532_429498;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i42_fu_forward_428532_429504;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i43_fu_forward_428532_429510;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i4_fu_forward_428532_428634;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i5_fu_forward_428532_428637;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i6_fu_forward_428532_428640;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i7_fu_forward_428532_428643;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i8_fu_forward_428532_428646;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_142_i9_fu_forward_428532_428649;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_143_i0_fu_forward_428532_430277;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_143_i1_fu_forward_428532_430285;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_143_i2_fu_forward_428532_430292;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_143_i3_fu_forward_428532_430299;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [15:0] out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2;
  wire [15:0] out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3;
  wire [15:0] out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4;
  wire [15:0] out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5;
  wire [15:0] out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6;
  wire [15:0] out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7;
  wire [15:0] out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8;
  wire [15:0] out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9;
  wire [7:0] out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10;
  wire [31:0] out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11;
  wire [15:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13;
  wire [31:0] out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14;
  wire [31:0] out_uu_conv_conn_obj_22_UUdata_converter_FU_uu_conv_15;
  wire [31:0] out_uu_conv_conn_obj_23_UUdata_converter_FU_uu_conv_16;
  wire [31:0] out_uu_conv_conn_obj_24_UUdata_converter_FU_uu_conv_17;
  wire [31:0] out_uu_conv_conn_obj_25_UUdata_converter_FU_uu_conv_18;
  wire [31:0] out_uu_conv_conn_obj_26_UUdata_converter_FU_uu_conv_19;
  wire [15:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12;
  wire [15:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20;
  wire [15:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21;
  wire [15:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22;
  wire [15:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23;
  wire [15:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24;
  wire [15:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25;
  wire [15:0] out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26;
  wire s___internal_free_144_i00;
  wire s___internal_malloc_145_i01;
  wire s_done___internal_free_144_i0;
  wire s_done___internal_malloc_145_i0;
  wire [63:0] sig_in_bus_mergerMout_Wdata_ram0_0;
  wire [63:0] sig_in_bus_mergerMout_Wdata_ram0_1;
  wire [63:0] sig_in_bus_mergerMout_Wdata_ram0_2;
  wire [63:0] sig_in_bus_mergerMout_addr_ram1_0;
  wire [63:0] sig_in_bus_mergerMout_addr_ram1_1;
  wire [63:0] sig_in_bus_mergerMout_addr_ram1_2;
  wire [11:0] sig_in_bus_mergerMout_data_ram_size2_0;
  wire [11:0] sig_in_bus_mergerMout_data_ram_size2_1;
  wire [11:0] sig_in_bus_mergerMout_data_ram_size2_2;
  wire [1:0] sig_in_bus_mergerMout_oe_ram3_0;
  wire [1:0] sig_in_bus_mergerMout_oe_ram3_1;
  wire [1:0] sig_in_bus_mergerMout_oe_ram3_2;
  wire [1:0] sig_in_bus_mergerMout_we_ram4_0;
  wire [1:0] sig_in_bus_mergerMout_we_ram4_1;
  wire [1:0] sig_in_bus_mergerMout_we_ram4_2;
  wire [1:0] sig_in_bus_mergerSout_DataRdy5_0;
  wire [1:0] sig_in_bus_mergerSout_DataRdy5_1;
  wire [63:0] sig_in_bus_mergerSout_Rdata_ram6_0;
  wire [63:0] sig_in_bus_mergerSout_Rdata_ram6_1;
  wire [63:0] sig_in_bus_mergerproxy_in17_0;
  wire [63:0] sig_in_bus_mergerproxy_in17_1;
  wire [63:0] sig_in_bus_mergerproxy_in2r8_0;
  wire [63:0] sig_in_bus_mergerproxy_in2r8_1;
  wire [63:0] sig_in_bus_mergerproxy_in2w9_0;
  wire [63:0] sig_in_bus_mergerproxy_in2w9_1;
  wire [11:0] sig_in_bus_mergerproxy_in3r10_0;
  wire [11:0] sig_in_bus_mergerproxy_in3r10_1;
  wire [11:0] sig_in_bus_mergerproxy_in3w11_0;
  wire [11:0] sig_in_bus_mergerproxy_in3w11_1;
  wire [1:0] sig_in_bus_mergerproxy_in4r12_0;
  wire [1:0] sig_in_bus_mergerproxy_in4r12_1;
  wire [1:0] sig_in_bus_mergerproxy_in4w13_0;
  wire [1:0] sig_in_bus_mergerproxy_in4w13_1;
  wire [1:0] sig_in_bus_mergerproxy_sel_LOAD14_0;
  wire [1:0] sig_in_bus_mergerproxy_sel_LOAD14_1;
  wire [1:0] sig_in_bus_mergerproxy_sel_STORE15_0;
  wire [1:0] sig_in_bus_mergerproxy_sel_STORE15_1;
  wire [63:0] sig_in_vector_bus_mergerMout_Wdata_ram0_0;
  wire [63:0] sig_in_vector_bus_mergerMout_Wdata_ram0_1;
  wire [63:0] sig_in_vector_bus_mergerMout_Wdata_ram0_2;
  wire [63:0] sig_in_vector_bus_mergerMout_addr_ram1_0;
  wire [63:0] sig_in_vector_bus_mergerMout_addr_ram1_1;
  wire [63:0] sig_in_vector_bus_mergerMout_addr_ram1_2;
  wire [11:0] sig_in_vector_bus_mergerMout_data_ram_size2_0;
  wire [11:0] sig_in_vector_bus_mergerMout_data_ram_size2_1;
  wire [11:0] sig_in_vector_bus_mergerMout_data_ram_size2_2;
  wire [1:0] sig_in_vector_bus_mergerMout_oe_ram3_0;
  wire [1:0] sig_in_vector_bus_mergerMout_oe_ram3_1;
  wire [1:0] sig_in_vector_bus_mergerMout_oe_ram3_2;
  wire [1:0] sig_in_vector_bus_mergerMout_we_ram4_0;
  wire [1:0] sig_in_vector_bus_mergerMout_we_ram4_1;
  wire [1:0] sig_in_vector_bus_mergerMout_we_ram4_2;
  wire [1:0] sig_in_vector_bus_mergerSout_DataRdy5_0;
  wire [1:0] sig_in_vector_bus_mergerSout_DataRdy5_1;
  wire [63:0] sig_in_vector_bus_mergerSout_Rdata_ram6_0;
  wire [63:0] sig_in_vector_bus_mergerSout_Rdata_ram6_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in17_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in17_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2r8_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2r8_1;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2w9_0;
  wire [63:0] sig_in_vector_bus_mergerproxy_in2w9_1;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3r10_0;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3r10_1;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3w11_0;
  wire [11:0] sig_in_vector_bus_mergerproxy_in3w11_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4r12_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4r12_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4w13_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_in4w13_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_LOAD14_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_LOAD14_1;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_STORE15_0;
  wire [1:0] sig_in_vector_bus_mergerproxy_sel_STORE15_1;
  wire [63:0] sig_out_bus_mergerMout_Wdata_ram0_;
  wire [63:0] sig_out_bus_mergerMout_addr_ram1_;
  wire [11:0] sig_out_bus_mergerMout_data_ram_size2_;
  wire [1:0] sig_out_bus_mergerMout_oe_ram3_;
  wire [1:0] sig_out_bus_mergerMout_we_ram4_;
  wire [1:0] sig_out_bus_mergerSout_DataRdy5_;
  wire [63:0] sig_out_bus_mergerSout_Rdata_ram6_;
  wire [63:0] sig_out_bus_mergerproxy_in17_;
  wire [63:0] sig_out_bus_mergerproxy_in2r8_;
  wire [63:0] sig_out_bus_mergerproxy_in2w9_;
  wire [11:0] sig_out_bus_mergerproxy_in3r10_;
  wire [11:0] sig_out_bus_mergerproxy_in3w11_;
  wire [1:0] sig_out_bus_mergerproxy_in4r12_;
  wire [1:0] sig_out_bus_mergerproxy_in4w13_;
  wire [1:0] sig_out_bus_mergerproxy_sel_LOAD14_;
  wire [1:0] sig_out_bus_mergerproxy_sel_STORE15_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in116_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in121_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in126_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in17_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in217_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in222_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in2r27_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in2r8_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in2w28_;
  wire [63:0] sig_out_vector_bus_mergerproxy_in2w9_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in318_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in323_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in3r10_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in3r29_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in3w11_;
  wire [11:0] sig_out_vector_bus_mergerproxy_in3w30_;
  wire [1:0] sig_out_vector_bus_mergerproxy_in4r12_;
  wire [1:0] sig_out_vector_bus_mergerproxy_in4r31_;
  wire [1:0] sig_out_vector_bus_mergerproxy_in4w13_;
  wire [1:0] sig_out_vector_bus_mergerproxy_in4w32_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_LOAD14_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_LOAD19_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_LOAD24_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_LOAD33_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_STORE15_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_STORE20_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_STORE25_;
  wire [1:0] sig_out_vector_bus_mergerproxy_sel_STORE34_;
  
  BMEMORY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(16),
    .PORTSIZE_out1(2),
    .BITSIZE_Min_oe_ram(1),
    .PORTSIZE_Min_oe_ram(2),
    .BITSIZE_Min_we_ram(1),
    .PORTSIZE_Min_we_ram(2),
    .BITSIZE_Mout_oe_ram(1),
    .PORTSIZE_Mout_oe_ram(2),
    .BITSIZE_Mout_we_ram(1),
    .PORTSIZE_Mout_we_ram(2),
    .BITSIZE_M_DataRdy(1),
    .PORTSIZE_M_DataRdy(2),
    .BITSIZE_Min_addr_ram(32),
    .PORTSIZE_Min_addr_ram(2),
    .BITSIZE_Mout_addr_ram(32),
    .PORTSIZE_Mout_addr_ram(2),
    .BITSIZE_M_Rdata_ram(32),
    .PORTSIZE_M_Rdata_ram(2),
    .BITSIZE_Min_Wdata_ram(32),
    .PORTSIZE_Min_Wdata_ram(2),
    .BITSIZE_Mout_Wdata_ram(32),
    .PORTSIZE_Mout_Wdata_ram(2),
    .BITSIZE_Min_data_ram_size(6),
    .PORTSIZE_Min_data_ram_size(2),
    .BITSIZE_Mout_data_ram_size(6),
    .PORTSIZE_Mout_data_ram_size(2)) BMEMORY_CTRLN_117_i0 (.out1({out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0,
      out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0}),
    .Mout_oe_ram(sig_in_vector_bus_mergerMout_oe_ram3_0),
    .Mout_we_ram(sig_in_vector_bus_mergerMout_we_ram4_0),
    .Mout_addr_ram(sig_in_vector_bus_mergerMout_addr_ram1_0),
    .Mout_Wdata_ram(sig_in_vector_bus_mergerMout_Wdata_ram0_0),
    .Mout_data_ram_size(sig_in_vector_bus_mergerMout_data_ram_size2_0),
    .clock(clock),
    .in1({out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1,
      out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1}),
    .in2({out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1,
      out_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0}),
    .in3({out_conv_out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0_7_6,
      out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1_7_6}),
    .in4({out_const_5,
      out_const_5}),
    .sel_LOAD({fuselector_BMEMORY_CTRLN_117_i1_LOAD,
      fuselector_BMEMORY_CTRLN_117_i0_LOAD}),
    .sel_STORE({fuselector_BMEMORY_CTRLN_117_i1_STORE,
      fuselector_BMEMORY_CTRLN_117_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_101___internal_free_144_i0_0_0_0 (.out1(out_MUX_101___internal_free_144_i0_0_0_0),
    .sel(selector_MUX_101___internal_free_144_i0_0_0_0),
    .in1(out_reg_7_reg_7),
    .in2(out_reg_35_reg_35));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_101___internal_free_144_i0_0_0_1 (.out1(out_MUX_101___internal_free_144_i0_0_0_1),
    .sel(selector_MUX_101___internal_free_144_i0_0_0_1),
    .in1(out_reg_0_reg_0),
    .in2(out_MUX_101___internal_free_144_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_102___internal_malloc_145_i0_0_0_0 (.out1(out_MUX_102___internal_malloc_145_i0_0_0_0),
    .sel(selector_MUX_102___internal_malloc_145_i0_0_0_0),
    .in1(out_conv_out_const_12_11_32),
    .in2(out_conv_out_const_19_7_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_102___internal_malloc_145_i0_0_0_1 (.out1(out_MUX_102___internal_malloc_145_i0_0_0_1),
    .sel(selector_MUX_102___internal_malloc_145_i0_0_0_1),
    .in1(out_conv_out_const_20_8_32),
    .in2(out_MUX_102___internal_malloc_145_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_122_reg_2_0_0_0 (.out1(out_MUX_122_reg_2_0_0_0),
    .sel(selector_MUX_122_reg_2_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i0_fu_forward_428532_428554),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_140_reg_36_0_0_0 (.out1(out_MUX_140_reg_36_0_0_0),
    .sel(selector_MUX_140_reg_36_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i2_fu_forward_428532_429263),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_172_reg_65_0_0_0 (.out1(out_MUX_172_reg_65_0_0_0),
    .sel(selector_MUX_172_reg_65_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i3_fu_forward_428532_429424),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_175_reg_68_0_0_0 (.out1(out_MUX_175_reg_68_0_0_0),
    .sel(selector_MUX_175_reg_68_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i7_fu_forward_428532_429513),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_176_reg_69_0_0_0 (.out1(out_MUX_176_reg_69_0_0_0),
    .sel(selector_MUX_176_reg_69_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i6_fu_forward_428532_429507),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_178_reg_70_0_0_0 (.out1(out_MUX_178_reg_70_0_0_0),
    .sel(selector_MUX_178_reg_70_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i5_fu_forward_428532_429501),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_179_reg_71_0_0_0 (.out1(out_MUX_179_reg_71_0_0_0),
    .sel(selector_MUX_179_reg_71_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i4_fu_forward_428532_429495),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_180_reg_72_0_0_0 (.out1(out_MUX_180_reg_72_0_0_0),
    .sel(selector_MUX_180_reg_72_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i3_fu_forward_428532_429489),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_181_reg_73_0_0_0 (.out1(out_MUX_181_reg_73_0_0_0),
    .sel(selector_MUX_181_reg_73_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i2_fu_forward_428532_429483),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_182_reg_74_0_0_0 (.out1(out_MUX_182_reg_74_0_0_0),
    .sel(selector_MUX_182_reg_74_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i1_fu_forward_428532_429477),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_183_reg_75_0_0_0 (.out1(out_MUX_183_reg_75_0_0_0),
    .sel(selector_MUX_183_reg_75_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_134_i0_fu_forward_428532_429471),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_184_reg_76_0_0_0 (.out1(out_MUX_184_reg_76_0_0_0),
    .sel(selector_MUX_184_reg_76_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i4_fu_forward_428532_429515),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_188_reg_8_0_0_0 (.out1(out_MUX_188_reg_8_0_0_0),
    .sel(selector_MUX_188_reg_8_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i1_fu_forward_428532_428675),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_0 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_1 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1),
    .in1(out_conv_out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_2 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2),
    .in1(out_conv_out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10_8_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_3 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3),
    .in1(out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_16_32),
    .in2(out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_4 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4),
    .in1(out_uu_conv_conn_obj_23_UUdata_converter_FU_uu_conv_16),
    .in2(out_uu_conv_conn_obj_24_UUdata_converter_FU_uu_conv_17));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_5 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5),
    .in1(out_conv_out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_0_6 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6),
    .in1(out_conv_out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25_16_32),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_1_0 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0),
    .in1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_1_1 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1),
    .in1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_1_2 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2),
    .in1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0),
    .in1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 (.out1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1),
    .sel(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1),
    .in1(out_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2),
    .in2(out_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_0 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0),
    .in1(out_reg_89_reg_89),
    .in2(out_reg_87_reg_87));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_1 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1),
    .in1(out_reg_85_reg_85),
    .in2(out_reg_81_reg_81));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_2 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2),
    .in1(out_reg_80_reg_80),
    .in2(out_reg_77_reg_77));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_3 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3),
    .in1(out_reg_52_reg_52),
    .in2(out_reg_50_reg_50));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_4 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4),
    .in1(out_reg_46_reg_46),
    .in2(out_reg_44_reg_44));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_5 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5),
    .in1(out_reg_40_reg_40),
    .in2(out_reg_38_reg_38));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_6 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6),
    .in1(out_reg_23_reg_23),
    .in2(out_reg_19_reg_19));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_7 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7),
    .in1(out_reg_15_reg_15),
    .in2(out_reg_11_reg_11));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_8 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i0_fu_forward_428532_428549),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_142_i35_fu_forward_428532_429422));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_0_9 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i36_fu_forward_428532_429468),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_1_0 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_1_1 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_1_3 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_1_4 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 (.out1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0),
    .sel(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0),
    .in1(out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0),
    .in2(out_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_26_BMEMORY_CTRLN_117_i0_2_0_0 (.out1(out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0),
    .sel(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0),
    .in1(out_conv_out_const_2_5_6),
    .in2(out_const_3));
  MUX_GATE #(.BITSIZE_in1(7),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) MUX_26_BMEMORY_CTRLN_117_i0_2_0_1 (.out1(out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1),
    .sel(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1),
    .in1(out_const_4),
    .in2(out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0_6_7));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_0 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_1 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1),
    .in1(out_conv_out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_2 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2),
    .in1(out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11),
    .in2(out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_3 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3),
    .in1(out_uu_conv_conn_obj_22_UUdata_converter_FU_uu_conv_15),
    .in2(out_uu_conv_conn_obj_25_UUdata_converter_FU_uu_conv_18));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_4 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4),
    .in1(out_uu_conv_conn_obj_26_UUdata_converter_FU_uu_conv_19),
    .in2(out_conv_out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_5 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5),
    .in1(out_conv_out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22_16_32),
    .in2(out_conv_out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24_16_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_0_6 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6),
    .in1(out_conv_out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26_16_32),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_1_0 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0),
    .in1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_1_1 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1),
    .in1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_1_2 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2),
    .in1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0),
    .in1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 (.out1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1),
    .sel(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1),
    .in1(out_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2),
    .in2(out_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_0 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0),
    .in1(out_reg_90_reg_90),
    .in2(out_reg_88_reg_88));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_1 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1),
    .in1(out_reg_86_reg_86),
    .in2(out_reg_84_reg_84));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_10 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10),
    .in1(out_reg_39_reg_39),
    .in2(out_reg_25_reg_25));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_11 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11),
    .in1(out_reg_21_reg_21),
    .in2(out_reg_17_reg_17));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_12 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12),
    .in1(out_reg_13_reg_13),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_2 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2),
    .in1(out_reg_83_reg_83),
    .in2(out_reg_82_reg_82));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_3 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3),
    .in1(out_reg_79_reg_79),
    .in2(out_reg_78_reg_78));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_4 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4),
    .in1(out_reg_66_reg_66),
    .in2(out_reg_54_reg_54));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_5 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5),
    .in1(out_reg_53_reg_53),
    .in2(out_reg_51_reg_51));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_6 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6),
    .in1(out_reg_49_reg_49),
    .in2(out_reg_48_reg_48));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_7 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7),
    .in1(out_reg_47_reg_47),
    .in2(out_reg_45_reg_45));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_8 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8),
    .in1(out_reg_43_reg_43),
    .in2(out_reg_42_reg_42));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_0_9 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9),
    .in1(out_reg_41_reg_41),
    .in2(out_reg_4_reg_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_0 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_1 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_2 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_3 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_4 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_1_5 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 (.out1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1),
    .sel(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1),
    .in1(out_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2),
    .in2(out_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0));
  MUX_GATE #(.BITSIZE_in1(7),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 (.out1(out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0),
    .sel(selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0),
    .in1(out_conv_out_const_3_6_7),
    .in2(out_const_4));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_32));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_6_reg_6));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) UUdata_converter_FU_uu_conv_10 (.out1(out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_11 (.out1(out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11),
    .in1(out_reg_75_reg_75));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_12 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12),
    .in1(out_reg_27_reg_27));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_13 (.out1(out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13),
    .in1(out_reg_74_reg_74));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_14 (.out1(out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14),
    .in1(out_reg_73_reg_73));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_15 (.out1(out_uu_conv_conn_obj_22_UUdata_converter_FU_uu_conv_15),
    .in1(out_reg_72_reg_72));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_16 (.out1(out_uu_conv_conn_obj_23_UUdata_converter_FU_uu_conv_16),
    .in1(out_reg_71_reg_71));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_17 (.out1(out_uu_conv_conn_obj_24_UUdata_converter_FU_uu_conv_17),
    .in1(out_reg_70_reg_70));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_18 (.out1(out_uu_conv_conn_obj_25_UUdata_converter_FU_uu_conv_18),
    .in1(out_reg_69_reg_69));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_19 (.out1(out_uu_conv_conn_obj_26_UUdata_converter_FU_uu_conv_19),
    .in1(out_reg_68_reg_68));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_56_reg_56));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_20 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20),
    .in1(out_reg_28_reg_28));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_21 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21),
    .in1(out_reg_29_reg_29));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_22 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22),
    .in1(out_reg_30_reg_30));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_23 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23),
    .in1(out_reg_31_reg_31));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_24 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24),
    .in1(out_reg_32_reg_32));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_25 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25),
    .in1(out_reg_33_reg_33));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_26 (.out1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26),
    .in1(out_reg_34_reg_34));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3),
    .in1(out_reg_57_reg_57));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_58_reg_58));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_59_reg_59));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6),
    .in1(out_reg_60_reg_60));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7),
    .in1(out_reg_61_reg_61));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8),
    .in1(out_reg_62_reg_62));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) UUdata_converter_FU_uu_conv_9 (.out1(out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9),
    .in1(out_reg_63_reg_63));
  __internal_free #(.MEM_var_394369_428532(MEM_var_394369_428532)) __internal_free_144_i0 (.done_port(s_done___internal_free_144_i0),
    .proxy_in1_394369(sig_in_vector_bus_mergerproxy_in17_0),
    .proxy_in2r_394369(sig_in_vector_bus_mergerproxy_in2r8_0),
    .proxy_in2w_394369(sig_in_vector_bus_mergerproxy_in2w9_0),
    .proxy_in3r_394369(sig_in_vector_bus_mergerproxy_in3r10_0),
    .proxy_in3w_394369(sig_in_vector_bus_mergerproxy_in3w11_0),
    .proxy_in4r_394369(sig_in_vector_bus_mergerproxy_in4r12_0),
    .proxy_in4w_394369(sig_in_vector_bus_mergerproxy_in4w13_0),
    .proxy_sel_LOAD_394369(sig_in_vector_bus_mergerproxy_sel_LOAD14_0),
    .proxy_sel_STORE_394369(sig_in_vector_bus_mergerproxy_sel_STORE15_0),
    .Mout_oe_ram(sig_in_vector_bus_mergerMout_oe_ram3_1),
    .Mout_we_ram(sig_in_vector_bus_mergerMout_we_ram4_1),
    .Mout_addr_ram(sig_in_vector_bus_mergerMout_addr_ram1_1),
    .Mout_Wdata_ram(sig_in_vector_bus_mergerMout_Wdata_ram0_1),
    .Mout_data_ram_size(sig_in_vector_bus_mergerMout_data_ram_size2_1),
    .clock(clock),
    .reset(reset),
    .start_port(s___internal_free_144_i00),
    .ap(out_MUX_101___internal_free_144_i0_0_0_1),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .proxy_out1_394369(Sproxy_out1_394369),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size));
  __internal_malloc #(.MEM_var_394369_428532(MEM_var_394369_428532),
    .MEM_var_394372_428532(MEM_var_394372_428532),
    .MEM_var_394377_428532(MEM_var_394377_428532),
    .MEM_var_395271_428532(MEM_var_395271_428532)) __internal_malloc_145_i0 (.done_port(s_done___internal_malloc_145_i0),
    .return_port(out___internal_malloc_145_i0___internal_malloc_145_i0),
    .proxy_in1_394369(sig_in_vector_bus_mergerproxy_in17_1),
    .proxy_in2r_394369(sig_in_vector_bus_mergerproxy_in2r8_1),
    .proxy_in2w_394369(sig_in_vector_bus_mergerproxy_in2w9_1),
    .proxy_in3r_394369(sig_in_vector_bus_mergerproxy_in3r10_1),
    .proxy_in3w_394369(sig_in_vector_bus_mergerproxy_in3w11_1),
    .proxy_in4r_394369(sig_in_vector_bus_mergerproxy_in4r12_1),
    .proxy_in4w_394369(sig_in_vector_bus_mergerproxy_in4w13_1),
    .proxy_sel_LOAD_394369(sig_in_vector_bus_mergerproxy_sel_LOAD14_1),
    .proxy_sel_STORE_394369(sig_in_vector_bus_mergerproxy_sel_STORE15_1),
    .proxy_in1_394372(sig_out_vector_bus_mergerproxy_in116_),
    .proxy_in2_394372(sig_out_vector_bus_mergerproxy_in217_),
    .proxy_in3_394372(sig_out_vector_bus_mergerproxy_in318_),
    .proxy_sel_LOAD_394372(sig_out_vector_bus_mergerproxy_sel_LOAD19_),
    .proxy_sel_STORE_394372(sig_out_vector_bus_mergerproxy_sel_STORE20_),
    .proxy_in1_394377(sig_out_vector_bus_mergerproxy_in121_),
    .proxy_in2_394377(sig_out_vector_bus_mergerproxy_in222_),
    .proxy_in3_394377(sig_out_vector_bus_mergerproxy_in323_),
    .proxy_sel_LOAD_394377(sig_out_vector_bus_mergerproxy_sel_LOAD24_),
    .proxy_sel_STORE_394377(sig_out_vector_bus_mergerproxy_sel_STORE25_),
    .proxy_in1_395271(sig_out_vector_bus_mergerproxy_in126_),
    .proxy_in2r_395271(sig_out_vector_bus_mergerproxy_in2r27_),
    .proxy_in2w_395271(sig_out_vector_bus_mergerproxy_in2w28_),
    .proxy_in3r_395271(sig_out_vector_bus_mergerproxy_in3r29_),
    .proxy_in3w_395271(sig_out_vector_bus_mergerproxy_in3w30_),
    .proxy_in4r_395271(sig_out_vector_bus_mergerproxy_in4r31_),
    .proxy_in4w_395271(sig_out_vector_bus_mergerproxy_in4w32_),
    .proxy_sel_LOAD_395271(sig_out_vector_bus_mergerproxy_sel_LOAD33_),
    .proxy_sel_STORE_395271(sig_out_vector_bus_mergerproxy_sel_STORE34_),
    .Mout_oe_ram(sig_in_vector_bus_mergerMout_oe_ram3_2),
    .Mout_we_ram(sig_in_vector_bus_mergerMout_we_ram4_2),
    .Mout_addr_ram(sig_in_vector_bus_mergerMout_addr_ram1_2),
    .Mout_Wdata_ram(sig_in_vector_bus_mergerMout_Wdata_ram0_2),
    .Mout_data_ram_size(sig_in_vector_bus_mergerMout_data_ram_size2_2),
    .clock(clock),
    .reset(reset),
    .start_port(s___internal_malloc_145_i01),
    .nbytes(out_MUX_102___internal_malloc_145_i0_0_0_1),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .proxy_out1_394369(Sproxy_out1_394369),
    .proxy_out1_394372(Sproxy_out1_394372),
    .proxy_out1_394377(Sproxy_out1_394377),
    .proxy_out1_395271(Sproxy_out1_395271),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_394369.mem"),
    .n_elements(1),
    .data_size(32),
    .address_space_begin(MEM_var_394369_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_394369_0 (.out1({null_out_signal_array_394369_0_out1_1,
      null_out_signal_array_394369_0_out1_0}),
    .Sout_Rdata_ram({null_out_signal_array_394369_0_Sout_Rdata_ram_1,
      null_out_signal_array_394369_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_394369_0_Sout_DataRdy_1,
      null_out_signal_array_394369_0_Sout_DataRdy_0}),
    .proxy_out1(Sproxy_out1_394369),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({6'b000000,
      6'b000000}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({1'b0,
      1'b0}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      1'b0}),
    .sel_STORE({1'b0,
      1'b0}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1(sig_out_vector_bus_mergerproxy_in17_),
    .proxy_in2r(sig_out_vector_bus_mergerproxy_in2r8_),
    .proxy_in2w(sig_out_vector_bus_mergerproxy_in2w9_),
    .proxy_in3r(sig_out_vector_bus_mergerproxy_in3r10_),
    .proxy_in3w(sig_out_vector_bus_mergerproxy_in3w11_),
    .proxy_in4r(sig_out_vector_bus_mergerproxy_in4r12_),
    .proxy_in4w(sig_out_vector_bus_mergerproxy_in4w13_),
    .proxy_sel_LOAD(sig_out_vector_bus_mergerproxy_sel_LOAD14_),
    .proxy_sel_STORE(sig_out_vector_bus_mergerproxy_sel_STORE15_));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_394372.mem"),
    .MEMORY_INIT_file_b("0_array_ref_394372.mem"),
    .n_elements(2),
    .data_size(32),
    .address_space_begin(MEM_var_394372_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(16),
    .PRIVATE_MEMORY(0),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(6),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_394372_0 (.out1({null_out_signal_array_394372_0_out1_1,
      null_out_signal_array_394372_0_out1_0}),
    .Sout_Rdata_ram(sig_in_vector_bus_mergerSout_Rdata_ram6_0),
    .Sout_DataRdy(sig_in_vector_bus_mergerSout_DataRdy5_0),
    .proxy_out1(Sproxy_out1_394372),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3({6'b000000,
      6'b000000}),
    .in4({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      1'b0}),
    .sel_STORE({1'b0,
      1'b0}),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .S_data_ram_size(S_data_ram_size),
    .Sin_DataRdy(Sin_DataRdy),
    .proxy_in1(sig_out_vector_bus_mergerproxy_in116_),
    .proxy_in2(sig_out_vector_bus_mergerproxy_in217_),
    .proxy_in3(sig_out_vector_bus_mergerproxy_in318_),
    .proxy_sel_LOAD(sig_out_vector_bus_mergerproxy_sel_LOAD19_),
    .proxy_sel_STORE(sig_out_vector_bus_mergerproxy_sel_STORE20_));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(8),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_394377.mem"),
    .MEMORY_INIT_file_b("0_array_ref_394377.mem"),
    .n_elements(393216),
    .data_size(8),
    .address_space_begin(MEM_var_394377_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(16),
    .PRIVATE_MEMORY(0),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(6),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_394377_0 (.out1({null_out_signal_array_394377_0_out1_1,
      null_out_signal_array_394377_0_out1_0}),
    .Sout_Rdata_ram(sig_in_vector_bus_mergerSout_Rdata_ram6_1),
    .Sout_DataRdy(sig_in_vector_bus_mergerSout_DataRdy5_1),
    .proxy_out1(Sproxy_out1_394377),
    .clock(clock),
    .reset(reset),
    .in1({8'b00000000,
      8'b00000000}),
    .in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3({6'b000000,
      6'b000000}),
    .in4({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      1'b0}),
    .sel_STORE({1'b0,
      1'b0}),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .S_data_ram_size(S_data_ram_size),
    .Sin_DataRdy(Sin_DataRdy),
    .proxy_in1(sig_out_vector_bus_mergerproxy_in121_),
    .proxy_in2(sig_out_vector_bus_mergerproxy_in222_),
    .proxy_in3(sig_out_vector_bus_mergerproxy_in323_),
    .proxy_sel_LOAD(sig_out_vector_bus_mergerproxy_sel_LOAD24_),
    .proxy_sel_STORE(sig_out_vector_bus_mergerproxy_sel_STORE25_));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_395271.mem"),
    .n_elements(1),
    .data_size(32),
    .address_space_begin(MEM_var_395271_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_395271_0 (.out1({null_out_signal_array_395271_0_out1_1,
      null_out_signal_array_395271_0_out1_0}),
    .Sout_Rdata_ram({null_out_signal_array_395271_0_Sout_Rdata_ram_1,
      null_out_signal_array_395271_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_395271_0_Sout_DataRdy_1,
      null_out_signal_array_395271_0_Sout_DataRdy_0}),
    .proxy_out1(Sproxy_out1_395271),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({6'b000000,
      6'b000000}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({1'b0,
      1'b0}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      1'b0}),
    .sel_STORE({1'b0,
      1'b0}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1(sig_out_vector_bus_mergerproxy_in126_),
    .proxy_in2r(sig_out_vector_bus_mergerproxy_in2r27_),
    .proxy_in2w(sig_out_vector_bus_mergerproxy_in2w28_),
    .proxy_in3r(sig_out_vector_bus_mergerproxy_in3r29_),
    .proxy_in3w(sig_out_vector_bus_mergerproxy_in3w30_),
    .proxy_in4r(sig_out_vector_bus_mergerproxy_in4r31_),
    .proxy_in4w(sig_out_vector_bus_mergerproxy_in4w32_),
    .proxy_sel_LOAD(sig_out_vector_bus_mergerproxy_sel_LOAD33_),
    .proxy_sel_STORE(sig_out_vector_bus_mergerproxy_sel_STORE34_));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(8),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_428696.mem"),
    .n_elements(512),
    .data_size(8),
    .address_space_begin(MEM_var_428696_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(8),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_428696_0 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_array_428696_0,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_428696_0}),
    .Sout_Rdata_ram({null_out_signal_array_428696_0_Sout_Rdata_ram_1,
      null_out_signal_array_428696_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428696_0_Sout_DataRdy_1,
      null_out_signal_array_428696_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428696_0_proxy_out1_1,
      null_out_signal_array_428696_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({8'b00000000,
      8'b00000000}),
    .in2r({out_reg_12_reg_12,
      out_reg_10_reg_10}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_conv_out_const_2_5_6,
      out_conv_out_const_2_5_6}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({out_const_5,
      out_const_5}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({6'b000000,
      6'b000000}),
    .proxy_in3w({6'b000000,
      6'b000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(8),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_428696.mem"),
    .n_elements(512),
    .data_size(8),
    .address_space_begin(MEM_var_428696_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(8),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_428696_1 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_array_428696_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_array_428696_1}),
    .Sout_Rdata_ram({null_out_signal_array_428696_1_Sout_Rdata_ram_1,
      null_out_signal_array_428696_1_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428696_1_Sout_DataRdy_1,
      null_out_signal_array_428696_1_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428696_1_proxy_out1_1,
      null_out_signal_array_428696_1_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({8'b00000000,
      8'b00000000}),
    .in2r({out_reg_16_reg_16,
      out_reg_14_reg_14}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_conv_out_const_2_5_6,
      out_conv_out_const_2_5_6}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({out_const_5,
      out_const_5}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({6'b000000,
      6'b000000}),
    .proxy_in3w({6'b000000,
      6'b000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(8),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_428696.mem"),
    .n_elements(512),
    .data_size(8),
    .address_space_begin(MEM_var_428696_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(8),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_428696_2 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_array_428696_2,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_array_428696_2}),
    .Sout_Rdata_ram({null_out_signal_array_428696_2_Sout_Rdata_ram_1,
      null_out_signal_array_428696_2_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428696_2_Sout_DataRdy_1,
      null_out_signal_array_428696_2_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428696_2_proxy_out1_1,
      null_out_signal_array_428696_2_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({8'b00000000,
      8'b00000000}),
    .in2r({out_reg_20_reg_20,
      out_reg_18_reg_18}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_conv_out_const_2_5_6,
      out_conv_out_const_2_5_6}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({out_const_5,
      out_const_5}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({6'b000000,
      6'b000000}),
    .proxy_in3w({6'b000000,
      6'b000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(8),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(2),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(2),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(2),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(2),
    .BITSIZE_out1(8),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_428696.mem"),
    .n_elements(512),
    .data_size(8),
    .address_space_begin(MEM_var_428696_428532),
    .address_space_rangesize(524288),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(8),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(2)) array_428696_3 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_array_428696_3,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_array_428696_3}),
    .Sout_Rdata_ram({null_out_signal_array_428696_3_Sout_Rdata_ram_1,
      null_out_signal_array_428696_3_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428696_3_Sout_DataRdy_1,
      null_out_signal_array_428696_3_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428696_3_proxy_out1_1,
      null_out_signal_array_428696_3_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({8'b00000000,
      8'b00000000}),
    .in2r({out_reg_24_reg_24,
      out_reg_22_reg_22}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_conv_out_const_2_5_6,
      out_conv_out_const_2_5_6}),
    .in3w({6'b000000,
      6'b000000}),
    .in4r({out_const_5,
      out_const_5}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({6'b000000,
      6'b000000}),
    .proxy_in3w({6'b000000,
      6'b000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(64)) bus_mergerMout_Wdata_ram0_ (.out1(sig_out_bus_mergerMout_Wdata_ram0_),
    .in1({sig_in_bus_mergerMout_Wdata_ram0_2,
      sig_in_bus_mergerMout_Wdata_ram0_1,
      sig_in_bus_mergerMout_Wdata_ram0_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(64)) bus_mergerMout_addr_ram1_ (.out1(sig_out_bus_mergerMout_addr_ram1_),
    .in1({sig_in_bus_mergerMout_addr_ram1_2,
      sig_in_bus_mergerMout_addr_ram1_1,
      sig_in_bus_mergerMout_addr_ram1_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(12)) bus_mergerMout_data_ram_size2_ (.out1(sig_out_bus_mergerMout_data_ram_size2_),
    .in1({sig_in_bus_mergerMout_data_ram_size2_2,
      sig_in_bus_mergerMout_data_ram_size2_1,
      sig_in_bus_mergerMout_data_ram_size2_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(2)) bus_mergerMout_oe_ram3_ (.out1(sig_out_bus_mergerMout_oe_ram3_),
    .in1({sig_in_bus_mergerMout_oe_ram3_2,
      sig_in_bus_mergerMout_oe_ram3_1,
      sig_in_bus_mergerMout_oe_ram3_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(2)) bus_mergerMout_we_ram4_ (.out1(sig_out_bus_mergerMout_we_ram4_),
    .in1({sig_in_bus_mergerMout_we_ram4_2,
      sig_in_bus_mergerMout_we_ram4_1,
      sig_in_bus_mergerMout_we_ram4_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerSout_DataRdy5_ (.out1(sig_out_bus_mergerSout_DataRdy5_),
    .in1({sig_in_bus_mergerSout_DataRdy5_1,
      sig_in_bus_mergerSout_DataRdy5_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerSout_Rdata_ram6_ (.out1(sig_out_bus_mergerSout_Rdata_ram6_),
    .in1({sig_in_bus_mergerSout_Rdata_ram6_1,
      sig_in_bus_mergerSout_Rdata_ram6_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in17_ (.out1(sig_out_bus_mergerproxy_in17_),
    .in1({sig_in_bus_mergerproxy_in17_1,
      sig_in_bus_mergerproxy_in17_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in2r8_ (.out1(sig_out_bus_mergerproxy_in2r8_),
    .in1({sig_in_bus_mergerproxy_in2r8_1,
      sig_in_bus_mergerproxy_in2r8_0}));
  bus_merger #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) bus_mergerproxy_in2w9_ (.out1(sig_out_bus_mergerproxy_in2w9_),
    .in1({sig_in_bus_mergerproxy_in2w9_1,
      sig_in_bus_mergerproxy_in2w9_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) bus_mergerproxy_in3r10_ (.out1(sig_out_bus_mergerproxy_in3r10_),
    .in1({sig_in_bus_mergerproxy_in3r10_1,
      sig_in_bus_mergerproxy_in3r10_0}));
  bus_merger #(.BITSIZE_in1(12),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) bus_mergerproxy_in3w11_ (.out1(sig_out_bus_mergerproxy_in3w11_),
    .in1({sig_in_bus_mergerproxy_in3w11_1,
      sig_in_bus_mergerproxy_in3w11_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_in4r12_ (.out1(sig_out_bus_mergerproxy_in4r12_),
    .in1({sig_in_bus_mergerproxy_in4r12_1,
      sig_in_bus_mergerproxy_in4r12_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_in4w13_ (.out1(sig_out_bus_mergerproxy_in4w13_),
    .in1({sig_in_bus_mergerproxy_in4w13_1,
      sig_in_bus_mergerproxy_in4w13_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_sel_LOAD14_ (.out1(sig_out_bus_mergerproxy_sel_LOAD14_),
    .in1({sig_in_bus_mergerproxy_sel_LOAD14_1,
      sig_in_bus_mergerproxy_sel_LOAD14_0}));
  bus_merger #(.BITSIZE_in1(2),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) bus_mergerproxy_sel_STORE15_ (.out1(sig_out_bus_mergerproxy_sel_STORE15_),
    .in1({sig_in_bus_mergerproxy_sel_STORE15_1,
      sig_in_bus_mergerproxy_sel_STORE15_0}));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b00000000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b100000)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1000000)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b10001000000)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10100)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1100)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11000)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1100000)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b01000)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11000000)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11100)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b111111)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(26),
    .value(26'b11111111111111111111111111)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(20),
    .value(MEM_var_428696_428532)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b010000)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(8)) conv_out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0_16_8 (.out1(out_conv_out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0_16_8),
    .in1(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(7)) conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0_6_7 (.out1(out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0_6_7),
    .in1(out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1_7_6 (.out1(out_conv_out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1_7_6),
    .in1(out_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0_7_6 (.out1(out_conv_out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0_7_6),
    .in1(out_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_const_12_11_32 (.out1(out_conv_out_const_12_11_32),
    .in1(out_const_12));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(32)) conv_out_const_19_7_32 (.out1(out_conv_out_const_19_7_32),
    .in1(out_const_19));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_const_20_8_32 (.out1(out_conv_out_const_20_8_32),
    .in1(out_const_20));
  UUdata_converter_FU #(.BITSIZE_in1(20),
    .BITSIZE_out1(32)) conv_out_const_25_20_32 (.out1(out_conv_out_const_25_20_32),
    .in1(out_const_25));
  UUdata_converter_FU #(.BITSIZE_in1(5),
    .BITSIZE_out1(6)) conv_out_const_2_5_6 (.out1(out_conv_out_const_2_5_6),
    .in1(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(7)) conv_out_const_3_6_7 (.out1(out_conv_out_const_3_6_7),
    .in1(out_const_3));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2_16_32 (.out1(out_conv_out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2_16_32),
    .in1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3_16_32 (.out1(out_conv_out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3_16_32),
    .in1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4_16_32 (.out1(out_conv_out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4_16_32),
    .in1(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5_16_32 (.out1(out_conv_out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5_16_32),
    .in1(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6_16_32 (.out1(out_conv_out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6_16_32),
    .in1(out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7_16_32 (.out1(out_conv_out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7_16_32),
    .in1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8_16_32 (.out1(out_conv_out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8_16_32),
    .in1(out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9_16_32 (.out1(out_conv_out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9_16_32),
    .in1(out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10_8_32 (.out1(out_conv_out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10_8_32),
    .in1(out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_16_32 (.out1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_16_32),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_16_32 (.out1(out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_16_32),
    .in1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20_16_32 (.out1(out_conv_out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20_16_32),
    .in1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_20));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21_16_32 (.out1(out_conv_out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21_16_32),
    .in1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_21));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22_16_32 (.out1(out_conv_out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22_16_32),
    .in1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_22));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23_16_32 (.out1(out_conv_out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23_16_32),
    .in1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_23));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24_16_32 (.out1(out_conv_out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24_16_32),
    .in1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_24));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25_16_32 (.out1(out_conv_out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25_16_32),
    .in1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_25));
  UUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26_16_32 (.out1(out_conv_out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26_16_32),
    .in1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_26));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428549 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i0_fu_forward_428532_428549),
    .in1(in_port_P0),
    .in2(out_reg_2_reg_2));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428551 (.out1(out_IIdata_converter_FU_10_i0_fu_forward_428532_428551),
    .in1(out_UIdata_converter_FU_9_i0_fu_forward_428532_429883));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428552 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i1_fu_forward_428532_428552),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i0_fu_forward_428532_429885));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_428554 (.out1(out_ui_plus_expr_FU_32_0_32_132_i0_fu_forward_428532_428554),
    .in1(out_reg_2_reg_2),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_428532_428555 (.out1(out_UUdata_converter_FU_12_i0_fu_forward_428532_428555),
    .in1(out_ui_eq_expr_FU_32_0_32_126_i0_fu_forward_428532_429889));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_428532_428556 (.out1(out_read_cond_FU_13_i0_fu_forward_428532_428556),
    .in1(out_reg_5_reg_5));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_428599 (.out1(out_UUdata_converter_FU_15_i0_fu_forward_428532_428599),
    .in1(out_ui_lshift_expr_FU_32_0_32_129_i0_fu_forward_428532_430282));
  ui_bit_and_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_428532_428602 (.out1(out_ui_bit_and_expr_FU_32_0_32_118_i0_fu_forward_428532_428602),
    .in1(out_ui_rshift_expr_FU_32_0_32_143_i0_fu_forward_428532_430277),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(32)) fu_forward_428532_428606 (.out1(out_ui_plus_expr_FU_32_0_32_133_i0_fu_forward_428532_428606),
    .in1(out_UUdata_converter_FU_14_i0_fu_forward_428532_428610),
    .in2(out_const_23));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_428610 (.out1(out_UUdata_converter_FU_14_i0_fu_forward_428532_428610),
    .in1(out_reg_0_reg_0));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_428627 (.out1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in1(out_reg_8_reg_8),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428628 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i2_fu_forward_428532_428628),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428630 (.out1(out_IIdata_converter_FU_27_i0_fu_forward_428532_428630),
    .in1(out_UIdata_converter_FU_26_i0_fu_forward_428532_429900));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428631 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i3_fu_forward_428532_428631),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i1_fu_forward_428532_429902));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_428633 (.out1(out_ui_bit_ior_expr_FU_32_0_32_119_i0_fu_forward_428532_428633),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428634 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i4_fu_forward_428532_428634),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_119_i0_fu_forward_428532_428633));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428636 (.out1(out_IIdata_converter_FU_30_i0_fu_forward_428532_428636),
    .in1(out_UIdata_converter_FU_29_i0_fu_forward_428532_429912));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428637 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i5_fu_forward_428532_428637),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i2_fu_forward_428532_429914));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32)) fu_forward_428532_428639 (.out1(out_ui_bit_ior_expr_FU_32_0_32_120_i0_fu_forward_428532_428639),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_6));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428640 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i6_fu_forward_428532_428640),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_120_i0_fu_forward_428532_428639));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428642 (.out1(out_IIdata_converter_FU_33_i0_fu_forward_428532_428642),
    .in1(out_UIdata_converter_FU_32_i0_fu_forward_428532_429924));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428643 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i7_fu_forward_428532_428643),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i3_fu_forward_428532_429926));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32)) fu_forward_428532_428645 (.out1(out_ui_bit_ior_expr_FU_32_0_32_121_i0_fu_forward_428532_428645),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428646 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i8_fu_forward_428532_428646),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_121_i0_fu_forward_428532_428645));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428648 (.out1(out_IIdata_converter_FU_36_i0_fu_forward_428532_428648),
    .in1(out_UIdata_converter_FU_35_i0_fu_forward_428532_429936));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428649 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i9_fu_forward_428532_428649),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i4_fu_forward_428532_429938));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_forward_428532_428651 (.out1(out_ui_bit_ior_expr_FU_32_0_32_122_i0_fu_forward_428532_428651),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428652 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i10_fu_forward_428532_428652),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_122_i0_fu_forward_428532_428651));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428654 (.out1(out_IIdata_converter_FU_39_i0_fu_forward_428532_428654),
    .in1(out_UIdata_converter_FU_38_i0_fu_forward_428532_429948));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428655 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i11_fu_forward_428532_428655),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i5_fu_forward_428532_429950));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_forward_428532_428657 (.out1(out_ui_bit_ior_expr_FU_32_0_32_123_i0_fu_forward_428532_428657),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_13));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428658 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i12_fu_forward_428532_428658),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_123_i0_fu_forward_428532_428657));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428660 (.out1(out_IIdata_converter_FU_42_i0_fu_forward_428532_428660),
    .in1(out_UIdata_converter_FU_41_i0_fu_forward_428532_429960));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428661 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i13_fu_forward_428532_428661),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i6_fu_forward_428532_429962));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_forward_428532_428663 (.out1(out_ui_bit_ior_expr_FU_32_0_32_124_i0_fu_forward_428532_428663),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_16));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428664 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i14_fu_forward_428532_428664),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_124_i0_fu_forward_428532_428663));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428666 (.out1(out_IIdata_converter_FU_45_i0_fu_forward_428532_428666),
    .in1(out_UIdata_converter_FU_44_i0_fu_forward_428532_429972));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428667 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i15_fu_forward_428532_428667),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i7_fu_forward_428532_429974));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_forward_428532_428669 (.out1(out_ui_bit_ior_expr_FU_32_0_32_125_i0_fu_forward_428532_428669),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_21));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428670 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i16_fu_forward_428532_428670),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_125_i0_fu_forward_428532_428669));
  IIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_428672 (.out1(out_IIdata_converter_FU_48_i0_fu_forward_428532_428672),
    .in1(out_UIdata_converter_FU_47_i0_fu_forward_428532_429984));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_428673 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i17_fu_forward_428532_428673),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i8_fu_forward_428532_429986));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_428675 (.out1(out_ui_plus_expr_FU_32_0_32_132_i1_fu_forward_428532_428675),
    .in1(out_reg_8_reg_8),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_428532_428676 (.out1(out_UUdata_converter_FU_50_i0_fu_forward_428532_428676),
    .in1(out_ui_eq_expr_FU_32_0_32_126_i1_fu_forward_428532_429990));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_428532_428677 (.out1(out_read_cond_FU_51_i0_fu_forward_428532_428677),
    .in1(out_reg_26_reg_26));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429065 (.out1(out_UUdata_converter_FU_53_i0_fu_forward_428532_429065),
    .in1(out_ui_lshift_expr_FU_32_0_32_129_i1_fu_forward_428532_430289));
  ui_bit_and_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_428532_429068 (.out1(out_ui_bit_and_expr_FU_32_0_32_118_i1_fu_forward_428532_429068),
    .in1(out_ui_rshift_expr_FU_32_0_32_143_i1_fu_forward_428532_430285),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(32)) fu_forward_428532_429071 (.out1(out_ui_plus_expr_FU_32_0_32_133_i1_fu_forward_428532_429071),
    .in1(out_UUdata_converter_FU_52_i0_fu_forward_428532_429074),
    .in2(out_const_23));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429074 (.out1(out_UUdata_converter_FU_52_i0_fu_forward_428532_429074),
    .in1(out_reg_7_reg_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429206 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i18_fu_forward_428532_429206),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i9_fu_forward_428532_430034));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429207 (.out1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in1(out_reg_36_reg_36),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429209 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i19_fu_forward_428532_429209),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i10_fu_forward_428532_430036));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429211 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i0_fu_forward_428532_429211),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429212 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i20_fu_forward_428532_429212),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i10_fu_forward_428532_430036));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31)) fu_forward_428532_429215 (.out1(out_ui_bit_ior_expr_FU_32_0_32_119_i1_fu_forward_428532_429215),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429216 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i21_fu_forward_428532_429216),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i11_fu_forward_428532_430040));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429218 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i1_fu_forward_428532_429218),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429219 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i22_fu_forward_428532_429219),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i11_fu_forward_428532_430040));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(31)) fu_forward_428532_429222 (.out1(out_ui_bit_ior_expr_FU_32_0_32_120_i1_fu_forward_428532_429222),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_6));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429223 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i23_fu_forward_428532_429223),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i12_fu_forward_428532_430044));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429225 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i2_fu_forward_428532_429225),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429226 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i24_fu_forward_428532_429226),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i12_fu_forward_428532_430044));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(31)) fu_forward_428532_429229 (.out1(out_ui_bit_ior_expr_FU_32_0_32_121_i1_fu_forward_428532_429229),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429230 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i25_fu_forward_428532_429230),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i13_fu_forward_428532_430048));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429232 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i3_fu_forward_428532_429232),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429233 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i26_fu_forward_428532_429233),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i13_fu_forward_428532_430048));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429236 (.out1(out_ui_bit_ior_expr_FU_32_0_32_122_i1_fu_forward_428532_429236),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429237 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i27_fu_forward_428532_429237),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i14_fu_forward_428532_430052));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429239 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i4_fu_forward_428532_429239),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429240 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i28_fu_forward_428532_429240),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i14_fu_forward_428532_430052));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429243 (.out1(out_ui_bit_ior_expr_FU_32_0_32_123_i1_fu_forward_428532_429243),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_13));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429244 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i29_fu_forward_428532_429244),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i15_fu_forward_428532_430056));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429246 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i5_fu_forward_428532_429246),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429247 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i30_fu_forward_428532_429247),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i15_fu_forward_428532_430056));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429250 (.out1(out_ui_bit_ior_expr_FU_32_0_32_124_i1_fu_forward_428532_429250),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_16));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429251 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i31_fu_forward_428532_429251),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i16_fu_forward_428532_430060));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429253 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i6_fu_forward_428532_429253),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429254 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i32_fu_forward_428532_429254),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i16_fu_forward_428532_430060));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429257 (.out1(out_ui_bit_ior_expr_FU_32_0_32_125_i1_fu_forward_428532_429257),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_21));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429258 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i33_fu_forward_428532_429258),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i17_fu_forward_428532_430064));
  ui_mult_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_428532_429260 (.out1(out_ui_mult_expr_FU_16_16_16_0_130_i7_fu_forward_428532_429260),
    .clock(clock),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0),
    .in2(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429261 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i34_fu_forward_428532_429261),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i17_fu_forward_428532_430064));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_429263 (.out1(out_ui_plus_expr_FU_32_0_32_132_i2_fu_forward_428532_429263),
    .in1(out_reg_36_reg_36),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_428532_429264 (.out1(out_UUdata_converter_FU_63_i0_fu_forward_428532_429264),
    .in1(out_ui_eq_expr_FU_32_0_32_126_i2_fu_forward_428532_430068));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_428532_429265 (.out1(out_read_cond_FU_64_i0_fu_forward_428532_429265),
    .in1(out_reg_55_reg_55));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429300 (.out1(out_UUdata_converter_FU_66_i0_fu_forward_428532_429300),
    .in1(out_ui_lshift_expr_FU_32_0_32_129_i2_fu_forward_428532_430296));
  ui_bit_and_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_428532_429303 (.out1(out_ui_bit_and_expr_FU_32_0_32_118_i2_fu_forward_428532_429303),
    .in1(out_ui_rshift_expr_FU_32_0_32_143_i2_fu_forward_428532_430292),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(32)) fu_forward_428532_429306 (.out1(out_ui_plus_expr_FU_32_0_32_133_i2_fu_forward_428532_429306),
    .in1(out_UUdata_converter_FU_65_i0_fu_forward_428532_429309),
    .in2(out_const_23));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429309 (.out1(out_UUdata_converter_FU_65_i0_fu_forward_428532_429309),
    .in1(out_reg_35_reg_35));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429422 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i35_fu_forward_428532_429422),
    .in1(out_reg_66_reg_66),
    .in2(out_reg_65_reg_65));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_429424 (.out1(out_ui_plus_expr_FU_32_0_32_132_i3_fu_forward_428532_429424),
    .in1(out_reg_65_reg_65),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_428532_429425 (.out1(out_UUdata_converter_FU_69_i0_fu_forward_428532_429425),
    .in1(out_ui_ne_expr_FU_32_0_32_131_i0_fu_forward_428532_430090));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_428532_429426 (.out1(out_read_cond_FU_70_i0_fu_forward_428532_429426),
    .in1(out_reg_67_reg_67));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429441 (.out1(out_UUdata_converter_FU_72_i0_fu_forward_428532_429441),
    .in1(out_ui_lshift_expr_FU_32_0_32_129_i3_fu_forward_428532_430303));
  ui_bit_and_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_428532_429444 (.out1(out_ui_bit_and_expr_FU_32_0_32_118_i3_fu_forward_428532_429444),
    .in1(out_ui_rshift_expr_FU_32_0_32_143_i3_fu_forward_428532_430299),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(32)) fu_forward_428532_429447 (.out1(out_ui_plus_expr_FU_32_0_32_133_i3_fu_forward_428532_429447),
    .in1(out_UUdata_converter_FU_71_i0_fu_forward_428532_429450),
    .in2(out_const_23));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429450 (.out1(out_UUdata_converter_FU_71_i0_fu_forward_428532_429450),
    .in1(out_reg_64_reg_64));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429467 (.out1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in1(out_reg_76_reg_76),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429468 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i36_fu_forward_428532_429468),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i18_fu_forward_428532_430093));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429470 (.out1(out_IIdata_converter_FU_91_i0_fu_forward_428532_429470),
    .in1(out_UIdata_converter_FU_90_i0_fu_forward_428532_430096));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429471 (.out1(out_ui_plus_expr_FU_32_32_32_134_i0_fu_forward_428532_429471),
    .in1(out_reg_75_reg_75),
    .in2(out_IUdata_converter_FU_92_i0_fu_forward_428532_430100));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31)) fu_forward_428532_429473 (.out1(out_ui_bit_ior_expr_FU_32_0_32_119_i2_fu_forward_428532_429473),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429474 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i37_fu_forward_428532_429474),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i19_fu_forward_428532_430102));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429476 (.out1(out_IIdata_converter_FU_94_i0_fu_forward_428532_429476),
    .in1(out_UIdata_converter_FU_93_i0_fu_forward_428532_430105));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429477 (.out1(out_ui_plus_expr_FU_32_32_32_134_i1_fu_forward_428532_429477),
    .in1(out_reg_74_reg_74),
    .in2(out_IUdata_converter_FU_95_i0_fu_forward_428532_430107));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(31)) fu_forward_428532_429479 (.out1(out_ui_bit_ior_expr_FU_32_0_32_120_i2_fu_forward_428532_429479),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_6));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429480 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i38_fu_forward_428532_429480),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i20_fu_forward_428532_430109));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429482 (.out1(out_IIdata_converter_FU_97_i0_fu_forward_428532_429482),
    .in1(out_UIdata_converter_FU_96_i0_fu_forward_428532_430112));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429483 (.out1(out_ui_plus_expr_FU_32_32_32_134_i2_fu_forward_428532_429483),
    .in1(out_reg_73_reg_73),
    .in2(out_IUdata_converter_FU_98_i0_fu_forward_428532_430114));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(31)) fu_forward_428532_429485 (.out1(out_ui_bit_ior_expr_FU_32_0_32_121_i2_fu_forward_428532_429485),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_15));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429486 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i39_fu_forward_428532_429486),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i21_fu_forward_428532_430116));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429488 (.out1(out_IIdata_converter_FU_100_i0_fu_forward_428532_429488),
    .in1(out_UIdata_converter_FU_99_i0_fu_forward_428532_430119));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429489 (.out1(out_ui_plus_expr_FU_32_32_32_134_i3_fu_forward_428532_429489),
    .in1(out_reg_72_reg_72),
    .in2(out_IUdata_converter_FU_101_i0_fu_forward_428532_430121));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429491 (.out1(out_ui_bit_ior_expr_FU_32_0_32_122_i2_fu_forward_428532_429491),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429492 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i40_fu_forward_428532_429492),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i22_fu_forward_428532_430123));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429494 (.out1(out_IIdata_converter_FU_103_i0_fu_forward_428532_429494),
    .in1(out_UIdata_converter_FU_102_i0_fu_forward_428532_430126));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429495 (.out1(out_ui_plus_expr_FU_32_32_32_134_i4_fu_forward_428532_429495),
    .in1(out_reg_71_reg_71),
    .in2(out_IUdata_converter_FU_104_i0_fu_forward_428532_430128));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429497 (.out1(out_ui_bit_ior_expr_FU_32_0_32_123_i2_fu_forward_428532_429497),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_13));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429498 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i41_fu_forward_428532_429498),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i23_fu_forward_428532_430130));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429500 (.out1(out_IIdata_converter_FU_106_i0_fu_forward_428532_429500),
    .in1(out_UIdata_converter_FU_105_i0_fu_forward_428532_430133));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429501 (.out1(out_ui_plus_expr_FU_32_32_32_134_i5_fu_forward_428532_429501),
    .in1(out_reg_70_reg_70),
    .in2(out_IUdata_converter_FU_107_i0_fu_forward_428532_430135));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429503 (.out1(out_ui_bit_ior_expr_FU_32_0_32_124_i2_fu_forward_428532_429503),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_16));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429504 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i42_fu_forward_428532_429504),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i24_fu_forward_428532_430137));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429506 (.out1(out_IIdata_converter_FU_109_i0_fu_forward_428532_429506),
    .in1(out_UIdata_converter_FU_108_i0_fu_forward_428532_430140));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429507 (.out1(out_ui_plus_expr_FU_32_32_32_134_i6_fu_forward_428532_429507),
    .in1(out_reg_69_reg_69),
    .in2(out_IUdata_converter_FU_110_i0_fu_forward_428532_430142));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31)) fu_forward_428532_429509 (.out1(out_ui_bit_ior_expr_FU_32_0_32_125_i2_fu_forward_428532_429509),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_21));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429510 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_142_i43_fu_forward_428532_429510),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_lshift_expr_FU_32_0_32_128_i25_fu_forward_428532_430144));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_429512 (.out1(out_IIdata_converter_FU_112_i0_fu_forward_428532_429512),
    .in1(out_UIdata_converter_FU_111_i0_fu_forward_428532_430147));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_428532_429513 (.out1(out_ui_plus_expr_FU_32_32_32_134_i7_fu_forward_428532_429513),
    .in1(out_reg_68_reg_68),
    .in2(out_IUdata_converter_FU_113_i0_fu_forward_428532_430149));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_428532_429515 (.out1(out_ui_plus_expr_FU_32_0_32_132_i4_fu_forward_428532_429515),
    .in1(out_reg_76_reg_76),
    .in2(out_const_5));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_428532_429516 (.out1(out_UUdata_converter_FU_114_i0_fu_forward_428532_429516),
    .in1(out_ui_eq_expr_FU_32_0_32_126_i3_fu_forward_428532_430151));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_428532_429517 (.out1(out_read_cond_FU_115_i0_fu_forward_428532_429517),
    .in1(out_reg_91_reg_91));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429577 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_135_i0_fu_forward_428532_429577),
    .in1(out_reg_66_reg_66),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429593 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_136_i0_fu_forward_428532_429593),
    .in1(out_reg_66_reg_66),
    .in2(out_const_8));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429610 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_137_i0_fu_forward_428532_429610),
    .in1(out_reg_66_reg_66),
    .in2(out_const_17));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429627 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_138_i0_fu_forward_428532_429627),
    .in1(out_reg_66_reg_66),
    .in2(out_const_9));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429644 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_139_i0_fu_forward_428532_429644),
    .in1(out_reg_66_reg_66),
    .in2(out_const_14));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429661 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_140_i0_fu_forward_428532_429661),
    .in1(out_reg_66_reg_66),
    .in2(out_const_18));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_428532_429678 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_141_i0_fu_forward_428532_429678),
    .in1(out_reg_66_reg_66),
    .in2(out_const_22));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429883 (.out1(out_UIdata_converter_FU_9_i0_fu_forward_428532_429883),
    .in1(out_conv_out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0_16_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429885 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i0_fu_forward_428532_429885),
    .in1(out_reg_2_reg_2),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429887 (.out1(out_IUdata_converter_FU_11_i0_fu_forward_428532_429887),
    .in1(out_IIdata_converter_FU_10_i0_fu_forward_428532_428551));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_forward_428532_429889 (.out1(out_ui_eq_expr_FU_32_0_32_126_i0_fu_forward_428532_429889),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i0_fu_forward_428532_428554),
    .in2(out_const_11));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429900 (.out1(out_UIdata_converter_FU_26_i0_fu_forward_428532_429900),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_428696_0));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429902 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i1_fu_forward_428532_429902),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i0_fu_forward_428532_428627),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429904 (.out1(out_IUdata_converter_FU_28_i0_fu_forward_428532_429904),
    .in1(out_IIdata_converter_FU_27_i0_fu_forward_428532_428630));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429912 (.out1(out_UIdata_converter_FU_29_i0_fu_forward_428532_429912),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_array_428696_0));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429914 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i2_fu_forward_428532_429914),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_119_i0_fu_forward_428532_428633),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429916 (.out1(out_IUdata_converter_FU_31_i0_fu_forward_428532_429916),
    .in1(out_IIdata_converter_FU_30_i0_fu_forward_428532_428636));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429924 (.out1(out_UIdata_converter_FU_32_i0_fu_forward_428532_429924),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_array_428696_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429926 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i3_fu_forward_428532_429926),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_120_i0_fu_forward_428532_428639),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429928 (.out1(out_IUdata_converter_FU_34_i0_fu_forward_428532_429928),
    .in1(out_IIdata_converter_FU_33_i0_fu_forward_428532_428642));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429936 (.out1(out_UIdata_converter_FU_35_i0_fu_forward_428532_429936),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_array_428696_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429938 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i4_fu_forward_428532_429938),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_121_i0_fu_forward_428532_428645),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429940 (.out1(out_IUdata_converter_FU_37_i0_fu_forward_428532_429940),
    .in1(out_IIdata_converter_FU_36_i0_fu_forward_428532_428648));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429948 (.out1(out_UIdata_converter_FU_38_i0_fu_forward_428532_429948),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_array_428696_2));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429950 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i5_fu_forward_428532_429950),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_122_i0_fu_forward_428532_428651),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429952 (.out1(out_IUdata_converter_FU_40_i0_fu_forward_428532_429952),
    .in1(out_IIdata_converter_FU_39_i0_fu_forward_428532_428654));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429960 (.out1(out_UIdata_converter_FU_41_i0_fu_forward_428532_429960),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_array_428696_2));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429962 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i6_fu_forward_428532_429962),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_123_i0_fu_forward_428532_428657),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429964 (.out1(out_IUdata_converter_FU_43_i0_fu_forward_428532_429964),
    .in1(out_IIdata_converter_FU_42_i0_fu_forward_428532_428660));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429972 (.out1(out_UIdata_converter_FU_44_i0_fu_forward_428532_429972),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_array_428696_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429974 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i7_fu_forward_428532_429974),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_124_i0_fu_forward_428532_428663),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429976 (.out1(out_IUdata_converter_FU_46_i0_fu_forward_428532_429976),
    .in1(out_IIdata_converter_FU_45_i0_fu_forward_428532_428666));
  UIdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) fu_forward_428532_429984 (.out1(out_UIdata_converter_FU_47_i0_fu_forward_428532_429984),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_array_428696_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_429986 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i8_fu_forward_428532_429986),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_125_i0_fu_forward_428532_428669),
    .in2(out_const_5));
  IUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(16)) fu_forward_428532_429988 (.out1(out_IUdata_converter_FU_49_i0_fu_forward_428532_429988),
    .in1(out_IIdata_converter_FU_48_i0_fu_forward_428532_428672));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_forward_428532_429990 (.out1(out_ui_eq_expr_FU_32_0_32_126_i1_fu_forward_428532_429990),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i1_fu_forward_428532_428675),
    .in2(out_const_11));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_428532_429995 (.out1(out_addr_expr_FU_16_i0_fu_forward_428532_429995),
    .in1(out_conv_out_const_25_20_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430034 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i9_fu_forward_428532_430034),
    .in1(out_reg_36_reg_36),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430036 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i10_fu_forward_428532_430036),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i1_fu_forward_428532_429207),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430040 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i11_fu_forward_428532_430040),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_119_i1_fu_forward_428532_429215),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430044 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i12_fu_forward_428532_430044),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_120_i1_fu_forward_428532_429222),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430048 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i13_fu_forward_428532_430048),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_121_i1_fu_forward_428532_429229),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430052 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i14_fu_forward_428532_430052),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_122_i1_fu_forward_428532_429236),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430056 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i15_fu_forward_428532_430056),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_123_i1_fu_forward_428532_429243),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430060 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i16_fu_forward_428532_430060),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_124_i1_fu_forward_428532_429250),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430064 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i17_fu_forward_428532_430064),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_125_i1_fu_forward_428532_429257),
    .in2(out_const_5));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_forward_428532_430068 (.out1(out_ui_eq_expr_FU_32_0_32_126_i2_fu_forward_428532_430068),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i2_fu_forward_428532_429263),
    .in2(out_const_11));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_428532_430090 (.out1(out_ui_ne_expr_FU_32_0_32_131_i0_fu_forward_428532_430090),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i3_fu_forward_428532_429424),
    .in2(out_const_10));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430093 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i18_fu_forward_428532_430093),
    .in1(out_ui_lshift_expr_FU_32_0_32_127_i2_fu_forward_428532_429467),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430096 (.out1(out_UIdata_converter_FU_90_i0_fu_forward_428532_430096),
    .in1(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430100 (.out1(out_IUdata_converter_FU_92_i0_fu_forward_428532_430100),
    .in1(out_IIdata_converter_FU_91_i0_fu_forward_428532_429470));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430102 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i19_fu_forward_428532_430102),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_119_i2_fu_forward_428532_429473),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430105 (.out1(out_UIdata_converter_FU_93_i0_fu_forward_428532_430105),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430107 (.out1(out_IUdata_converter_FU_95_i0_fu_forward_428532_430107),
    .in1(out_IIdata_converter_FU_94_i0_fu_forward_428532_429476));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430109 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i20_fu_forward_428532_430109),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_120_i2_fu_forward_428532_429479),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430112 (.out1(out_UIdata_converter_FU_96_i0_fu_forward_428532_430112),
    .in1(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430114 (.out1(out_IUdata_converter_FU_98_i0_fu_forward_428532_430114),
    .in1(out_IIdata_converter_FU_97_i0_fu_forward_428532_429482));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430116 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i21_fu_forward_428532_430116),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_121_i2_fu_forward_428532_429485),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430119 (.out1(out_UIdata_converter_FU_99_i0_fu_forward_428532_430119),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430121 (.out1(out_IUdata_converter_FU_101_i0_fu_forward_428532_430121),
    .in1(out_IIdata_converter_FU_100_i0_fu_forward_428532_429488));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430123 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i22_fu_forward_428532_430123),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_122_i2_fu_forward_428532_429491),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430126 (.out1(out_UIdata_converter_FU_102_i0_fu_forward_428532_430126),
    .in1(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430128 (.out1(out_IUdata_converter_FU_104_i0_fu_forward_428532_430128),
    .in1(out_IIdata_converter_FU_103_i0_fu_forward_428532_429494));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430130 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i23_fu_forward_428532_430130),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_123_i2_fu_forward_428532_429497),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430133 (.out1(out_UIdata_converter_FU_105_i0_fu_forward_428532_430133),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430135 (.out1(out_IUdata_converter_FU_107_i0_fu_forward_428532_430135),
    .in1(out_IIdata_converter_FU_106_i0_fu_forward_428532_429500));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430137 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i24_fu_forward_428532_430137),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_124_i2_fu_forward_428532_429503),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430140 (.out1(out_UIdata_converter_FU_108_i0_fu_forward_428532_430140),
    .in1(out_BMEMORY_CTRLN_117_i0_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430142 (.out1(out_IUdata_converter_FU_110_i0_fu_forward_428532_430142),
    .in1(out_IIdata_converter_FU_109_i0_fu_forward_428532_429506));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430144 (.out1(out_ui_lshift_expr_FU_32_0_32_128_i25_fu_forward_428532_430144),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_125_i2_fu_forward_428532_429509),
    .in2(out_const_5));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_428532_430147 (.out1(out_UIdata_converter_FU_111_i0_fu_forward_428532_430147),
    .in1(out_BMEMORY_CTRLN_117_i1_BMEMORY_CTRLN_117_i0));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_428532_430149 (.out1(out_IUdata_converter_FU_113_i0_fu_forward_428532_430149),
    .in1(out_IIdata_converter_FU_112_i0_fu_forward_428532_429512));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_forward_428532_430151 (.out1(out_ui_eq_expr_FU_32_0_32_126_i3_fu_forward_428532_430151),
    .in1(out_ui_plus_expr_FU_32_0_32_132_i4_fu_forward_428532_429515),
    .in2(out_const_11));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_428532_430277 (.out1(out_ui_rshift_expr_FU_32_0_32_143_i0_fu_forward_428532_430277),
    .in1(out_ui_plus_expr_FU_32_0_32_133_i0_fu_forward_428532_428606),
    .in2(out_const_16));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430282 (.out1(out_ui_lshift_expr_FU_32_0_32_129_i0_fu_forward_428532_430282),
    .in1(out_ui_bit_and_expr_FU_32_0_32_118_i0_fu_forward_428532_428602),
    .in2(out_const_16));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_428532_430285 (.out1(out_ui_rshift_expr_FU_32_0_32_143_i1_fu_forward_428532_430285),
    .in1(out_ui_plus_expr_FU_32_0_32_133_i1_fu_forward_428532_429071),
    .in2(out_const_16));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430289 (.out1(out_ui_lshift_expr_FU_32_0_32_129_i1_fu_forward_428532_430289),
    .in1(out_ui_bit_and_expr_FU_32_0_32_118_i1_fu_forward_428532_429068),
    .in2(out_const_16));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_428532_430292 (.out1(out_ui_rshift_expr_FU_32_0_32_143_i2_fu_forward_428532_430292),
    .in1(out_ui_plus_expr_FU_32_0_32_133_i2_fu_forward_428532_429306),
    .in2(out_const_16));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430296 (.out1(out_ui_lshift_expr_FU_32_0_32_129_i2_fu_forward_428532_430296),
    .in1(out_ui_bit_and_expr_FU_32_0_32_118_i2_fu_forward_428532_429303),
    .in2(out_const_16));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_428532_430299 (.out1(out_ui_rshift_expr_FU_32_0_32_143_i3_fu_forward_428532_430299),
    .in1(out_ui_plus_expr_FU_32_0_32_133_i3_fu_forward_428532_429447),
    .in2(out_const_16));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_428532_430303 (.out1(out_ui_lshift_expr_FU_32_0_32_129_i3_fu_forward_428532_430303),
    .in1(out_ui_bit_and_expr_FU_32_0_32_118_i3_fu_forward_428532_429444),
    .in2(out_const_16));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_Wdata_ram0_0 (.out1(sig_in_bus_mergerMout_Wdata_ram0_0),
    .in1(sig_in_vector_bus_mergerMout_Wdata_ram0_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_Wdata_ram0_1 (.out1(sig_in_bus_mergerMout_Wdata_ram0_1),
    .in1(sig_in_vector_bus_mergerMout_Wdata_ram0_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_Wdata_ram0_2 (.out1(sig_in_bus_mergerMout_Wdata_ram0_2),
    .in1(sig_in_vector_bus_mergerMout_Wdata_ram0_2));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_addr_ram1_0 (.out1(sig_in_bus_mergerMout_addr_ram1_0),
    .in1(sig_in_vector_bus_mergerMout_addr_ram1_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_addr_ram1_1 (.out1(sig_in_bus_mergerMout_addr_ram1_1),
    .in1(sig_in_vector_bus_mergerMout_addr_ram1_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerMout_addr_ram1_2 (.out1(sig_in_bus_mergerMout_addr_ram1_2),
    .in1(sig_in_vector_bus_mergerMout_addr_ram1_2));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerMout_data_ram_size2_0 (.out1(sig_in_bus_mergerMout_data_ram_size2_0),
    .in1(sig_in_vector_bus_mergerMout_data_ram_size2_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerMout_data_ram_size2_1 (.out1(sig_in_bus_mergerMout_data_ram_size2_1),
    .in1(sig_in_vector_bus_mergerMout_data_ram_size2_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerMout_data_ram_size2_2 (.out1(sig_in_bus_mergerMout_data_ram_size2_2),
    .in1(sig_in_vector_bus_mergerMout_data_ram_size2_2));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_oe_ram3_0 (.out1(sig_in_bus_mergerMout_oe_ram3_0),
    .in1(sig_in_vector_bus_mergerMout_oe_ram3_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_oe_ram3_1 (.out1(sig_in_bus_mergerMout_oe_ram3_1),
    .in1(sig_in_vector_bus_mergerMout_oe_ram3_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_oe_ram3_2 (.out1(sig_in_bus_mergerMout_oe_ram3_2),
    .in1(sig_in_vector_bus_mergerMout_oe_ram3_2));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_we_ram4_0 (.out1(sig_in_bus_mergerMout_we_ram4_0),
    .in1(sig_in_vector_bus_mergerMout_we_ram4_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_we_ram4_1 (.out1(sig_in_bus_mergerMout_we_ram4_1),
    .in1(sig_in_vector_bus_mergerMout_we_ram4_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerMout_we_ram4_2 (.out1(sig_in_bus_mergerMout_we_ram4_2),
    .in1(sig_in_vector_bus_mergerMout_we_ram4_2));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerSout_DataRdy5_0 (.out1(sig_in_bus_mergerSout_DataRdy5_0),
    .in1(sig_in_vector_bus_mergerSout_DataRdy5_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerSout_DataRdy5_1 (.out1(sig_in_bus_mergerSout_DataRdy5_1),
    .in1(sig_in_vector_bus_mergerSout_DataRdy5_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerSout_Rdata_ram6_0 (.out1(sig_in_bus_mergerSout_Rdata_ram6_0),
    .in1(sig_in_vector_bus_mergerSout_Rdata_ram6_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerSout_Rdata_ram6_1 (.out1(sig_in_bus_mergerSout_Rdata_ram6_1),
    .in1(sig_in_vector_bus_mergerSout_Rdata_ram6_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in17_0 (.out1(sig_in_bus_mergerproxy_in17_0),
    .in1(sig_in_vector_bus_mergerproxy_in17_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in17_1 (.out1(sig_in_bus_mergerproxy_in17_1),
    .in1(sig_in_vector_bus_mergerproxy_in17_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2r8_0 (.out1(sig_in_bus_mergerproxy_in2r8_0),
    .in1(sig_in_vector_bus_mergerproxy_in2r8_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2r8_1 (.out1(sig_in_bus_mergerproxy_in2r8_1),
    .in1(sig_in_vector_bus_mergerproxy_in2r8_1));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2w9_0 (.out1(sig_in_bus_mergerproxy_in2w9_0),
    .in1(sig_in_vector_bus_mergerproxy_in2w9_0));
  join_signal #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(64)) join_signalbus_mergerproxy_in2w9_1 (.out1(sig_in_bus_mergerproxy_in2w9_1),
    .in1(sig_in_vector_bus_mergerproxy_in2w9_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3r10_0 (.out1(sig_in_bus_mergerproxy_in3r10_0),
    .in1(sig_in_vector_bus_mergerproxy_in3r10_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3r10_1 (.out1(sig_in_bus_mergerproxy_in3r10_1),
    .in1(sig_in_vector_bus_mergerproxy_in3r10_1));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3w11_0 (.out1(sig_in_bus_mergerproxy_in3w11_0),
    .in1(sig_in_vector_bus_mergerproxy_in3w11_0));
  join_signal #(.BITSIZE_in1(6),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(12)) join_signalbus_mergerproxy_in3w11_1 (.out1(sig_in_bus_mergerproxy_in3w11_1),
    .in1(sig_in_vector_bus_mergerproxy_in3w11_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4r12_0 (.out1(sig_in_bus_mergerproxy_in4r12_0),
    .in1(sig_in_vector_bus_mergerproxy_in4r12_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4r12_1 (.out1(sig_in_bus_mergerproxy_in4r12_1),
    .in1(sig_in_vector_bus_mergerproxy_in4r12_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4w13_0 (.out1(sig_in_bus_mergerproxy_in4w13_0),
    .in1(sig_in_vector_bus_mergerproxy_in4w13_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_in4w13_1 (.out1(sig_in_bus_mergerproxy_in4w13_1),
    .in1(sig_in_vector_bus_mergerproxy_in4w13_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_LOAD14_0 (.out1(sig_in_bus_mergerproxy_sel_LOAD14_0),
    .in1(sig_in_vector_bus_mergerproxy_sel_LOAD14_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_LOAD14_1 (.out1(sig_in_bus_mergerproxy_sel_LOAD14_1),
    .in1(sig_in_vector_bus_mergerproxy_sel_LOAD14_1));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_STORE15_0 (.out1(sig_in_bus_mergerproxy_sel_STORE15_0),
    .in1(sig_in_vector_bus_mergerproxy_sel_STORE15_0));
  join_signal #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) join_signalbus_mergerproxy_sel_STORE15_1 (.out1(sig_in_bus_mergerproxy_sel_STORE15_1),
    .in1(sig_in_vector_bus_mergerproxy_sel_STORE15_1));
  or or_or___internal_free_144_i00( s___internal_free_144_i00, selector_IN_UNBOUNDED_forward_428532_429684, selector_IN_UNBOUNDED_forward_428532_429685, selector_IN_UNBOUNDED_forward_428532_429686);
  or or_or___internal_malloc_145_i01( s___internal_malloc_145_i01, selector_IN_UNBOUNDED_forward_428532_428560, selector_IN_UNBOUNDED_forward_428532_428681, selector_IN_UNBOUNDED_forward_428532_429269, selector_IN_UNBOUNDED_forward_428532_429430);
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out___internal_malloc_145_i0___internal_malloc_145_i0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_16_i0_fu_forward_428532_429995),
    .wenable(wrenable_reg_1));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i2_fu_forward_428532_428628),
    .wenable(wrenable_reg_10));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i3_fu_forward_428532_428631),
    .wenable(wrenable_reg_11));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i4_fu_forward_428532_428634),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i5_fu_forward_428532_428637),
    .wenable(wrenable_reg_13));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i6_fu_forward_428532_428640),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i7_fu_forward_428532_428643),
    .wenable(wrenable_reg_15));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i8_fu_forward_428532_428646),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i9_fu_forward_428532_428649),
    .wenable(wrenable_reg_17));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i10_fu_forward_428532_428652),
    .wenable(wrenable_reg_18));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i11_fu_forward_428532_428655),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_122_reg_2_0_0_0),
    .wenable(wrenable_reg_2));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i12_fu_forward_428532_428658),
    .wenable(wrenable_reg_20));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i13_fu_forward_428532_428661),
    .wenable(wrenable_reg_21));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i14_fu_forward_428532_428664),
    .wenable(wrenable_reg_22));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i15_fu_forward_428532_428667),
    .wenable(wrenable_reg_23));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i16_fu_forward_428532_428670),
    .wenable(wrenable_reg_24));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i17_fu_forward_428532_428673),
    .wenable(wrenable_reg_25));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_50_i0_fu_forward_428532_428676),
    .wenable(wrenable_reg_26));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_28_i0_fu_forward_428532_429904),
    .wenable(wrenable_reg_27));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_31_i0_fu_forward_428532_429916),
    .wenable(wrenable_reg_28));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_34_i0_fu_forward_428532_429928),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_15_i0_fu_forward_428532_428599),
    .wenable(wrenable_reg_3));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_37_i0_fu_forward_428532_429940),
    .wenable(wrenable_reg_30));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_31 (.out1(out_reg_31_reg_31),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_40_i0_fu_forward_428532_429952),
    .wenable(wrenable_reg_31));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_32 (.out1(out_reg_32_reg_32),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_43_i0_fu_forward_428532_429964),
    .wenable(wrenable_reg_32));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_33 (.out1(out_reg_33_reg_33),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_46_i0_fu_forward_428532_429976),
    .wenable(wrenable_reg_33));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_34 (.out1(out_reg_34_reg_34),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_49_i0_fu_forward_428532_429988),
    .wenable(wrenable_reg_34));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_35 (.out1(out_reg_35_reg_35),
    .clock(clock),
    .reset(reset),
    .in1(out___internal_malloc_145_i0___internal_malloc_145_i0),
    .wenable(wrenable_reg_35));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_36 (.out1(out_reg_36_reg_36),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_140_reg_36_0_0_0),
    .wenable(wrenable_reg_36));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_37 (.out1(out_reg_37_reg_37),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_66_i0_fu_forward_428532_429300),
    .wenable(wrenable_reg_37));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_38 (.out1(out_reg_38_reg_38),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i18_fu_forward_428532_429206),
    .wenable(wrenable_reg_38));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_39 (.out1(out_reg_39_reg_39),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i19_fu_forward_428532_429209),
    .wenable(wrenable_reg_39));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i1_fu_forward_428532_428552),
    .wenable(wrenable_reg_4));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_40 (.out1(out_reg_40_reg_40),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i20_fu_forward_428532_429212),
    .wenable(wrenable_reg_40));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_41 (.out1(out_reg_41_reg_41),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i21_fu_forward_428532_429216),
    .wenable(wrenable_reg_41));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_42 (.out1(out_reg_42_reg_42),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i22_fu_forward_428532_429219),
    .wenable(wrenable_reg_42));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_43 (.out1(out_reg_43_reg_43),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i23_fu_forward_428532_429223),
    .wenable(wrenable_reg_43));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_44 (.out1(out_reg_44_reg_44),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i24_fu_forward_428532_429226),
    .wenable(wrenable_reg_44));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_45 (.out1(out_reg_45_reg_45),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i25_fu_forward_428532_429230),
    .wenable(wrenable_reg_45));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_46 (.out1(out_reg_46_reg_46),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i26_fu_forward_428532_429233),
    .wenable(wrenable_reg_46));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_47 (.out1(out_reg_47_reg_47),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i27_fu_forward_428532_429237),
    .wenable(wrenable_reg_47));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_48 (.out1(out_reg_48_reg_48),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i28_fu_forward_428532_429240),
    .wenable(wrenable_reg_48));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_49 (.out1(out_reg_49_reg_49),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i29_fu_forward_428532_429244),
    .wenable(wrenable_reg_49));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_12_i0_fu_forward_428532_428555),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_50 (.out1(out_reg_50_reg_50),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i30_fu_forward_428532_429247),
    .wenable(wrenable_reg_50));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_51 (.out1(out_reg_51_reg_51),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i31_fu_forward_428532_429251),
    .wenable(wrenable_reg_51));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_52 (.out1(out_reg_52_reg_52),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i32_fu_forward_428532_429254),
    .wenable(wrenable_reg_52));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_53 (.out1(out_reg_53_reg_53),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i33_fu_forward_428532_429258),
    .wenable(wrenable_reg_53));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_54 (.out1(out_reg_54_reg_54),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i34_fu_forward_428532_429261),
    .wenable(wrenable_reg_54));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_55 (.out1(out_reg_55_reg_55),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_63_i0_fu_forward_428532_429264),
    .wenable(wrenable_reg_55));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_56 (.out1(out_reg_56_reg_56),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i0_fu_forward_428532_429211),
    .wenable(wrenable_reg_56));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_57 (.out1(out_reg_57_reg_57),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i1_fu_forward_428532_429218),
    .wenable(wrenable_reg_57));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_58 (.out1(out_reg_58_reg_58),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i2_fu_forward_428532_429225),
    .wenable(wrenable_reg_58));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_59 (.out1(out_reg_59_reg_59),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i3_fu_forward_428532_429232),
    .wenable(wrenable_reg_59));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_11_i0_fu_forward_428532_429887),
    .wenable(wrenable_reg_6));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_60 (.out1(out_reg_60_reg_60),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i4_fu_forward_428532_429239),
    .wenable(wrenable_reg_60));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_61 (.out1(out_reg_61_reg_61),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i5_fu_forward_428532_429246),
    .wenable(wrenable_reg_61));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_62 (.out1(out_reg_62_reg_62),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i6_fu_forward_428532_429253),
    .wenable(wrenable_reg_62));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_63 (.out1(out_reg_63_reg_63),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_130_i7_fu_forward_428532_429260),
    .wenable(wrenable_reg_63));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_64 (.out1(out_reg_64_reg_64),
    .clock(clock),
    .reset(reset),
    .in1(out___internal_malloc_145_i0___internal_malloc_145_i0),
    .wenable(wrenable_reg_64));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_65 (.out1(out_reg_65_reg_65),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_172_reg_65_0_0_0),
    .wenable(wrenable_reg_65));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_66 (.out1(out_reg_66_reg_66),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_72_i0_fu_forward_428532_429441),
    .wenable(wrenable_reg_66));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_67 (.out1(out_reg_67_reg_67),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_69_i0_fu_forward_428532_429425),
    .wenable(wrenable_reg_67));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_68 (.out1(out_reg_68_reg_68),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_175_reg_68_0_0_0),
    .wenable(wrenable_reg_68));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_69 (.out1(out_reg_69_reg_69),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_176_reg_69_0_0_0),
    .wenable(wrenable_reg_69));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out___internal_malloc_145_i0___internal_malloc_145_i0),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_70 (.out1(out_reg_70_reg_70),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_178_reg_70_0_0_0),
    .wenable(wrenable_reg_70));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_71 (.out1(out_reg_71_reg_71),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_179_reg_71_0_0_0),
    .wenable(wrenable_reg_71));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_72 (.out1(out_reg_72_reg_72),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_180_reg_72_0_0_0),
    .wenable(wrenable_reg_72));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_73 (.out1(out_reg_73_reg_73),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_181_reg_73_0_0_0),
    .wenable(wrenable_reg_73));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_74 (.out1(out_reg_74_reg_74),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_182_reg_74_0_0_0),
    .wenable(wrenable_reg_74));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_75 (.out1(out_reg_75_reg_75),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_183_reg_75_0_0_0),
    .wenable(wrenable_reg_75));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_76 (.out1(out_reg_76_reg_76),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_184_reg_76_0_0_0),
    .wenable(wrenable_reg_76));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_77 (.out1(out_reg_77_reg_77),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_135_i0_fu_forward_428532_429577),
    .wenable(wrenable_reg_77));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_78 (.out1(out_reg_78_reg_78),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_136_i0_fu_forward_428532_429593),
    .wenable(wrenable_reg_78));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_79 (.out1(out_reg_79_reg_79),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_137_i0_fu_forward_428532_429610),
    .wenable(wrenable_reg_79));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_188_reg_8_0_0_0),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_80 (.out1(out_reg_80_reg_80),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_138_i0_fu_forward_428532_429627),
    .wenable(wrenable_reg_80));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_81 (.out1(out_reg_81_reg_81),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_139_i0_fu_forward_428532_429644),
    .wenable(wrenable_reg_81));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_82 (.out1(out_reg_82_reg_82),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_140_i0_fu_forward_428532_429661),
    .wenable(wrenable_reg_82));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_83 (.out1(out_reg_83_reg_83),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_141_i0_fu_forward_428532_429678),
    .wenable(wrenable_reg_83));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_84 (.out1(out_reg_84_reg_84),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i37_fu_forward_428532_429474),
    .wenable(wrenable_reg_84));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_85 (.out1(out_reg_85_reg_85),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i38_fu_forward_428532_429480),
    .wenable(wrenable_reg_85));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_86 (.out1(out_reg_86_reg_86),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i39_fu_forward_428532_429486),
    .wenable(wrenable_reg_86));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_87 (.out1(out_reg_87_reg_87),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i40_fu_forward_428532_429492),
    .wenable(wrenable_reg_87));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_88 (.out1(out_reg_88_reg_88),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i41_fu_forward_428532_429498),
    .wenable(wrenable_reg_88));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_89 (.out1(out_reg_89_reg_89),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i42_fu_forward_428532_429504),
    .wenable(wrenable_reg_89));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_53_i0_fu_forward_428532_429065),
    .wenable(wrenable_reg_9));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_90 (.out1(out_reg_90_reg_90),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_142_i43_fu_forward_428532_429510),
    .wenable(wrenable_reg_90));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_91 (.out1(out_reg_91_reg_91),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_114_i0_fu_forward_428532_429516),
    .wenable(wrenable_reg_91));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_Wdata_ram0_ (.out1(Mout_Wdata_ram),
    .in1(sig_out_bus_mergerMout_Wdata_ram0_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_addr_ram1_ (.out1(Mout_addr_ram),
    .in1(sig_out_bus_mergerMout_addr_ram1_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_data_ram_size2_ (.out1(Mout_data_ram_size),
    .in1(sig_out_bus_mergerMout_data_ram_size2_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_oe_ram3_ (.out1(Mout_oe_ram),
    .in1(sig_out_bus_mergerMout_oe_ram3_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerMout_we_ram4_ (.out1(Mout_we_ram),
    .in1(sig_out_bus_mergerMout_we_ram4_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerSout_DataRdy5_ (.out1(Sout_DataRdy),
    .in1(sig_out_bus_mergerSout_DataRdy5_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerSout_Rdata_ram6_ (.out1(Sout_Rdata_ram),
    .in1(sig_out_bus_mergerSout_Rdata_ram6_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in17_ (.out1(sig_out_vector_bus_mergerproxy_in17_),
    .in1(sig_out_bus_mergerproxy_in17_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in2r8_ (.out1(sig_out_vector_bus_mergerproxy_in2r8_),
    .in1(sig_out_bus_mergerproxy_in2r8_));
  split_signal #(.BITSIZE_in1(64),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in2w9_ (.out1(sig_out_vector_bus_mergerproxy_in2w9_),
    .in1(sig_out_bus_mergerproxy_in2w9_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in3r10_ (.out1(sig_out_vector_bus_mergerproxy_in3r10_),
    .in1(sig_out_bus_mergerproxy_in3r10_));
  split_signal #(.BITSIZE_in1(12),
    .BITSIZE_out1(6),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in3w11_ (.out1(sig_out_vector_bus_mergerproxy_in3w11_),
    .in1(sig_out_bus_mergerproxy_in3w11_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in4r12_ (.out1(sig_out_vector_bus_mergerproxy_in4r12_),
    .in1(sig_out_bus_mergerproxy_in4r12_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_in4w13_ (.out1(sig_out_vector_bus_mergerproxy_in4w13_),
    .in1(sig_out_bus_mergerproxy_in4w13_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_sel_LOAD14_ (.out1(sig_out_vector_bus_mergerproxy_sel_LOAD14_),
    .in1(sig_out_bus_mergerproxy_sel_LOAD14_));
  split_signal #(.BITSIZE_in1(2),
    .BITSIZE_out1(1),
    .PORTSIZE_out1(2)) split_signalbus_mergerproxy_sel_STORE15_ (.out1(sig_out_vector_bus_mergerproxy_sel_STORE15_),
    .in1(sig_out_bus_mergerproxy_sel_STORE15_));
  // io-signal post fix
  assign return_port = out_reg_64_reg_64;
  assign OUT_CONDITION_forward_428532_428556 = out_read_cond_FU_13_i0_fu_forward_428532_428556;
  assign OUT_CONDITION_forward_428532_428677 = out_read_cond_FU_51_i0_fu_forward_428532_428677;
  assign OUT_CONDITION_forward_428532_429265 = out_read_cond_FU_64_i0_fu_forward_428532_429265;
  assign OUT_CONDITION_forward_428532_429426 = out_read_cond_FU_70_i0_fu_forward_428532_429426;
  assign OUT_CONDITION_forward_428532_429517 = out_read_cond_FU_115_i0_fu_forward_428532_429517;
  assign OUT_UNBOUNDED_forward_428532_428560 = s_done___internal_malloc_145_i0;
  assign OUT_UNBOUNDED_forward_428532_428681 = s_done___internal_malloc_145_i0;
  assign OUT_UNBOUNDED_forward_428532_429269 = s_done___internal_malloc_145_i0;
  assign OUT_UNBOUNDED_forward_428532_429430 = s_done___internal_malloc_145_i0;
  assign OUT_UNBOUNDED_forward_428532_429684 = s_done___internal_free_144_i0;
  assign OUT_UNBOUNDED_forward_428532_429685 = s_done___internal_free_144_i0;
  assign OUT_UNBOUNDED_forward_428532_429686 = s_done___internal_free_144_i0;

endmodule

// FSM based controller description for forward
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_forward(done_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE,
  fuselector_BMEMORY_CTRLN_117_i0_LOAD,
  fuselector_BMEMORY_CTRLN_117_i0_STORE,
  fuselector_BMEMORY_CTRLN_117_i1_LOAD,
  fuselector_BMEMORY_CTRLN_117_i1_STORE,
  selector_IN_UNBOUNDED_forward_428532_428560,
  selector_IN_UNBOUNDED_forward_428532_428681,
  selector_IN_UNBOUNDED_forward_428532_429269,
  selector_IN_UNBOUNDED_forward_428532_429430,
  selector_IN_UNBOUNDED_forward_428532_429684,
  selector_IN_UNBOUNDED_forward_428532_429685,
  selector_IN_UNBOUNDED_forward_428532_429686,
  selector_MUX_101___internal_free_144_i0_0_0_0,
  selector_MUX_101___internal_free_144_i0_0_0_1,
  selector_MUX_102___internal_malloc_145_i0_0_0_0,
  selector_MUX_102___internal_malloc_145_i0_0_0_1,
  selector_MUX_122_reg_2_0_0_0,
  selector_MUX_140_reg_36_0_0_0,
  selector_MUX_172_reg_65_0_0_0,
  selector_MUX_175_reg_68_0_0_0,
  selector_MUX_176_reg_69_0_0_0,
  selector_MUX_178_reg_70_0_0_0,
  selector_MUX_179_reg_71_0_0_0,
  selector_MUX_180_reg_72_0_0_0,
  selector_MUX_181_reg_73_0_0_0,
  selector_MUX_182_reg_74_0_0_0,
  selector_MUX_183_reg_75_0_0_0,
  selector_MUX_184_reg_76_0_0_0,
  selector_MUX_188_reg_8_0_0_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0,
  selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1,
  selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0,
  selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0,
  selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0,
  selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0,
  selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1,
  selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_31,
  wrenable_reg_32,
  wrenable_reg_33,
  wrenable_reg_34,
  wrenable_reg_35,
  wrenable_reg_36,
  wrenable_reg_37,
  wrenable_reg_38,
  wrenable_reg_39,
  wrenable_reg_4,
  wrenable_reg_40,
  wrenable_reg_41,
  wrenable_reg_42,
  wrenable_reg_43,
  wrenable_reg_44,
  wrenable_reg_45,
  wrenable_reg_46,
  wrenable_reg_47,
  wrenable_reg_48,
  wrenable_reg_49,
  wrenable_reg_5,
  wrenable_reg_50,
  wrenable_reg_51,
  wrenable_reg_52,
  wrenable_reg_53,
  wrenable_reg_54,
  wrenable_reg_55,
  wrenable_reg_56,
  wrenable_reg_57,
  wrenable_reg_58,
  wrenable_reg_59,
  wrenable_reg_6,
  wrenable_reg_60,
  wrenable_reg_61,
  wrenable_reg_62,
  wrenable_reg_63,
  wrenable_reg_64,
  wrenable_reg_65,
  wrenable_reg_66,
  wrenable_reg_67,
  wrenable_reg_68,
  wrenable_reg_69,
  wrenable_reg_7,
  wrenable_reg_70,
  wrenable_reg_71,
  wrenable_reg_72,
  wrenable_reg_73,
  wrenable_reg_74,
  wrenable_reg_75,
  wrenable_reg_76,
  wrenable_reg_77,
  wrenable_reg_78,
  wrenable_reg_79,
  wrenable_reg_8,
  wrenable_reg_80,
  wrenable_reg_81,
  wrenable_reg_82,
  wrenable_reg_83,
  wrenable_reg_84,
  wrenable_reg_85,
  wrenable_reg_86,
  wrenable_reg_87,
  wrenable_reg_88,
  wrenable_reg_89,
  wrenable_reg_9,
  wrenable_reg_90,
  wrenable_reg_91,
  OUT_CONDITION_forward_428532_428556,
  OUT_CONDITION_forward_428532_428677,
  OUT_CONDITION_forward_428532_429265,
  OUT_CONDITION_forward_428532_429426,
  OUT_CONDITION_forward_428532_429517,
  OUT_UNBOUNDED_forward_428532_428560,
  OUT_UNBOUNDED_forward_428532_428681,
  OUT_UNBOUNDED_forward_428532_429269,
  OUT_UNBOUNDED_forward_428532_429430,
  OUT_UNBOUNDED_forward_428532_429684,
  OUT_UNBOUNDED_forward_428532_429685,
  OUT_UNBOUNDED_forward_428532_429686,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_forward_428532_428556;
  input OUT_CONDITION_forward_428532_428677;
  input OUT_CONDITION_forward_428532_429265;
  input OUT_CONDITION_forward_428532_429426;
  input OUT_CONDITION_forward_428532_429517;
  input OUT_UNBOUNDED_forward_428532_428560;
  input OUT_UNBOUNDED_forward_428532_428681;
  input OUT_UNBOUNDED_forward_428532_429269;
  input OUT_UNBOUNDED_forward_428532_429430;
  input OUT_UNBOUNDED_forward_428532_429684;
  input OUT_UNBOUNDED_forward_428532_429685;
  input OUT_UNBOUNDED_forward_428532_429686;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE;
  output fuselector_BMEMORY_CTRLN_117_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_117_i0_STORE;
  output fuselector_BMEMORY_CTRLN_117_i1_LOAD;
  output fuselector_BMEMORY_CTRLN_117_i1_STORE;
  output selector_IN_UNBOUNDED_forward_428532_428560;
  output selector_IN_UNBOUNDED_forward_428532_428681;
  output selector_IN_UNBOUNDED_forward_428532_429269;
  output selector_IN_UNBOUNDED_forward_428532_429430;
  output selector_IN_UNBOUNDED_forward_428532_429684;
  output selector_IN_UNBOUNDED_forward_428532_429685;
  output selector_IN_UNBOUNDED_forward_428532_429686;
  output selector_MUX_101___internal_free_144_i0_0_0_0;
  output selector_MUX_101___internal_free_144_i0_0_0_1;
  output selector_MUX_102___internal_malloc_145_i0_0_0_0;
  output selector_MUX_102___internal_malloc_145_i0_0_0_1;
  output selector_MUX_122_reg_2_0_0_0;
  output selector_MUX_140_reg_36_0_0_0;
  output selector_MUX_172_reg_65_0_0_0;
  output selector_MUX_175_reg_68_0_0_0;
  output selector_MUX_176_reg_69_0_0_0;
  output selector_MUX_178_reg_70_0_0_0;
  output selector_MUX_179_reg_71_0_0_0;
  output selector_MUX_180_reg_72_0_0_0;
  output selector_MUX_181_reg_73_0_0_0;
  output selector_MUX_182_reg_74_0_0_0;
  output selector_MUX_183_reg_75_0_0_0;
  output selector_MUX_184_reg_76_0_0_0;
  output selector_MUX_188_reg_8_0_0_0;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0;
  output selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1;
  output selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0;
  output selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0;
  output selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0;
  output selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0;
  output selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1;
  output selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_15;
  output wrenable_reg_16;
  output wrenable_reg_17;
  output wrenable_reg_18;
  output wrenable_reg_19;
  output wrenable_reg_2;
  output wrenable_reg_20;
  output wrenable_reg_21;
  output wrenable_reg_22;
  output wrenable_reg_23;
  output wrenable_reg_24;
  output wrenable_reg_25;
  output wrenable_reg_26;
  output wrenable_reg_27;
  output wrenable_reg_28;
  output wrenable_reg_29;
  output wrenable_reg_3;
  output wrenable_reg_30;
  output wrenable_reg_31;
  output wrenable_reg_32;
  output wrenable_reg_33;
  output wrenable_reg_34;
  output wrenable_reg_35;
  output wrenable_reg_36;
  output wrenable_reg_37;
  output wrenable_reg_38;
  output wrenable_reg_39;
  output wrenable_reg_4;
  output wrenable_reg_40;
  output wrenable_reg_41;
  output wrenable_reg_42;
  output wrenable_reg_43;
  output wrenable_reg_44;
  output wrenable_reg_45;
  output wrenable_reg_46;
  output wrenable_reg_47;
  output wrenable_reg_48;
  output wrenable_reg_49;
  output wrenable_reg_5;
  output wrenable_reg_50;
  output wrenable_reg_51;
  output wrenable_reg_52;
  output wrenable_reg_53;
  output wrenable_reg_54;
  output wrenable_reg_55;
  output wrenable_reg_56;
  output wrenable_reg_57;
  output wrenable_reg_58;
  output wrenable_reg_59;
  output wrenable_reg_6;
  output wrenable_reg_60;
  output wrenable_reg_61;
  output wrenable_reg_62;
  output wrenable_reg_63;
  output wrenable_reg_64;
  output wrenable_reg_65;
  output wrenable_reg_66;
  output wrenable_reg_67;
  output wrenable_reg_68;
  output wrenable_reg_69;
  output wrenable_reg_7;
  output wrenable_reg_70;
  output wrenable_reg_71;
  output wrenable_reg_72;
  output wrenable_reg_73;
  output wrenable_reg_74;
  output wrenable_reg_75;
  output wrenable_reg_76;
  output wrenable_reg_77;
  output wrenable_reg_78;
  output wrenable_reg_79;
  output wrenable_reg_8;
  output wrenable_reg_80;
  output wrenable_reg_81;
  output wrenable_reg_82;
  output wrenable_reg_83;
  output wrenable_reg_84;
  output wrenable_reg_85;
  output wrenable_reg_86;
  output wrenable_reg_87;
  output wrenable_reg_88;
  output wrenable_reg_89;
  output wrenable_reg_9;
  output wrenable_reg_90;
  output wrenable_reg_91;
  parameter [6:0] S_3 = 7'd3,
    S_4 = 7'd4,
    S_5 = 7'd5,
    S_0 = 7'd0,
    S_1 = 7'd1,
    S_2 = 7'd2,
    S_12 = 7'd12,
    S_13 = 7'd13,
    S_14 = 7'd14,
    S_6 = 7'd6,
    S_7 = 7'd7,
    S_8 = 7'd8,
    S_9 = 7'd9,
    S_10 = 7'd10,
    S_11 = 7'd11,
    S_40 = 7'd40,
    S_41 = 7'd41,
    S_42 = 7'd42,
    S_15 = 7'd15,
    S_16 = 7'd16,
    S_17 = 7'd17,
    S_18 = 7'd18,
    S_19 = 7'd19,
    S_20 = 7'd20,
    S_21 = 7'd21,
    S_22 = 7'd22,
    S_23 = 7'd23,
    S_24 = 7'd24,
    S_25 = 7'd25,
    S_26 = 7'd26,
    S_27 = 7'd27,
    S_28 = 7'd28,
    S_29 = 7'd29,
    S_30 = 7'd30,
    S_31 = 7'd31,
    S_32 = 7'd32,
    S_33 = 7'd33,
    S_34 = 7'd34,
    S_35 = 7'd35,
    S_36 = 7'd36,
    S_37 = 7'd37,
    S_38 = 7'd38,
    S_39 = 7'd39,
    S_45 = 7'd45,
    S_46 = 7'd46,
    S_47 = 7'd47,
    S_43 = 7'd43,
    S_44 = 7'd44,
    S_72 = 7'd72,
    S_48 = 7'd48,
    S_49 = 7'd49,
    S_50 = 7'd50,
    S_51 = 7'd51,
    S_52 = 7'd52,
    S_53 = 7'd53,
    S_54 = 7'd54,
    S_55 = 7'd55,
    S_56 = 7'd56,
    S_57 = 7'd57,
    S_58 = 7'd58,
    S_59 = 7'd59,
    S_60 = 7'd60,
    S_61 = 7'd61,
    S_62 = 7'd62,
    S_63 = 7'd63,
    S_64 = 7'd64,
    S_65 = 7'd65,
    S_66 = 7'd66,
    S_67 = 7'd67,
    S_68 = 7'd68,
    S_69 = 7'd69,
    S_70 = 7'd70,
    S_71 = 7'd71,
    S_73 = 7'd73,
    S_74 = 7'd74,
    S_75 = 7'd75,
    S_76 = 7'd76,
    S_77 = 7'd77,
    S_78 = 7'd78,
    S_79 = 7'd79;
  reg [6:0] _present_state=S_3, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE;
  reg fuselector_BMEMORY_CTRLN_117_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_117_i0_STORE;
  reg fuselector_BMEMORY_CTRLN_117_i1_LOAD;
  reg fuselector_BMEMORY_CTRLN_117_i1_STORE;
  reg selector_IN_UNBOUNDED_forward_428532_428560;
  reg selector_IN_UNBOUNDED_forward_428532_428681;
  reg selector_IN_UNBOUNDED_forward_428532_429269;
  reg selector_IN_UNBOUNDED_forward_428532_429430;
  reg selector_IN_UNBOUNDED_forward_428532_429684;
  reg selector_IN_UNBOUNDED_forward_428532_429685;
  reg selector_IN_UNBOUNDED_forward_428532_429686;
  reg selector_MUX_101___internal_free_144_i0_0_0_0;
  reg selector_MUX_101___internal_free_144_i0_0_0_1;
  reg selector_MUX_102___internal_malloc_145_i0_0_0_0;
  reg selector_MUX_102___internal_malloc_145_i0_0_0_1;
  reg selector_MUX_122_reg_2_0_0_0;
  reg selector_MUX_140_reg_36_0_0_0;
  reg selector_MUX_172_reg_65_0_0_0;
  reg selector_MUX_175_reg_68_0_0_0;
  reg selector_MUX_176_reg_69_0_0_0;
  reg selector_MUX_178_reg_70_0_0_0;
  reg selector_MUX_179_reg_71_0_0_0;
  reg selector_MUX_180_reg_72_0_0_0;
  reg selector_MUX_181_reg_73_0_0_0;
  reg selector_MUX_182_reg_74_0_0_0;
  reg selector_MUX_183_reg_75_0_0_0;
  reg selector_MUX_184_reg_76_0_0_0;
  reg selector_MUX_188_reg_8_0_0_0;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0;
  reg selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1;
  reg selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0;
  reg selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0;
  reg selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0;
  reg selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0;
  reg selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1;
  reg selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_15;
  reg wrenable_reg_16;
  reg wrenable_reg_17;
  reg wrenable_reg_18;
  reg wrenable_reg_19;
  reg wrenable_reg_2;
  reg wrenable_reg_20;
  reg wrenable_reg_21;
  reg wrenable_reg_22;
  reg wrenable_reg_23;
  reg wrenable_reg_24;
  reg wrenable_reg_25;
  reg wrenable_reg_26;
  reg wrenable_reg_27;
  reg wrenable_reg_28;
  reg wrenable_reg_29;
  reg wrenable_reg_3;
  reg wrenable_reg_30;
  reg wrenable_reg_31;
  reg wrenable_reg_32;
  reg wrenable_reg_33;
  reg wrenable_reg_34;
  reg wrenable_reg_35;
  reg wrenable_reg_36;
  reg wrenable_reg_37;
  reg wrenable_reg_38;
  reg wrenable_reg_39;
  reg wrenable_reg_4;
  reg wrenable_reg_40;
  reg wrenable_reg_41;
  reg wrenable_reg_42;
  reg wrenable_reg_43;
  reg wrenable_reg_44;
  reg wrenable_reg_45;
  reg wrenable_reg_46;
  reg wrenable_reg_47;
  reg wrenable_reg_48;
  reg wrenable_reg_49;
  reg wrenable_reg_5;
  reg wrenable_reg_50;
  reg wrenable_reg_51;
  reg wrenable_reg_52;
  reg wrenable_reg_53;
  reg wrenable_reg_54;
  reg wrenable_reg_55;
  reg wrenable_reg_56;
  reg wrenable_reg_57;
  reg wrenable_reg_58;
  reg wrenable_reg_59;
  reg wrenable_reg_6;
  reg wrenable_reg_60;
  reg wrenable_reg_61;
  reg wrenable_reg_62;
  reg wrenable_reg_63;
  reg wrenable_reg_64;
  reg wrenable_reg_65;
  reg wrenable_reg_66;
  reg wrenable_reg_67;
  reg wrenable_reg_68;
  reg wrenable_reg_69;
  reg wrenable_reg_7;
  reg wrenable_reg_70;
  reg wrenable_reg_71;
  reg wrenable_reg_72;
  reg wrenable_reg_73;
  reg wrenable_reg_74;
  reg wrenable_reg_75;
  reg wrenable_reg_76;
  reg wrenable_reg_77;
  reg wrenable_reg_78;
  reg wrenable_reg_79;
  reg wrenable_reg_8;
  reg wrenable_reg_80;
  reg wrenable_reg_81;
  reg wrenable_reg_82;
  reg wrenable_reg_83;
  reg wrenable_reg_84;
  reg wrenable_reg_85;
  reg wrenable_reg_86;
  reg wrenable_reg_87;
  reg wrenable_reg_88;
  reg wrenable_reg_89;
  reg wrenable_reg_9;
  reg wrenable_reg_90;
  reg wrenable_reg_91;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_3;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_428560 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_428681 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_429269 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_429430 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_429684 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_429685 = 1'b0;
    selector_IN_UNBOUNDED_forward_428532_429686 = 1'b0;
    selector_MUX_101___internal_free_144_i0_0_0_0 = 1'b0;
    selector_MUX_101___internal_free_144_i0_0_0_1 = 1'b0;
    selector_MUX_102___internal_malloc_145_i0_0_0_0 = 1'b0;
    selector_MUX_102___internal_malloc_145_i0_0_0_1 = 1'b0;
    selector_MUX_122_reg_2_0_0_0 = 1'b0;
    selector_MUX_140_reg_36_0_0_0 = 1'b0;
    selector_MUX_172_reg_65_0_0_0 = 1'b0;
    selector_MUX_175_reg_68_0_0_0 = 1'b0;
    selector_MUX_176_reg_69_0_0_0 = 1'b0;
    selector_MUX_178_reg_70_0_0_0 = 1'b0;
    selector_MUX_179_reg_71_0_0_0 = 1'b0;
    selector_MUX_180_reg_72_0_0_0 = 1'b0;
    selector_MUX_181_reg_73_0_0_0 = 1'b0;
    selector_MUX_182_reg_74_0_0_0 = 1'b0;
    selector_MUX_183_reg_75_0_0_0 = 1'b0;
    selector_MUX_184_reg_76_0_0_0 = 1'b0;
    selector_MUX_188_reg_8_0_0_0 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 = 1'b0;
    selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 = 1'b0;
    selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b0;
    selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0 = 1'b0;
    selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 = 1'b0;
    selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b0;
    selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b0;
    selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_15 = 1'b0;
    wrenable_reg_16 = 1'b0;
    wrenable_reg_17 = 1'b0;
    wrenable_reg_18 = 1'b0;
    wrenable_reg_19 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_20 = 1'b0;
    wrenable_reg_21 = 1'b0;
    wrenable_reg_22 = 1'b0;
    wrenable_reg_23 = 1'b0;
    wrenable_reg_24 = 1'b0;
    wrenable_reg_25 = 1'b0;
    wrenable_reg_26 = 1'b0;
    wrenable_reg_27 = 1'b0;
    wrenable_reg_28 = 1'b0;
    wrenable_reg_29 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_30 = 1'b0;
    wrenable_reg_31 = 1'b0;
    wrenable_reg_32 = 1'b0;
    wrenable_reg_33 = 1'b0;
    wrenable_reg_34 = 1'b0;
    wrenable_reg_35 = 1'b0;
    wrenable_reg_36 = 1'b0;
    wrenable_reg_37 = 1'b0;
    wrenable_reg_38 = 1'b0;
    wrenable_reg_39 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_40 = 1'b0;
    wrenable_reg_41 = 1'b0;
    wrenable_reg_42 = 1'b0;
    wrenable_reg_43 = 1'b0;
    wrenable_reg_44 = 1'b0;
    wrenable_reg_45 = 1'b0;
    wrenable_reg_46 = 1'b0;
    wrenable_reg_47 = 1'b0;
    wrenable_reg_48 = 1'b0;
    wrenable_reg_49 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_50 = 1'b0;
    wrenable_reg_51 = 1'b0;
    wrenable_reg_52 = 1'b0;
    wrenable_reg_53 = 1'b0;
    wrenable_reg_54 = 1'b0;
    wrenable_reg_55 = 1'b0;
    wrenable_reg_56 = 1'b0;
    wrenable_reg_57 = 1'b0;
    wrenable_reg_58 = 1'b0;
    wrenable_reg_59 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_60 = 1'b0;
    wrenable_reg_61 = 1'b0;
    wrenable_reg_62 = 1'b0;
    wrenable_reg_63 = 1'b0;
    wrenable_reg_64 = 1'b0;
    wrenable_reg_65 = 1'b0;
    wrenable_reg_66 = 1'b0;
    wrenable_reg_67 = 1'b0;
    wrenable_reg_68 = 1'b0;
    wrenable_reg_69 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_70 = 1'b0;
    wrenable_reg_71 = 1'b0;
    wrenable_reg_72 = 1'b0;
    wrenable_reg_73 = 1'b0;
    wrenable_reg_74 = 1'b0;
    wrenable_reg_75 = 1'b0;
    wrenable_reg_76 = 1'b0;
    wrenable_reg_77 = 1'b0;
    wrenable_reg_78 = 1'b0;
    wrenable_reg_79 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_80 = 1'b0;
    wrenable_reg_81 = 1'b0;
    wrenable_reg_82 = 1'b0;
    wrenable_reg_83 = 1'b0;
    wrenable_reg_84 = 1'b0;
    wrenable_reg_85 = 1'b0;
    wrenable_reg_86 = 1'b0;
    wrenable_reg_87 = 1'b0;
    wrenable_reg_88 = 1'b0;
    wrenable_reg_89 = 1'b0;
    wrenable_reg_9 = 1'b0;
    wrenable_reg_90 = 1'b0;
    wrenable_reg_91 = 1'b0;
    case (_present_state)
      S_3 :
        if(start_port == 1'b1)
        begin
          selector_IN_UNBOUNDED_forward_428532_428560 = 1'b1;
          selector_MUX_102___internal_malloc_145_i0_0_0_1 = 1'b1;
          wrenable_reg_0 = OUT_UNBOUNDED_forward_428532_428560;
          wrenable_reg_1 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_428560 == 1'b0)
            begin
              _next_state = S_4;
            end
          else
            begin
              _next_state = S_5;
            end
        end
        else
        begin
          _next_state = S_3;
        end
      S_4 :
        begin
          selector_MUX_102___internal_malloc_145_i0_0_0_1 = 1'b1;
          wrenable_reg_0 = OUT_UNBOUNDED_forward_428532_428560;
          if (OUT_UNBOUNDED_forward_428532_428560 == 1'b0)
            begin
              _next_state = S_4;
            end
          else
            begin
              _next_state = S_5;
            end
        end
      S_5 :
        begin
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          _next_state = S_0;
        end
      S_0 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          selector_MUX_122_reg_2_0_0_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 = 1'b1;
          selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          _next_state = S_1;
        end
      S_1 :
        begin
          wrenable_reg_6 = 1'b1;
          _next_state = S_2;
        end
      S_2 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          if (OUT_CONDITION_forward_428532_428556 == 1'b1)
            begin
              _next_state = S_12;
            end
          else
            begin
              _next_state = S_0;
            end
        end
      S_12 :
        begin
          selector_IN_UNBOUNDED_forward_428532_428681 = 1'b1;
          selector_MUX_102___internal_malloc_145_i0_0_0_0 = 1'b1;
          wrenable_reg_7 = OUT_UNBOUNDED_forward_428532_428681;
          if (OUT_UNBOUNDED_forward_428532_428681 == 1'b0)
            begin
              _next_state = S_13;
            end
          else
            begin
              _next_state = S_14;
            end
        end
      S_13 :
        begin
          selector_MUX_102___internal_malloc_145_i0_0_0_0 = 1'b1;
          wrenable_reg_7 = OUT_UNBOUNDED_forward_428532_428681;
          if (OUT_UNBOUNDED_forward_428532_428681 == 1'b0)
            begin
              _next_state = S_13;
            end
          else
            begin
              _next_state = S_14;
            end
        end
      S_14 :
        begin
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_6;
        end
      S_6 :
        begin
          selector_MUX_188_reg_8_0_0_0 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_16 = 1'b1;
          wrenable_reg_17 = 1'b1;
          wrenable_reg_18 = 1'b1;
          wrenable_reg_19 = 1'b1;
          wrenable_reg_20 = 1'b1;
          wrenable_reg_21 = 1'b1;
          wrenable_reg_22 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_24 = 1'b1;
          wrenable_reg_25 = 1'b1;
          wrenable_reg_26 = 1'b1;
          wrenable_reg_8 = 1'b1;
          _next_state = S_7;
        end
      S_7 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD = 1'b1;
          wrenable_reg_27 = 1'b1;
          wrenable_reg_28 = 1'b1;
          wrenable_reg_29 = 1'b1;
          wrenable_reg_30 = 1'b1;
          wrenable_reg_31 = 1'b1;
          wrenable_reg_32 = 1'b1;
          wrenable_reg_33 = 1'b1;
          wrenable_reg_34 = 1'b1;
          _next_state = S_8;
        end
      S_8 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_9;
        end
      S_9 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_10;
        end
      S_10 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_11;
        end
      S_11 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          if (OUT_CONDITION_forward_428532_428677 == 1'b1)
            begin
              _next_state = S_40;
            end
          else
            begin
              _next_state = S_6;
            end
        end
      S_40 :
        begin
          selector_IN_UNBOUNDED_forward_428532_429269 = 1'b1;
          selector_MUX_102___internal_malloc_145_i0_0_0_0 = 1'b1;
          wrenable_reg_35 = OUT_UNBOUNDED_forward_428532_429269;
          if (OUT_UNBOUNDED_forward_428532_429269 == 1'b0)
            begin
              _next_state = S_41;
            end
          else
            begin
              _next_state = S_42;
            end
        end
      S_41 :
        begin
          selector_MUX_102___internal_malloc_145_i0_0_0_0 = 1'b1;
          wrenable_reg_35 = OUT_UNBOUNDED_forward_428532_429269;
          if (OUT_UNBOUNDED_forward_428532_429269 == 1'b0)
            begin
              _next_state = S_41;
            end
          else
            begin
              _next_state = S_42;
            end
        end
      S_42 :
        begin
          wrenable_reg_36 = 1'b1;
          wrenable_reg_37 = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          selector_MUX_140_reg_36_0_0_0 = 1'b1;
          wrenable_reg_36 = 1'b1;
          wrenable_reg_38 = 1'b1;
          wrenable_reg_39 = 1'b1;
          wrenable_reg_40 = 1'b1;
          wrenable_reg_41 = 1'b1;
          wrenable_reg_42 = 1'b1;
          wrenable_reg_43 = 1'b1;
          wrenable_reg_44 = 1'b1;
          wrenable_reg_45 = 1'b1;
          wrenable_reg_46 = 1'b1;
          wrenable_reg_47 = 1'b1;
          wrenable_reg_48 = 1'b1;
          wrenable_reg_49 = 1'b1;
          wrenable_reg_50 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_54 = 1'b1;
          wrenable_reg_55 = 1'b1;
          _next_state = S_16;
        end
      S_16 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_17;
        end
      S_17 :
        begin
          wrenable_reg_56 = 1'b1;
          _next_state = S_18;
        end
      S_18 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          _next_state = S_19;
        end
      S_19 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_20;
        end
      S_20 :
        begin
          wrenable_reg_57 = 1'b1;
          _next_state = S_21;
        end
      S_21 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_22;
        end
      S_22 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_23;
        end
      S_23 :
        begin
          wrenable_reg_58 = 1'b1;
          _next_state = S_24;
        end
      S_24 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          _next_state = S_25;
        end
      S_25 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_26;
        end
      S_26 :
        begin
          wrenable_reg_59 = 1'b1;
          _next_state = S_27;
        end
      S_27 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          _next_state = S_28;
        end
      S_28 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_29;
        end
      S_29 :
        begin
          wrenable_reg_60 = 1'b1;
          _next_state = S_30;
        end
      S_30 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_31;
        end
      S_31 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_32;
        end
      S_32 :
        begin
          wrenable_reg_61 = 1'b1;
          _next_state = S_33;
        end
      S_33 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          _next_state = S_34;
        end
      S_34 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_35;
        end
      S_35 :
        begin
          wrenable_reg_62 = 1'b1;
          _next_state = S_36;
        end
      S_36 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          _next_state = S_37;
        end
      S_37 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_38;
        end
      S_38 :
        begin
          wrenable_reg_63 = 1'b1;
          _next_state = S_39;
        end
      S_39 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          if (OUT_CONDITION_forward_428532_429265 == 1'b1)
            begin
              _next_state = S_45;
            end
          else
            begin
              _next_state = S_15;
            end
        end
      S_45 :
        begin
          selector_IN_UNBOUNDED_forward_428532_429430 = 1'b1;
          wrenable_reg_64 = OUT_UNBOUNDED_forward_428532_429430;
          if (OUT_UNBOUNDED_forward_428532_429430 == 1'b0)
            begin
              _next_state = S_46;
            end
          else
            begin
              _next_state = S_47;
            end
        end
      S_46 :
        begin
          wrenable_reg_64 = OUT_UNBOUNDED_forward_428532_429430;
          if (OUT_UNBOUNDED_forward_428532_429430 == 1'b0)
            begin
              _next_state = S_46;
            end
          else
            begin
              _next_state = S_47;
            end
        end
      S_47 :
        begin
          wrenable_reg_65 = 1'b1;
          wrenable_reg_66 = 1'b1;
          _next_state = S_43;
        end
      S_43 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_172_reg_65_0_0_0 = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1 = 1'b1;
          selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0 = 1'b1;
          wrenable_reg_65 = 1'b1;
          wrenable_reg_67 = 1'b1;
          _next_state = S_44;
        end
      S_44 :
        begin
          if (OUT_CONDITION_forward_428532_429426 == 1'b1)
            begin
              _next_state = S_43;
            end
          else
            begin
              _next_state = S_72;
            end
        end
      S_72 :
        begin
          wrenable_reg_68 = 1'b1;
          wrenable_reg_69 = 1'b1;
          wrenable_reg_70 = 1'b1;
          wrenable_reg_71 = 1'b1;
          wrenable_reg_72 = 1'b1;
          wrenable_reg_73 = 1'b1;
          wrenable_reg_74 = 1'b1;
          wrenable_reg_75 = 1'b1;
          wrenable_reg_76 = 1'b1;
          wrenable_reg_77 = 1'b1;
          wrenable_reg_78 = 1'b1;
          wrenable_reg_79 = 1'b1;
          wrenable_reg_80 = 1'b1;
          wrenable_reg_81 = 1'b1;
          wrenable_reg_82 = 1'b1;
          wrenable_reg_83 = 1'b1;
          _next_state = S_48;
        end
      S_48 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          selector_MUX_184_reg_76_0_0_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4 = 1'b1;
          wrenable_reg_76 = 1'b1;
          wrenable_reg_84 = 1'b1;
          wrenable_reg_85 = 1'b1;
          wrenable_reg_86 = 1'b1;
          wrenable_reg_87 = 1'b1;
          wrenable_reg_88 = 1'b1;
          wrenable_reg_89 = 1'b1;
          wrenable_reg_90 = 1'b1;
          wrenable_reg_91 = 1'b1;
          _next_state = S_49;
        end
      S_49 :
        begin
          selector_MUX_183_reg_75_0_0_0 = 1'b1;
          wrenable_reg_75 = 1'b1;
          _next_state = S_50;
        end
      S_50 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          _next_state = S_51;
        end
      S_51 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_52;
        end
      S_52 :
        begin
          selector_MUX_182_reg_74_0_0_0 = 1'b1;
          wrenable_reg_74 = 1'b1;
          _next_state = S_53;
        end
      S_53 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1 = 1'b1;
          selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1 = 1'b1;
          _next_state = S_54;
        end
      S_54 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0 = 1'b1;
          _next_state = S_55;
        end
      S_55 :
        begin
          selector_MUX_181_reg_73_0_0_0 = 1'b1;
          wrenable_reg_73 = 1'b1;
          _next_state = S_56;
        end
      S_56 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          _next_state = S_57;
        end
      S_57 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_58;
        end
      S_58 :
        begin
          selector_MUX_180_reg_72_0_0_0 = 1'b1;
          wrenable_reg_72 = 1'b1;
          _next_state = S_59;
        end
      S_59 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3 = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          _next_state = S_60;
        end
      S_60 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4 = 1'b1;
          _next_state = S_61;
        end
      S_61 :
        begin
          selector_MUX_179_reg_71_0_0_0 = 1'b1;
          wrenable_reg_71 = 1'b1;
          _next_state = S_62;
        end
      S_62 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2 = 1'b1;
          selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1 = 1'b1;
          _next_state = S_63;
        end
      S_63 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_64;
        end
      S_64 :
        begin
          selector_MUX_178_reg_70_0_0_0 = 1'b1;
          wrenable_reg_70 = 1'b1;
          _next_state = S_65;
        end
      S_65 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_STORE = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0 = 1'b1;
          selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1 = 1'b1;
          _next_state = S_66;
        end
      S_66 :
        begin
          fuselector_BMEMORY_CTRLN_117_i0_LOAD = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0 = 1'b1;
          selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4 = 1'b1;
          _next_state = S_67;
        end
      S_67 :
        begin
          selector_MUX_176_reg_69_0_0_0 = 1'b1;
          wrenable_reg_69 = 1'b1;
          _next_state = S_68;
        end
      S_68 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          _next_state = S_69;
        end
      S_69 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_LOAD = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1 = 1'b1;
          selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0 = 1'b1;
          _next_state = S_70;
        end
      S_70 :
        begin
          selector_MUX_175_reg_68_0_0_0 = 1'b1;
          wrenable_reg_68 = 1'b1;
          _next_state = S_71;
        end
      S_71 :
        begin
          fuselector_BMEMORY_CTRLN_117_i1_STORE = 1'b1;
          selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0 = 1'b1;
          selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0 = 1'b1;
          if (OUT_CONDITION_forward_428532_429517 == 1'b1)
            begin
              _next_state = S_73;
            end
          else
            begin
              _next_state = S_48;
            end
        end
      S_73 :
        begin
          selector_IN_UNBOUNDED_forward_428532_429684 = 1'b1;
          selector_MUX_101___internal_free_144_i0_0_0_1 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_429684 == 1'b0)
            begin
              _next_state = S_74;
            end
          else
            begin
              _next_state = S_75;
            end
        end
      S_74 :
        begin
          selector_MUX_101___internal_free_144_i0_0_0_1 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_429684 == 1'b0)
            begin
              _next_state = S_74;
            end
          else
            begin
              _next_state = S_75;
            end
        end
      S_75 :
        begin
          selector_IN_UNBOUNDED_forward_428532_429685 = 1'b1;
          selector_MUX_101___internal_free_144_i0_0_0_0 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_429685 == 1'b0)
            begin
              _next_state = S_76;
            end
          else
            begin
              _next_state = S_77;
            end
        end
      S_76 :
        begin
          selector_MUX_101___internal_free_144_i0_0_0_0 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_429685 == 1'b0)
            begin
              _next_state = S_76;
            end
          else
            begin
              _next_state = S_77;
            end
        end
      S_77 :
        begin
          selector_IN_UNBOUNDED_forward_428532_429686 = 1'b1;
          if (OUT_UNBOUNDED_forward_428532_429686 == 1'b0)
            begin
              _next_state = S_78;
            end
          else
            begin
              _next_state = S_79;
              done_port = 1'b1;
            end
        end
      S_78 :
        begin
          if (OUT_UNBOUNDED_forward_428532_429686 == 1'b0)
            begin
              _next_state = S_78;
            end
          else
            begin
              _next_state = S_79;
              done_port = 1'b1;
            end
        end
      S_79 :
        begin
          _next_state = S_3;
        end
      default :
        begin
          _next_state = S_3;
        end
    endcase
  end
endmodule

// Top component for forward
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module _forward(clock,
  reset,
  start_port,
  done_port,
  P0,
  return_port,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  S_data_ram_size,
  M_Rdata_ram,
  M_DataRdy,
  Sin_Rdata_ram,
  Sin_DataRdy,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Sout_Rdata_ram,
  Sout_DataRdy,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] P0;
  input [1:0] S_oe_ram;
  input [1:0] S_we_ram;
  input [63:0] S_addr_ram;
  input [63:0] S_Wdata_ram;
  input [11:0] S_data_ram_size;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [63:0] Sin_Rdata_ram;
  input [1:0] Sin_DataRdy;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [63:0] Min_Wdata_ram;
  input [11:0] Min_data_ram_size;
  // OUT
  output done_port;
  output [31:0] return_port;
  output [63:0] Sout_Rdata_ram;
  output [1:0] Sout_DataRdy;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  // Component and signal declarations
  wire OUT_CONDITION_forward_428532_428556;
  wire OUT_CONDITION_forward_428532_428677;
  wire OUT_CONDITION_forward_428532_429265;
  wire OUT_CONDITION_forward_428532_429426;
  wire OUT_CONDITION_forward_428532_429517;
  wire OUT_UNBOUNDED_forward_428532_428560;
  wire OUT_UNBOUNDED_forward_428532_428681;
  wire OUT_UNBOUNDED_forward_428532_429269;
  wire OUT_UNBOUNDED_forward_428532_429430;
  wire OUT_UNBOUNDED_forward_428532_429684;
  wire OUT_UNBOUNDED_forward_428532_429685;
  wire OUT_UNBOUNDED_forward_428532_429686;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE;
  wire fuselector_BMEMORY_CTRLN_117_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_117_i0_STORE;
  wire fuselector_BMEMORY_CTRLN_117_i1_LOAD;
  wire fuselector_BMEMORY_CTRLN_117_i1_STORE;
  wire selector_IN_UNBOUNDED_forward_428532_428560;
  wire selector_IN_UNBOUNDED_forward_428532_428681;
  wire selector_IN_UNBOUNDED_forward_428532_429269;
  wire selector_IN_UNBOUNDED_forward_428532_429430;
  wire selector_IN_UNBOUNDED_forward_428532_429684;
  wire selector_IN_UNBOUNDED_forward_428532_429685;
  wire selector_IN_UNBOUNDED_forward_428532_429686;
  wire selector_MUX_101___internal_free_144_i0_0_0_0;
  wire selector_MUX_101___internal_free_144_i0_0_0_1;
  wire selector_MUX_102___internal_malloc_145_i0_0_0_0;
  wire selector_MUX_102___internal_malloc_145_i0_0_0_1;
  wire selector_MUX_122_reg_2_0_0_0;
  wire selector_MUX_140_reg_36_0_0_0;
  wire selector_MUX_172_reg_65_0_0_0;
  wire selector_MUX_175_reg_68_0_0_0;
  wire selector_MUX_176_reg_69_0_0_0;
  wire selector_MUX_178_reg_70_0_0_0;
  wire selector_MUX_179_reg_71_0_0_0;
  wire selector_MUX_180_reg_72_0_0_0;
  wire selector_MUX_181_reg_73_0_0_0;
  wire selector_MUX_182_reg_74_0_0_0;
  wire selector_MUX_183_reg_75_0_0_0;
  wire selector_MUX_184_reg_76_0_0_0;
  wire selector_MUX_188_reg_8_0_0_0;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0;
  wire selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1;
  wire selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0;
  wire selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0;
  wire selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0;
  wire selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0;
  wire selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1;
  wire selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_15;
  wire wrenable_reg_16;
  wire wrenable_reg_17;
  wire wrenable_reg_18;
  wire wrenable_reg_19;
  wire wrenable_reg_2;
  wire wrenable_reg_20;
  wire wrenable_reg_21;
  wire wrenable_reg_22;
  wire wrenable_reg_23;
  wire wrenable_reg_24;
  wire wrenable_reg_25;
  wire wrenable_reg_26;
  wire wrenable_reg_27;
  wire wrenable_reg_28;
  wire wrenable_reg_29;
  wire wrenable_reg_3;
  wire wrenable_reg_30;
  wire wrenable_reg_31;
  wire wrenable_reg_32;
  wire wrenable_reg_33;
  wire wrenable_reg_34;
  wire wrenable_reg_35;
  wire wrenable_reg_36;
  wire wrenable_reg_37;
  wire wrenable_reg_38;
  wire wrenable_reg_39;
  wire wrenable_reg_4;
  wire wrenable_reg_40;
  wire wrenable_reg_41;
  wire wrenable_reg_42;
  wire wrenable_reg_43;
  wire wrenable_reg_44;
  wire wrenable_reg_45;
  wire wrenable_reg_46;
  wire wrenable_reg_47;
  wire wrenable_reg_48;
  wire wrenable_reg_49;
  wire wrenable_reg_5;
  wire wrenable_reg_50;
  wire wrenable_reg_51;
  wire wrenable_reg_52;
  wire wrenable_reg_53;
  wire wrenable_reg_54;
  wire wrenable_reg_55;
  wire wrenable_reg_56;
  wire wrenable_reg_57;
  wire wrenable_reg_58;
  wire wrenable_reg_59;
  wire wrenable_reg_6;
  wire wrenable_reg_60;
  wire wrenable_reg_61;
  wire wrenable_reg_62;
  wire wrenable_reg_63;
  wire wrenable_reg_64;
  wire wrenable_reg_65;
  wire wrenable_reg_66;
  wire wrenable_reg_67;
  wire wrenable_reg_68;
  wire wrenable_reg_69;
  wire wrenable_reg_7;
  wire wrenable_reg_70;
  wire wrenable_reg_71;
  wire wrenable_reg_72;
  wire wrenable_reg_73;
  wire wrenable_reg_74;
  wire wrenable_reg_75;
  wire wrenable_reg_76;
  wire wrenable_reg_77;
  wire wrenable_reg_78;
  wire wrenable_reg_79;
  wire wrenable_reg_8;
  wire wrenable_reg_80;
  wire wrenable_reg_81;
  wire wrenable_reg_82;
  wire wrenable_reg_83;
  wire wrenable_reg_84;
  wire wrenable_reg_85;
  wire wrenable_reg_86;
  wire wrenable_reg_87;
  wire wrenable_reg_88;
  wire wrenable_reg_89;
  wire wrenable_reg_9;
  wire wrenable_reg_90;
  wire wrenable_reg_91;
  
  controller_forward Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE),
    .fuselector_BMEMORY_CTRLN_117_i0_LOAD(fuselector_BMEMORY_CTRLN_117_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_117_i0_STORE(fuselector_BMEMORY_CTRLN_117_i0_STORE),
    .fuselector_BMEMORY_CTRLN_117_i1_LOAD(fuselector_BMEMORY_CTRLN_117_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_117_i1_STORE(fuselector_BMEMORY_CTRLN_117_i1_STORE),
    .selector_IN_UNBOUNDED_forward_428532_428560(selector_IN_UNBOUNDED_forward_428532_428560),
    .selector_IN_UNBOUNDED_forward_428532_428681(selector_IN_UNBOUNDED_forward_428532_428681),
    .selector_IN_UNBOUNDED_forward_428532_429269(selector_IN_UNBOUNDED_forward_428532_429269),
    .selector_IN_UNBOUNDED_forward_428532_429430(selector_IN_UNBOUNDED_forward_428532_429430),
    .selector_IN_UNBOUNDED_forward_428532_429684(selector_IN_UNBOUNDED_forward_428532_429684),
    .selector_IN_UNBOUNDED_forward_428532_429685(selector_IN_UNBOUNDED_forward_428532_429685),
    .selector_IN_UNBOUNDED_forward_428532_429686(selector_IN_UNBOUNDED_forward_428532_429686),
    .selector_MUX_101___internal_free_144_i0_0_0_0(selector_MUX_101___internal_free_144_i0_0_0_0),
    .selector_MUX_101___internal_free_144_i0_0_0_1(selector_MUX_101___internal_free_144_i0_0_0_1),
    .selector_MUX_102___internal_malloc_145_i0_0_0_0(selector_MUX_102___internal_malloc_145_i0_0_0_0),
    .selector_MUX_102___internal_malloc_145_i0_0_0_1(selector_MUX_102___internal_malloc_145_i0_0_0_1),
    .selector_MUX_122_reg_2_0_0_0(selector_MUX_122_reg_2_0_0_0),
    .selector_MUX_140_reg_36_0_0_0(selector_MUX_140_reg_36_0_0_0),
    .selector_MUX_172_reg_65_0_0_0(selector_MUX_172_reg_65_0_0_0),
    .selector_MUX_175_reg_68_0_0_0(selector_MUX_175_reg_68_0_0_0),
    .selector_MUX_176_reg_69_0_0_0(selector_MUX_176_reg_69_0_0_0),
    .selector_MUX_178_reg_70_0_0_0(selector_MUX_178_reg_70_0_0_0),
    .selector_MUX_179_reg_71_0_0_0(selector_MUX_179_reg_71_0_0_0),
    .selector_MUX_180_reg_72_0_0_0(selector_MUX_180_reg_72_0_0_0),
    .selector_MUX_181_reg_73_0_0_0(selector_MUX_181_reg_73_0_0_0),
    .selector_MUX_182_reg_74_0_0_0(selector_MUX_182_reg_74_0_0_0),
    .selector_MUX_183_reg_75_0_0_0(selector_MUX_183_reg_75_0_0_0),
    .selector_MUX_184_reg_76_0_0_0(selector_MUX_184_reg_76_0_0_0),
    .selector_MUX_188_reg_8_0_0_0(selector_MUX_188_reg_8_0_0_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0),
    .selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0),
    .selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1),
    .selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0(selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_31(wrenable_reg_31),
    .wrenable_reg_32(wrenable_reg_32),
    .wrenable_reg_33(wrenable_reg_33),
    .wrenable_reg_34(wrenable_reg_34),
    .wrenable_reg_35(wrenable_reg_35),
    .wrenable_reg_36(wrenable_reg_36),
    .wrenable_reg_37(wrenable_reg_37),
    .wrenable_reg_38(wrenable_reg_38),
    .wrenable_reg_39(wrenable_reg_39),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_40(wrenable_reg_40),
    .wrenable_reg_41(wrenable_reg_41),
    .wrenable_reg_42(wrenable_reg_42),
    .wrenable_reg_43(wrenable_reg_43),
    .wrenable_reg_44(wrenable_reg_44),
    .wrenable_reg_45(wrenable_reg_45),
    .wrenable_reg_46(wrenable_reg_46),
    .wrenable_reg_47(wrenable_reg_47),
    .wrenable_reg_48(wrenable_reg_48),
    .wrenable_reg_49(wrenable_reg_49),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_50(wrenable_reg_50),
    .wrenable_reg_51(wrenable_reg_51),
    .wrenable_reg_52(wrenable_reg_52),
    .wrenable_reg_53(wrenable_reg_53),
    .wrenable_reg_54(wrenable_reg_54),
    .wrenable_reg_55(wrenable_reg_55),
    .wrenable_reg_56(wrenable_reg_56),
    .wrenable_reg_57(wrenable_reg_57),
    .wrenable_reg_58(wrenable_reg_58),
    .wrenable_reg_59(wrenable_reg_59),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_60(wrenable_reg_60),
    .wrenable_reg_61(wrenable_reg_61),
    .wrenable_reg_62(wrenable_reg_62),
    .wrenable_reg_63(wrenable_reg_63),
    .wrenable_reg_64(wrenable_reg_64),
    .wrenable_reg_65(wrenable_reg_65),
    .wrenable_reg_66(wrenable_reg_66),
    .wrenable_reg_67(wrenable_reg_67),
    .wrenable_reg_68(wrenable_reg_68),
    .wrenable_reg_69(wrenable_reg_69),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_70(wrenable_reg_70),
    .wrenable_reg_71(wrenable_reg_71),
    .wrenable_reg_72(wrenable_reg_72),
    .wrenable_reg_73(wrenable_reg_73),
    .wrenable_reg_74(wrenable_reg_74),
    .wrenable_reg_75(wrenable_reg_75),
    .wrenable_reg_76(wrenable_reg_76),
    .wrenable_reg_77(wrenable_reg_77),
    .wrenable_reg_78(wrenable_reg_78),
    .wrenable_reg_79(wrenable_reg_79),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_80(wrenable_reg_80),
    .wrenable_reg_81(wrenable_reg_81),
    .wrenable_reg_82(wrenable_reg_82),
    .wrenable_reg_83(wrenable_reg_83),
    .wrenable_reg_84(wrenable_reg_84),
    .wrenable_reg_85(wrenable_reg_85),
    .wrenable_reg_86(wrenable_reg_86),
    .wrenable_reg_87(wrenable_reg_87),
    .wrenable_reg_88(wrenable_reg_88),
    .wrenable_reg_89(wrenable_reg_89),
    .wrenable_reg_9(wrenable_reg_9),
    .wrenable_reg_90(wrenable_reg_90),
    .wrenable_reg_91(wrenable_reg_91),
    .OUT_CONDITION_forward_428532_428556(OUT_CONDITION_forward_428532_428556),
    .OUT_CONDITION_forward_428532_428677(OUT_CONDITION_forward_428532_428677),
    .OUT_CONDITION_forward_428532_429265(OUT_CONDITION_forward_428532_429265),
    .OUT_CONDITION_forward_428532_429426(OUT_CONDITION_forward_428532_429426),
    .OUT_CONDITION_forward_428532_429517(OUT_CONDITION_forward_428532_429517),
    .OUT_UNBOUNDED_forward_428532_428560(OUT_UNBOUNDED_forward_428532_428560),
    .OUT_UNBOUNDED_forward_428532_428681(OUT_UNBOUNDED_forward_428532_428681),
    .OUT_UNBOUNDED_forward_428532_429269(OUT_UNBOUNDED_forward_428532_429269),
    .OUT_UNBOUNDED_forward_428532_429430(OUT_UNBOUNDED_forward_428532_429430),
    .OUT_UNBOUNDED_forward_428532_429684(OUT_UNBOUNDED_forward_428532_429684),
    .OUT_UNBOUNDED_forward_428532_429685(OUT_UNBOUNDED_forward_428532_429685),
    .OUT_UNBOUNDED_forward_428532_429686(OUT_UNBOUNDED_forward_428532_429686),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_forward #(.MEM_var_394369_428532(524288),
    .MEM_var_394372_428532(524288),
    .MEM_var_394377_428532(1048576),
    .MEM_var_395271_428532(524288),
    .MEM_var_428696_428532(524288)) Datapath_i (.return_port(return_port),
    .Sout_Rdata_ram(Sout_Rdata_ram),
    .Sout_DataRdy(Sout_DataRdy),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION_forward_428532_428556(OUT_CONDITION_forward_428532_428556),
    .OUT_CONDITION_forward_428532_428677(OUT_CONDITION_forward_428532_428677),
    .OUT_CONDITION_forward_428532_429265(OUT_CONDITION_forward_428532_429265),
    .OUT_CONDITION_forward_428532_429426(OUT_CONDITION_forward_428532_429426),
    .OUT_CONDITION_forward_428532_429517(OUT_CONDITION_forward_428532_429517),
    .OUT_UNBOUNDED_forward_428532_428560(OUT_UNBOUNDED_forward_428532_428560),
    .OUT_UNBOUNDED_forward_428532_428681(OUT_UNBOUNDED_forward_428532_428681),
    .OUT_UNBOUNDED_forward_428532_429269(OUT_UNBOUNDED_forward_428532_429269),
    .OUT_UNBOUNDED_forward_428532_429430(OUT_UNBOUNDED_forward_428532_429430),
    .OUT_UNBOUNDED_forward_428532_429684(OUT_UNBOUNDED_forward_428532_429684),
    .OUT_UNBOUNDED_forward_428532_429685(OUT_UNBOUNDED_forward_428532_429685),
    .OUT_UNBOUNDED_forward_428532_429686(OUT_UNBOUNDED_forward_428532_429686),
    .clock(clock),
    .reset(reset),
    .in_port_P0(P0),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .S_data_ram_size(S_data_ram_size),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .Sin_DataRdy(Sin_DataRdy),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i2_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i3_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i4_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i5_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i6_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i7_STORE),
    .fuselector_BMEMORY_CTRLN_117_i0_LOAD(fuselector_BMEMORY_CTRLN_117_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_117_i0_STORE(fuselector_BMEMORY_CTRLN_117_i0_STORE),
    .fuselector_BMEMORY_CTRLN_117_i1_LOAD(fuselector_BMEMORY_CTRLN_117_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_117_i1_STORE(fuselector_BMEMORY_CTRLN_117_i1_STORE),
    .selector_IN_UNBOUNDED_forward_428532_428560(selector_IN_UNBOUNDED_forward_428532_428560),
    .selector_IN_UNBOUNDED_forward_428532_428681(selector_IN_UNBOUNDED_forward_428532_428681),
    .selector_IN_UNBOUNDED_forward_428532_429269(selector_IN_UNBOUNDED_forward_428532_429269),
    .selector_IN_UNBOUNDED_forward_428532_429430(selector_IN_UNBOUNDED_forward_428532_429430),
    .selector_IN_UNBOUNDED_forward_428532_429684(selector_IN_UNBOUNDED_forward_428532_429684),
    .selector_IN_UNBOUNDED_forward_428532_429685(selector_IN_UNBOUNDED_forward_428532_429685),
    .selector_IN_UNBOUNDED_forward_428532_429686(selector_IN_UNBOUNDED_forward_428532_429686),
    .selector_MUX_101___internal_free_144_i0_0_0_0(selector_MUX_101___internal_free_144_i0_0_0_0),
    .selector_MUX_101___internal_free_144_i0_0_0_1(selector_MUX_101___internal_free_144_i0_0_0_1),
    .selector_MUX_102___internal_malloc_145_i0_0_0_0(selector_MUX_102___internal_malloc_145_i0_0_0_0),
    .selector_MUX_102___internal_malloc_145_i0_0_0_1(selector_MUX_102___internal_malloc_145_i0_0_0_1),
    .selector_MUX_122_reg_2_0_0_0(selector_MUX_122_reg_2_0_0_0),
    .selector_MUX_140_reg_36_0_0_0(selector_MUX_140_reg_36_0_0_0),
    .selector_MUX_172_reg_65_0_0_0(selector_MUX_172_reg_65_0_0_0),
    .selector_MUX_175_reg_68_0_0_0(selector_MUX_175_reg_68_0_0_0),
    .selector_MUX_176_reg_69_0_0_0(selector_MUX_176_reg_69_0_0_0),
    .selector_MUX_178_reg_70_0_0_0(selector_MUX_178_reg_70_0_0_0),
    .selector_MUX_179_reg_71_0_0_0(selector_MUX_179_reg_71_0_0_0),
    .selector_MUX_180_reg_72_0_0_0(selector_MUX_180_reg_72_0_0_0),
    .selector_MUX_181_reg_73_0_0_0(selector_MUX_181_reg_73_0_0_0),
    .selector_MUX_182_reg_74_0_0_0(selector_MUX_182_reg_74_0_0_0),
    .selector_MUX_183_reg_75_0_0_0(selector_MUX_183_reg_75_0_0_0),
    .selector_MUX_184_reg_76_0_0_0(selector_MUX_184_reg_76_0_0_0),
    .selector_MUX_188_reg_8_0_0_0(selector_MUX_188_reg_8_0_0_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_1),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_2),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_3),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_4),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_5),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_0_6),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_1),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_1_2),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_0),
    .selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1(selector_MUX_24_BMEMORY_CTRLN_117_i0_0_2_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_2),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_3),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_4),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_5),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_6),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_7),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_8),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_0_9),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_2),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_3),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_1_4),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_0),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_2_1),
    .selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0(selector_MUX_25_BMEMORY_CTRLN_117_i0_1_3_0),
    .selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_0),
    .selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1(selector_MUX_26_BMEMORY_CTRLN_117_i0_2_0_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_2),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_3),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_4),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_5),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_0_6),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_1),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_1_2),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_0),
    .selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1(selector_MUX_28_BMEMORY_CTRLN_117_i1_0_2_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_10),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_11),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_12),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_3),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_4),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_5),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_6),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_7),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_8),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_0_9),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_3),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_4),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_1_5),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_1),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_2_2),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_0),
    .selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1(selector_MUX_29_BMEMORY_CTRLN_117_i1_1_3_1),
    .selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0(selector_MUX_30_BMEMORY_CTRLN_117_i1_2_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_31(wrenable_reg_31),
    .wrenable_reg_32(wrenable_reg_32),
    .wrenable_reg_33(wrenable_reg_33),
    .wrenable_reg_34(wrenable_reg_34),
    .wrenable_reg_35(wrenable_reg_35),
    .wrenable_reg_36(wrenable_reg_36),
    .wrenable_reg_37(wrenable_reg_37),
    .wrenable_reg_38(wrenable_reg_38),
    .wrenable_reg_39(wrenable_reg_39),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_40(wrenable_reg_40),
    .wrenable_reg_41(wrenable_reg_41),
    .wrenable_reg_42(wrenable_reg_42),
    .wrenable_reg_43(wrenable_reg_43),
    .wrenable_reg_44(wrenable_reg_44),
    .wrenable_reg_45(wrenable_reg_45),
    .wrenable_reg_46(wrenable_reg_46),
    .wrenable_reg_47(wrenable_reg_47),
    .wrenable_reg_48(wrenable_reg_48),
    .wrenable_reg_49(wrenable_reg_49),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_50(wrenable_reg_50),
    .wrenable_reg_51(wrenable_reg_51),
    .wrenable_reg_52(wrenable_reg_52),
    .wrenable_reg_53(wrenable_reg_53),
    .wrenable_reg_54(wrenable_reg_54),
    .wrenable_reg_55(wrenable_reg_55),
    .wrenable_reg_56(wrenable_reg_56),
    .wrenable_reg_57(wrenable_reg_57),
    .wrenable_reg_58(wrenable_reg_58),
    .wrenable_reg_59(wrenable_reg_59),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_60(wrenable_reg_60),
    .wrenable_reg_61(wrenable_reg_61),
    .wrenable_reg_62(wrenable_reg_62),
    .wrenable_reg_63(wrenable_reg_63),
    .wrenable_reg_64(wrenable_reg_64),
    .wrenable_reg_65(wrenable_reg_65),
    .wrenable_reg_66(wrenable_reg_66),
    .wrenable_reg_67(wrenable_reg_67),
    .wrenable_reg_68(wrenable_reg_68),
    .wrenable_reg_69(wrenable_reg_69),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_70(wrenable_reg_70),
    .wrenable_reg_71(wrenable_reg_71),
    .wrenable_reg_72(wrenable_reg_72),
    .wrenable_reg_73(wrenable_reg_73),
    .wrenable_reg_74(wrenable_reg_74),
    .wrenable_reg_75(wrenable_reg_75),
    .wrenable_reg_76(wrenable_reg_76),
    .wrenable_reg_77(wrenable_reg_77),
    .wrenable_reg_78(wrenable_reg_78),
    .wrenable_reg_79(wrenable_reg_79),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_80(wrenable_reg_80),
    .wrenable_reg_81(wrenable_reg_81),
    .wrenable_reg_82(wrenable_reg_82),
    .wrenable_reg_83(wrenable_reg_83),
    .wrenable_reg_84(wrenable_reg_84),
    .wrenable_reg_85(wrenable_reg_85),
    .wrenable_reg_86(wrenable_reg_86),
    .wrenable_reg_87(wrenable_reg_87),
    .wrenable_reg_88(wrenable_reg_88),
    .wrenable_reg_89(wrenable_reg_89),
    .wrenable_reg_9(wrenable_reg_9),
    .wrenable_reg_90(wrenable_reg_90),
    .wrenable_reg_91(wrenable_reg_91));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  // io-signal post fix
  assign done_port = done_delayed_REG_signal_out;

endmodule

// Minimal interface for function: forward
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module forward(clock,
  reset,
  start_port,
  P0,
  M_Rdata_ram,
  M_DataRdy,
  done_port,
  return_port,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] P0;
  input [63:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  // OUT
  output done_port;
  output [31:0] return_port;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [63:0] Mout_Wdata_ram;
  output [11:0] Mout_data_ram_size;
  // Component and signal declarations
  wire [1:0] M_DataRdy_INT;
  wire [63:0] M_Rdata_ram_INT;
  wire [63:0] Mout_Wdata_ram_INT;
  wire [63:0] Mout_addr_ram_INT;
  wire [11:0] Mout_data_ram_size_INT;
  wire [1:0] Mout_oe_ram_INT;
  wire [1:0] Mout_we_ram_INT;
  wire [1:0] Sout_DataRdy_INT;
  wire [63:0] Sout_Rdata_ram_INT;
  
  _forward _forward_i0 (.done_port(done_port),
    .return_port(return_port),
    .Sout_Rdata_ram(Sout_Rdata_ram_INT),
    .Sout_DataRdy(Sout_DataRdy_INT),
    .Mout_oe_ram(Mout_oe_ram_INT),
    .Mout_we_ram(Mout_we_ram_INT),
    .Mout_addr_ram(Mout_addr_ram_INT),
    .Mout_Wdata_ram(Mout_Wdata_ram_INT),
    .Mout_data_ram_size(Mout_data_ram_size_INT),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .P0(P0),
    .S_oe_ram(Mout_oe_ram_INT),
    .S_we_ram(Mout_we_ram_INT),
    .S_addr_ram(Mout_addr_ram_INT),
    .S_Wdata_ram(Mout_Wdata_ram_INT),
    .S_data_ram_size(Mout_data_ram_size_INT),
    .M_Rdata_ram(Sout_Rdata_ram_INT),
    .M_DataRdy(Sout_DataRdy_INT),
    .Sin_Rdata_ram(M_Rdata_ram_INT),
    .Sin_DataRdy(M_DataRdy_INT),
    .Min_oe_ram({1'b0,
      1'b0}),
    .Min_we_ram({1'b0,
      1'b0}),
    .Min_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Min_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Min_data_ram_size({6'b000000,
      6'b000000}));
  // io-signal post fix
  assign M_Rdata_ram_INT = M_Rdata_ram;
  assign M_DataRdy_INT = M_DataRdy;
  assign Mout_oe_ram = Mout_oe_ram_INT;
  assign Mout_we_ram = Mout_we_ram_INT;
  assign Mout_addr_ram = Mout_addr_ram_INT;
  assign Mout_Wdata_ram = Mout_Wdata_ram_INT;
  assign Mout_data_ram_size = Mout_data_ram_size_INT;

endmodule


