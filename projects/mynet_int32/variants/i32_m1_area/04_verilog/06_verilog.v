// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63 - Date 2026-11-25T16:31:04
// Bambu executed with: bambu -v3 -lm --soft-float --compiler=I386_CLANG16 --device=nangate45 --clock-period=5 --experimental-setup=BAMBU-AREA-MP --channels-number=2 --memory-allocation-policy=ALL_BRAM --generate-tb=/workspaces/soda-benchmarks/tutorials/pytorch/output/mynet_int/forward_kernel_testbench.c --simulate --simulator=VERILATOR --top-fname=forward_kernel /workspaces/soda-benchmarks/tutorials/pytorch/output/mynet_int/var_i32_m1_area/05.ll /workspaces/soda-benchmarks/tutorials/pytorch/output/mynet_int/var_i32_m1_area/constraints.xml 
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
`timescale 1ns / 1ps
module BRAM_MEMORY_CORE_SMALL(clock,
  bram_write,
  memory_addr_a,
  din_value_aggregated,
  be,
  dout_a);
  parameter BITSIZE_dout_a=1, PORTSIZE_dout_a=2,
    BITSIZE_bram_write=1, PORTSIZE_bram_write=2,
    BITSIZE_memory_addr_a=1, PORTSIZE_memory_addr_a=2,
    BITSIZE_din_value_aggregated=1, PORTSIZE_din_value_aggregated=2,
    BITSIZE_be=1, PORTSIZE_be=2,
    MEMORY_INIT_file="array.mem",
    n_byte_on_databus=4,
    n_elements=4,
    n_bytes=4,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input [PORTSIZE_bram_write-1:0] bram_write;
  input [(PORTSIZE_memory_addr_a*BITSIZE_memory_addr_a)+(-1):0] memory_addr_a;
  input [(PORTSIZE_din_value_aggregated*BITSIZE_din_value_aggregated)+(-1):0] din_value_aggregated;
  input [(PORTSIZE_be*BITSIZE_be)+(-1):0] be;
  // OUT
  output [(PORTSIZE_dout_a*BITSIZE_dout_a)+(-1):0] dout_a;
  
  reg [PORTSIZE_bram_write-1:0] bram_write1;
  reg [(PORTSIZE_memory_addr_a*BITSIZE_memory_addr_a)-1:0] memory_addr_a1;
  reg [(PORTSIZE_be*BITSIZE_be)-1:0] be1;
  reg [(PORTSIZE_din_value_aggregated*BITSIZE_din_value_aggregated)-1:0] din_value_aggregated1;
  reg [(PORTSIZE_dout_a*BITSIZE_dout_a)-1:0] dout_a_tmp;
  reg [(PORTSIZE_dout_a*BITSIZE_dout_a)-1:0] dout_a_registered;
  reg [(n_byte_on_databus)*8-1:0] memory [0:n_elements-1]/* synthesis syn_ramstyle = "registers,no_rw_check" */ ;
  integer p1;
  
  initial
  begin
    $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
  end
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         memory_addr_a1 <= memory_addr_a;
         bram_write1 <= bram_write;
         be1 <= be;
         din_value_aggregated1 <= din_value_aggregated;
      end
    end
  endgenerate
  
  assign dout_a = dout_a_tmp;
  
    always @(posedge clock)
    begin
      for (p1=0; p1<PORTSIZE_memory_addr_a; p1=p1+1)
      begin
        if(HIGH_LATENCY == 0||HIGH_LATENCY == 1)
        begin
          if (bram_write[p1] && READ_ONLY_MEMORY==0)
          begin : L11_write
            integer i11;
            for (i11=0; i11<n_byte_on_databus; i11=i11+1)
            begin
              if(be[i11+p1*n_byte_on_databus])
                memory[memory_addr_a[p1*BITSIZE_memory_addr_a+:BITSIZE_memory_addr_a]][i11*8+:8] <= din_value_aggregated[p1*n_byte_on_databus*8+i11*8+:8];
            end
          end
        end
        else
        begin
          if (bram_write1[p1] && READ_ONLY_MEMORY==0)
          begin : L11_write1
            integer i11;
            for (i11=0; i11<n_byte_on_databus; i11=i11+1)
            begin
              if(be1[i11+p1*n_byte_on_databus])
                memory[memory_addr_a1[p1*BITSIZE_memory_addr_a+:BITSIZE_memory_addr_a]][i11*8+:8] <= din_value_aggregated1[p1*n_byte_on_databus*8+i11*8+:8];
            end
          end
        end
        if(HIGH_LATENCY == 0)
          dout_a_tmp[p1*BITSIZE_dout_a+:BITSIZE_dout_a] <= memory[memory_addr_a[p1*BITSIZE_memory_addr_a+:BITSIZE_memory_addr_a]];
        else if(HIGH_LATENCY == 1)
        begin
          dout_a_registered[p1*BITSIZE_dout_a+:BITSIZE_dout_a] <= memory[memory_addr_a[p1*BITSIZE_memory_addr_a+:BITSIZE_memory_addr_a]];
          dout_a_tmp[p1*BITSIZE_dout_a+:BITSIZE_dout_a] <= dout_a_registered[p1*BITSIZE_dout_a+:BITSIZE_dout_a];
        end
        else
        begin
          dout_a_registered[p1*BITSIZE_dout_a+:BITSIZE_dout_a] <= memory[memory_addr_a1[p1*BITSIZE_memory_addr_a+:BITSIZE_memory_addr_a]];
          dout_a_tmp[p1*BITSIZE_dout_a+:BITSIZE_dout_a] <= dout_a_registered[p1*BITSIZE_dout_a+:BITSIZE_dout_a];
        end
      end
    end

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module TRUE_DUAL_PORT_BYTE_ENABLING_RAM(clock,
  bram_write0,
  bram_write1,
  memory_addr_a,
  memory_addr_b,
  din_value_aggregated_a,
  din_value_aggregated_b,
  be_a,
  be_b,
  dout_a,
  dout_b);
  parameter BITSIZE_dout_a=1,
    BITSIZE_dout_b=1,
    BITSIZE_memory_addr_a=1,
    BITSIZE_memory_addr_b=1,
    BITSIZE_din_value_aggregated_a=1,
    BITSIZE_din_value_aggregated_b=1,
    BITSIZE_be_a=1,
    BITSIZE_be_b=1,
    MEMORY_INIT_file="array.mem",
    BRAM_BITSIZE=32,
    n_byte_on_databus=4,
    n_elements=4,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input bram_write0;
  input bram_write1;
  input [BITSIZE_memory_addr_a-1:0] memory_addr_a;
  input [BITSIZE_memory_addr_b-1:0] memory_addr_b;
  input [BITSIZE_din_value_aggregated_a-1:0] din_value_aggregated_a;
  input [BITSIZE_din_value_aggregated_b-1:0] din_value_aggregated_b;
  input [BITSIZE_be_a-1:0] be_a;
  input [BITSIZE_be_b-1:0] be_b;
  // OUT
  output [BITSIZE_dout_a-1:0] dout_a;
  output [BITSIZE_dout_b-1:0] dout_b;
  
  wire [n_byte_on_databus-1:0] we_a;
  wire [n_byte_on_databus-1:0] we_b;
  reg [n_byte_on_databus-1:0] we_a1;
  reg [n_byte_on_databus-1:0] we_b1;
  reg [BITSIZE_din_value_aggregated_a-1:0] din_value_aggregated_a1;
  reg [BITSIZE_din_value_aggregated_b-1:0] din_value_aggregated_b1;
  
  reg [BITSIZE_dout_a-1:0] dout_a;
  reg [BITSIZE_dout_a-1:0] dout_a_registered;
  reg [BITSIZE_dout_b-1:0] dout_b;
  reg [BITSIZE_dout_b-1:0] dout_b_registered;
  reg [BITSIZE_memory_addr_a-1:0] memory_addr_a1;
  reg [BITSIZE_memory_addr_b-1:0] memory_addr_b1;
  reg [BRAM_BITSIZE-1:0] memory [0:n_elements-1] /* synthesis syn_ramstyle = "no_rw_check" */;
  integer i11, i12;
  
  initial
  begin
    $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
  end
  
  always @(posedge clock)
  begin
    if(READ_ONLY_MEMORY==0)
    begin
      for (i11=0; i11<n_byte_on_databus; i11=i11+1)
      begin : L11_write_a
        if(HIGH_LATENCY==0||HIGH_LATENCY==1)
        begin
          if(we_a[i11])
            memory[memory_addr_a][i11*8+:8] <= din_value_aggregated_a[i11*8+:8];
        end
        else
        begin
          if(we_a1[i11])
            memory[memory_addr_a1][i11*8+:8] <= din_value_aggregated_a1[i11*8+:8];
        end
      end
    end
    if(HIGH_LATENCY==0)
    begin
      dout_a <= memory[memory_addr_a];
    end
    else if(HIGH_LATENCY==1)
    begin
      dout_a_registered <= memory[memory_addr_a];
      dout_a <= dout_a_registered;
    end
    else
    begin
      memory_addr_a1 <= memory_addr_a;
      we_a1 <= we_a;
      din_value_aggregated_a1 <= din_value_aggregated_a;
      dout_a_registered <= memory[memory_addr_a1];
      dout_a <= dout_a_registered;
    end
  end
  
  always @(posedge clock)
  begin
    if(READ_ONLY_MEMORY==0)
    begin
      for (i12=0; i12<n_byte_on_databus; i12=i12+1)
      begin : L12_write_b
        if(HIGH_LATENCY==0||HIGH_LATENCY==1)
        begin
          if(we_b[i12])
            memory[memory_addr_b][i12*8+:8] <= din_value_aggregated_b[i12*8+:8];
        end
        else
        begin
          if(we_b1[i12])
            memory[memory_addr_b1][i12*8+:8] <= din_value_aggregated_b1[i12*8+:8];
        end
      end
    end
    if(HIGH_LATENCY==0)
    begin
      dout_b <= memory[memory_addr_b];
    end
    else if(HIGH_LATENCY==1)
    begin
      dout_b_registered <= memory[memory_addr_b];
      dout_b <= dout_b_registered;
    end
    else
    begin
      memory_addr_b1 <= memory_addr_b;
      we_b1 <= we_b;
      din_value_aggregated_b1 <= din_value_aggregated_b;
      dout_b_registered <= memory[memory_addr_b1];
      dout_b <= dout_b_registered;
    end
  end
  
  generate
  genvar i2_a;
    for (i2_a=0; i2_a<n_byte_on_databus; i2_a=i2_a+1)
    begin  : write_enable_a
      assign we_a[i2_a] = (bram_write0) && be_a[i2_a];
    end
  endgenerate
  
  generate
  genvar i2_b;
    for (i2_b=0; i2_b<n_byte_on_databus; i2_b=i2_b+1)
    begin  : write_enable_b
      assign we_b[i2_b] = (bram_write1) && be_b[i2_b];
    end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module BRAM_MEMORY_NN_CORE(clock,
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
    n_bytes=32,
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
  
  wire [(n_byte_on_databus/2)*8-1:0] dina;
  wire [(n_byte_on_databus/2)*8-1:0] dinb;
  wire [n_byte_on_databus*8-1:0] din;
  wire [n_byte_on_databus/2-1:0] be0;
  wire [n_byte_on_databus/2-1:0] be1;
  wire [n_byte_on_databus-1:0] beTot;
  
  assign dina = din_value_aggregated_swapped[memory_offset+:(n_byte_on_databus/2)*8];
  assign dinb = din_value_aggregated_swapped[2*BRAM_BITSIZE+memory_offset+:(n_byte_on_databus/2)*8];
  assign din = {dinb,dina};
  assign be0 = be_swapped[n_byte_on_databus_offset+:n_byte_on_databus/2];
  assign be1 = be_swapped[n_byte_on_databus+n_byte_on_databus_offset+:n_byte_on_databus/2];
  assign beTot = {be1,be0};
  
  generate
  if(n_elements == 1)
  begin
    BRAM_MEMORY_CORE_SMALL #(.PORTSIZE_bram_write(PORTSIZE_bram_write),
    .BITSIZE_bram_write(BITSIZE_bram_write),
    .PORTSIZE_memory_addr_a(PORTSIZE_memory_addr_a),
    .BITSIZE_memory_addr_a(BITSIZE_memory_addr_a),
    .PORTSIZE_din_value_aggregated(PORTSIZE_din_value_aggregated_swapped),
    .BITSIZE_din_value_aggregated((n_byte_on_databus/2)*8),
    .PORTSIZE_be(PORTSIZE_be_swapped),
    .BITSIZE_be(n_byte_on_databus/PORTSIZE_be_swapped),
    .PORTSIZE_dout_a(PORTSIZE_dout_a),
    .BITSIZE_dout_a(BITSIZE_dout_a),
    .MEMORY_INIT_file(MEMORY_INIT_file),
    .n_byte_on_databus(n_byte_on_databus/2),
    .n_elements(n_elements),
    .n_bytes(n_bytes),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .HIGH_LATENCY(HIGH_LATENCY)) BRAM_MEMORY_instance_small (.clock(clock),
    .bram_write(bram_write),
    .memory_addr_a(memory_addr_a),
    .din_value_aggregated(din),
    .be(beTot),
    .dout_a(dout_a));
  end
  else
  begin
    TRUE_DUAL_PORT_BYTE_ENABLING_RAM #(.BITSIZE_memory_addr_a(BITSIZE_memory_addr_a),
      .BITSIZE_memory_addr_b(BITSIZE_memory_addr_a),
      .BITSIZE_din_value_aggregated_a((n_byte_on_databus/2)*8),
      .BITSIZE_din_value_aggregated_b((n_byte_on_databus/2)*8),
      .BITSIZE_be_a(n_byte_on_databus/2),
      .BITSIZE_be_b(n_byte_on_databus/2),
      .BITSIZE_dout_a((n_byte_on_databus/2)*8),
      .BITSIZE_dout_b((n_byte_on_databus/2)*8),
      .MEMORY_INIT_file(MEMORY_INIT_file),
      .BRAM_BITSIZE(BRAM_BITSIZE),
      .n_byte_on_databus(n_byte_on_databus/2),
      .n_elements(n_elements),
      .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
      .HIGH_LATENCY(HIGH_LATENCY)
    ) TRUE_DUAL_PORT_BYTE_ENABLING_RAM_instance (.clock(clock),
      .bram_write0(bram_write[0]),
      .bram_write1(bram_write[1]),
      .memory_addr_a(memory_addr_a[BITSIZE_memory_addr_a-1:0]),
      .memory_addr_b(memory_addr_a[2*BITSIZE_memory_addr_a-1:BITSIZE_memory_addr_a]),
      .din_value_aggregated_a(dina),
      .din_value_aggregated_b(dinb),
      .be_a(be0),
      .be_b(be1),
      .dout_a(dout_a[BRAM_BITSIZE-1:0]),
      .dout_b(dout_a[2*BRAM_BITSIZE-1:BRAM_BITSIZE])
    );
  end
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_BRAM_NN_SP(clock,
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
    HIGH_LATENCY=0,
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
  
  
  BRAM_MEMORY_NN_CORE #(.PORTSIZE_bram_write(max_n_writes),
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
    .n_bytes(n_bytes),
    .n_byte_on_databus(n_byte_on_databus),
    .n_elements(n_elements_bus),
    .max_n_reads(max_n_reads),
    .max_n_writes(max_n_writes),
    .memory_offset(0),
    .n_byte_on_databus_offset(0),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .HIGH_LATENCY(HIGH_LATENCY)) BRAM_MEMORY_NN_instance_a(
    .clock(clock),
    .bram_write(bram_write),
    .memory_addr_a(memory_addr_a),
    .din_value_aggregated_swapped(din_value_aggregated_swapped),
    .be_swapped(be_swapped),
    .dout_a(dout_a));
  
  generate
    if (n_bytes > BRAM_BITSIZE/8)
    begin : SECOND_MEMORY
      BRAM_MEMORY_NN_CORE #(.PORTSIZE_bram_write(max_n_writes),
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
    .n_bytes(n_bytes),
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
    .HIGH_LATENCY(HIGH_LATENCY),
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
    .max_n_rw(max_n_rw)) ADDRESS_DECODING_LOGIC_NN_instance (.clock(clock),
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
  
  ARRAY_1D_STD_BRAM_NN_SP #(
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
// Copyright (C) 2020-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_SP_BRAM(clock,
  write_enable,
  data_in,
  address_inr,
  address_inw,
  data_out);
  parameter BITSIZE_data_in=1,
    BITSIZE_address_inr=1,
    BITSIZE_address_inw=1,
    BITSIZE_data_out=1,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input write_enable;
  input [BITSIZE_data_in-1:0] data_in;
  input [BITSIZE_address_inr-1:0] address_inr;
  input [BITSIZE_address_inw-1:0] address_inw;
  // OUT
  output [BITSIZE_data_out-1:0] data_out;
  
  wire [BITSIZE_address_inr-1:0] address_inr_mem;
  reg [BITSIZE_address_inr-1:0] address_inr1;
  wire [BITSIZE_address_inw-1:0] address_inw_mem;
  reg [BITSIZE_address_inw-1:0] address_inw1;
  
  wire write_enable_mem;
  reg write_enable1;
  
  reg [BITSIZE_data_out-1:0] data_out_mem;
  reg [BITSIZE_data_out-1:0] data_out1;
  
  wire [BITSIZE_data_in-1:0] data_in_mem;
  reg [BITSIZE_data_in-1:0] data_in1;
  integer index;
  
  reg [BITSIZE_data_out-1:0] memory [0:n_elements-1]/* synthesis syn_ramstyle =  "no_rw_check" */;
  
  initial
  begin
    if (MEMORY_INIT_file != "")
      $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
    else
    begin
      for(index=0; index<n_elements; index=index+1)
      begin
        memory[index] = 0;
      end
    end
  end
  
  always @(posedge clock)
  begin
    if(READ_ONLY_MEMORY==0)
    begin
      if (write_enable_mem)
        memory[address_inw_mem] <= data_in_mem;
    end
    data_out_mem <= memory[address_inr_mem];
  end
  
  assign data_out = HIGH_LATENCY==0 ? data_out_mem : data_out1;
  always @(posedge clock)
    data_out1 <= data_out_mem;
  
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         address_inr1 <= address_inr;
         address_inw1 <= address_inw;
         write_enable1 <= write_enable;
         data_in1 <= data_in;
      end
      assign address_inr_mem = address_inr1;
      assign address_inw_mem = address_inw1;
      assign write_enable_mem = write_enable1;
      assign data_in_mem = data_in1;
    end
    else
    begin
      assign address_inr_mem = address_inr;
      assign address_inw_mem = address_inw;
      assign write_enable_mem = write_enable;
      assign data_in_mem = data_in;
    end
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2020-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_SP_BRAMFW(clock,
  write_enable,
  data_in,
  address_inr,
  address_inw,
  data_out);
  parameter BITSIZE_data_in=1,
    BITSIZE_address_inr=1,
    BITSIZE_address_inw=1,
    BITSIZE_data_out=1,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input write_enable;
  input [BITSIZE_data_in-1:0] data_in;
  input [BITSIZE_address_inr-1:0] address_inr;
  input [BITSIZE_address_inw-1:0] address_inw;
  // OUT
  output [BITSIZE_data_out-1:0] data_out;
  
  wire [BITSIZE_address_inr-1:0] address_inr_mem;
  reg [BITSIZE_address_inr-1:0] address_inr1;
  reg [BITSIZE_address_inr-1:0] address_inr_mem1;
  wire [BITSIZE_address_inw-1:0] address_inw_mem;
  reg [BITSIZE_address_inw-1:0] address_inw1;
  reg [BITSIZE_address_inw-1:0] address_inw_mem1;
  
  wire write_enable_mem;
  reg write_enable1;
  reg write_enable_mem1;
  
  reg [BITSIZE_data_out-1:0] data_out_mem_temp;
  reg [BITSIZE_data_out-1:0] data_out1;
  wire [BITSIZE_data_out-1:0] data_out_mem;
  
  wire [BITSIZE_data_in-1:0] data_in_mem;
  reg [BITSIZE_data_in-1:0] data_in1;
  reg [BITSIZE_data_in-1:0] data_in_mem1;
  
  integer index;
  
  reg [BITSIZE_data_out-1:0] memory [0:n_elements-1]/* synthesis syn_ramstyle =  "no_rw_check" */;
  
  initial
  begin
    if (MEMORY_INIT_file != "")
      $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
    else
    begin
      for(index=0; index<n_elements; index=index+1)
      begin
        memory[index] = 0;
      end
    end
  end
  
  always @(posedge clock)
  begin
    if(READ_ONLY_MEMORY==0)
    begin
      if (write_enable_mem)
        memory[address_inw_mem] <= data_in_mem;
    end
    data_out_mem_temp <= memory[address_inr_mem];
  end
  
  assign data_out_mem = write_enable_mem1 && (address_inr_mem1 == address_inw_mem1) ? data_in_mem1 : data_out_mem_temp;
  
  assign data_out = HIGH_LATENCY==0 ? data_out_mem : data_out1;
  always @(posedge clock)
    data_out1 <= data_out_mem;
  
  always @ (posedge clock)
  begin
    address_inr_mem1 <= address_inr_mem;
    address_inw_mem1 <= address_inw_mem;
    write_enable_mem1 <= write_enable_mem;
    data_in_mem1 <= data_in_mem;
  end
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         address_inr1 <= address_inr;
         address_inw1 <= address_inw;
         write_enable1 <= write_enable;
         data_in1 <= data_in;
      end
      assign address_inr_mem = address_inr1;
      assign address_inw_mem = address_inw1;
      assign write_enable_mem = write_enable1;
      assign data_in_mem = data_in1;
    end
    else
    begin
      assign address_inr_mem = address_inr;
      assign address_inw_mem = address_inw;
      assign write_enable_mem = write_enable;
      assign data_in_mem = data_in;
    end
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_NR_BRAM(clock,
  write_enable,
  address_inr,
  address_inw,
  data_in,
  data_out);
  parameter BITSIZE_address_inr=1, PORTSIZE_address_inr=2,
    BITSIZE_address_inw=1,
    BITSIZE_data_in=1,
    BITSIZE_data_out=1, PORTSIZE_data_out=2,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    forwarding=0,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input write_enable;
  input [(PORTSIZE_address_inr*BITSIZE_address_inr)+(-1):0] address_inr;
  input [BITSIZE_address_inw-1:0] address_inw;
  input [BITSIZE_data_in-1:0] data_in;
  // OUT
  output [(PORTSIZE_data_out*BITSIZE_data_out)+(-1):0] data_out;
  
  generate
  genvar i1;
    for (i1=0; i1<PORTSIZE_address_inr; i1=i1+1)
    begin : L1
      if(forwarding)
      begin
        STD_SP_BRAMFW #(
          .BITSIZE_address_inr(BITSIZE_address_inr),
          .BITSIZE_address_inw(BITSIZE_address_inw),
          .BITSIZE_data_in(BITSIZE_data_in),
          .BITSIZE_data_out(BITSIZE_data_out),
          .MEMORY_INIT_file(MEMORY_INIT_file),
          .n_elements(n_elements),
          .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
          .HIGH_LATENCY(HIGH_LATENCY)
          )
        STD_SP_BRAMFW_instance (
          .clock(clock),
          .write_enable(write_enable),
          .address_inr(address_inr[(i1+1)*BITSIZE_address_inr-1:i1*BITSIZE_address_inr]),
          .address_inw(address_inw),
          .data_in(data_in),
          .data_out(data_out[(i1+1)*BITSIZE_data_out-1:i1*BITSIZE_data_out]));
      end
      else
      begin
        STD_SP_BRAM #(
          .BITSIZE_address_inr(BITSIZE_address_inr),
          .BITSIZE_address_inw(BITSIZE_address_inw),
          .BITSIZE_data_in(BITSIZE_data_in),
          .BITSIZE_data_out(BITSIZE_data_out),
          .MEMORY_INIT_file(MEMORY_INIT_file),
          .n_elements(n_elements),
          .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
          .HIGH_LATENCY(HIGH_LATENCY)
          )
        STD_SP_BRAM_instance (
          .clock(clock),
          .write_enable(write_enable),
          .address_inr(address_inr[(i1+1)*BITSIZE_address_inr-1:i1*BITSIZE_address_inr]),
          .address_inw(address_inw),
          .data_in(data_in),
          .data_out(data_out[(i1+1)*BITSIZE_data_out-1:i1*BITSIZE_data_out]));
      end
    end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2023-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_NRNW_BRAM_XOR(clock,
  write_enable,
  address_inr,
  address_inw,
  data_in,
  dout_value);
  parameter BITSIZE_write_enable=1, PORTSIZE_write_enable=2,
    BITSIZE_address_inr=1, PORTSIZE_address_inr=2,
    BITSIZE_address_inw=1, PORTSIZE_address_inw=2,
    BITSIZE_data_in=1, PORTSIZE_data_in=2,
    BITSIZE_dout_value=1, PORTSIZE_dout_value=2,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input [PORTSIZE_write_enable-1:0] write_enable;
  input [(PORTSIZE_address_inr*BITSIZE_address_inr)+(-1):0] address_inr;
  input [(PORTSIZE_address_inw*BITSIZE_address_inw)+(-1):0] address_inw;
  input [(PORTSIZE_data_in*BITSIZE_data_in)+(-1):0] data_in;
  // OUT
  output [(PORTSIZE_dout_value*BITSIZE_dout_value)+(-1):0] dout_value;
  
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
    localparam nbit_write = PORTSIZE_address_inw == 1 ? 1 : $clog2(PORTSIZE_address_inw);
  `else
    localparam nbit_write = PORTSIZE_address_inw == 1 ? 1 : log2(PORTSIZE_address_inw);
  `endif
  
  reg [PORTSIZE_data_in*BITSIZE_data_in-1:0] WriteFeedBackData;
  wire [BITSIZE_dout_value*(PORTSIZE_address_inw*(PORTSIZE_address_inw-1))-1:0] ReadFeedBackData;
  reg [BITSIZE_address_inw*(PORTSIZE_address_inw*(PORTSIZE_address_inw-1))-1:0] ReadFeedBackAddr;
  reg [BITSIZE_dout_value*PORTSIZE_dout_value-1:0] ReadData;
  wire [BITSIZE_dout_value*PORTSIZE_dout_value*PORTSIZE_address_inw-1:0] ReadDataOut;
  
  wire [PORTSIZE_write_enable-1:0] write_enable_mem;
  wire [PORTSIZE_address_inw*BITSIZE_address_inw-1:0] address_inw_mem;
  wire [PORTSIZE_address_inr*BITSIZE_address_inr-1:0] address_inr_mem;
  wire [PORTSIZE_data_in*BITSIZE_data_in-1:0] data_in_mem;
  wire [PORTSIZE_dout_value*BITSIZE_dout_value-1:0] dout_value_mem;
  reg [PORTSIZE_dout_value*BITSIZE_dout_value-1:0] dout_value_mem1;
  
  reg [PORTSIZE_write_enable-1:0] write_enable_mem1;
  reg [PORTSIZE_address_inw*BITSIZE_address_inw-1:0] address_inw_mem1;
  reg [PORTSIZE_data_in*BITSIZE_data_in-1:0] data_in_mem1;
  
  reg [PORTSIZE_write_enable-1:0] write_enable1;
  reg [PORTSIZE_address_inw*BITSIZE_address_inw-1:0] address_inw1;
  reg [PORTSIZE_address_inr*BITSIZE_address_inr-1:0] address_inr1;
  reg [PORTSIZE_data_in*BITSIZE_data_in-1:0] data_in1;
  
  assign dout_value = HIGH_LATENCY==0 ? dout_value_mem : dout_value_mem1;
  always @(posedge clock)
    dout_value_mem1 <= dout_value_mem;
  
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         address_inr1 <= address_inr;
         address_inw1 <= address_inw;
         write_enable1 <= write_enable;
         data_in1 <= data_in;
      end
      assign address_inr_mem = address_inr1;
      assign address_inw_mem = address_inw1;
      assign write_enable_mem = write_enable1;
      assign data_in_mem = data_in1;
    end
    else
    begin
      assign address_inr_mem = address_inr;
      assign address_inw_mem = address_inw;
      assign write_enable_mem = write_enable;
      assign data_in_mem = data_in;
    end
  endgenerate
  
  always @(posedge clock)
  begin
    write_enable_mem1 <= write_enable_mem;
    address_inw_mem1 <= address_inw_mem;
    data_in_mem1 <= data_in_mem;
  end
  
  assign dout_value_mem = ReadData;
  
  generate
  genvar ii1;
    for (ii1=0; ii1<PORTSIZE_address_inw; ii1=ii1+1)
    begin : L1
      STD_NR_BRAM #(
        .PORTSIZE_address_inr(PORTSIZE_address_inw-1),
        .BITSIZE_address_inr(BITSIZE_address_inr),
        .BITSIZE_address_inw(BITSIZE_address_inw),
        .BITSIZE_data_in(BITSIZE_data_in),
        .BITSIZE_data_out(BITSIZE_dout_value),
        .PORTSIZE_data_out(PORTSIZE_address_inw-1),
        .MEMORY_INIT_file(ii1 == 0 ? MEMORY_INIT_file : ""),
        .n_elements(n_elements),
        .forwarding(1),
        .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
        .HIGH_LATENCY(0)
      )
      STD_NR_BRAM_FB_instance (
        .clock(clock),
        .write_enable(write_enable_mem1[ii1]),
        .address_inr(ReadFeedBackAddr[ii1*(BITSIZE_address_inw*(PORTSIZE_address_inw-1))+:(BITSIZE_address_inw*(PORTSIZE_address_inw-1))]),
        .address_inw(address_inw_mem1[ii1*BITSIZE_address_inw+:BITSIZE_address_inw]),
        .data_in(WriteFeedBackData[ii1*BITSIZE_data_in+:BITSIZE_data_in]),
        .data_out(ReadFeedBackData[ii1*BITSIZE_dout_value*(PORTSIZE_address_inw-1)+:BITSIZE_dout_value*(PORTSIZE_address_inw-1)]));
  
      STD_NR_BRAM #(
        .PORTSIZE_address_inr(PORTSIZE_address_inr),
        .BITSIZE_address_inr(BITSIZE_address_inr),
        .BITSIZE_address_inw(BITSIZE_address_inw),
        .BITSIZE_data_in(BITSIZE_data_in),
        .BITSIZE_data_out(BITSIZE_dout_value),
        .PORTSIZE_data_out(PORTSIZE_address_inr),
        .MEMORY_INIT_file(ii1 == 0 ? MEMORY_INIT_file : ""),
        .n_elements(n_elements),
        .forwarding(1),
        .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
        .HIGH_LATENCY(0)
      )
      STD_NR_BRAM_instance (
        .clock(clock),
        .write_enable(write_enable_mem1[ii1]),
        .address_inr(address_inr_mem),
        .address_inw(address_inw_mem1[ii1*BITSIZE_address_inw+:BITSIZE_address_inw]),
        .data_in(WriteFeedBackData[ii1*BITSIZE_data_in+:BITSIZE_data_in]),
        .data_out(ReadDataOut[ii1*BITSIZE_dout_value*(PORTSIZE_address_inr)+:BITSIZE_dout_value*(PORTSIZE_address_inr)]));
    end
  endgenerate
  integer i1,i2,i3;
  always @(*)
  begin
    for(i1=0;i1<PORTSIZE_address_inr;i1=i1+1)
    begin
      ReadData[i1*BITSIZE_dout_value+:BITSIZE_dout_value] = ReadDataOut[i1*BITSIZE_dout_value+:BITSIZE_dout_value];
      for(i2=1;i2<PORTSIZE_address_inw;i2=i2+1)
      begin
        ReadData[i1*BITSIZE_dout_value+:BITSIZE_dout_value] = ReadData[i1*BITSIZE_dout_value+:BITSIZE_dout_value]^ReadDataOut[(i2*PORTSIZE_address_inw+i1)*BITSIZE_dout_value+:BITSIZE_dout_value];
      end
    end
    for(i1=0;i1<PORTSIZE_address_inw;i1=i1+1)
      WriteFeedBackData[i1*BITSIZE_data_in+:BITSIZE_data_in] = data_in_mem1[i1*BITSIZE_data_in+:BITSIZE_data_in];
    for(i1=0;i1<PORTSIZE_address_inw;i1=i1+1)
    begin
      i3 = 0;
      for(i2=0;i2<PORTSIZE_address_inw-1;i2=i2+1)
      begin
        i3=i3+(i2==i1);
        ReadFeedBackAddr[(i1*(PORTSIZE_address_inw-1)+i2)*BITSIZE_address_inw+:BITSIZE_address_inw] = address_inw_mem[i3*BITSIZE_address_inw+:BITSIZE_address_inw];
        WriteFeedBackData[i3*BITSIZE_data_in+:BITSIZE_data_in] = WriteFeedBackData[i3*BITSIZE_data_in+:BITSIZE_data_in]^ReadFeedBackData[(i1*(PORTSIZE_address_inw-1)+i2)*BITSIZE_data_in+:BITSIZE_data_in];
        i3=i3+1;
      end
    end
  end

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2023-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_DP_BRAM(clock,
  write_enable,
  data_in,
  address_in,
  data_out);
  parameter BITSIZE_write_enable=1, PORTSIZE_write_enable=2,
    BITSIZE_data_in=1, PORTSIZE_data_in=2,
    BITSIZE_address_in=1, PORTSIZE_address_in=2,
    BITSIZE_data_out=1, PORTSIZE_data_out=2,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input [PORTSIZE_write_enable-1:0] write_enable;
  input [(PORTSIZE_data_in*BITSIZE_data_in)+(-1):0] data_in;
  input [(PORTSIZE_address_in*BITSIZE_address_in)+(-1):0] address_in;
  // OUT
  output [(PORTSIZE_data_out*BITSIZE_data_out)+(-1):0] data_out;
  
  wire [2*BITSIZE_address_in-1:0] address_in_mem;
  reg [2*BITSIZE_address_in-1:0] address_in1;
  
  wire [1:0] write_enable_mem;
  reg [1:0] write_enable1;
  
  reg [2*BITSIZE_data_out-1:0] data_out_mem;
  reg [2*BITSIZE_data_out-1:0] data_out1;
  
  wire [2*BITSIZE_data_in-1:0] data_in_mem;
  reg [2*BITSIZE_data_in-1:0] data_in1;
  
  reg [BITSIZE_data_out-1:0] memory [0:n_elements-1] /* synthesis syn_ramstyle = "no_rw_check" */;
  
  initial
  begin
    if (MEMORY_INIT_file != "")
      $readmemb(MEMORY_INIT_file, memory, 0, n_elements-1);
  end
  
  assign data_out = HIGH_LATENCY==0 ? data_out_mem : data_out1;
  always @(posedge clock)
    data_out1 <= data_out_mem;
  
  generate
    if(HIGH_LATENCY==2)
    begin
      always @ (posedge clock)
      begin
         address_in1 <= address_in;
         write_enable1 <= write_enable;
         data_in1 <= data_in;
      end
      assign address_in_mem = address_in1;
      assign write_enable_mem = write_enable1;
      assign data_in_mem = data_in1;
    end
    else
    begin
      assign address_in_mem = address_in;
      assign write_enable_mem = write_enable;
      assign data_in_mem = data_in;
    end
  endgenerate
  
  
  always @(posedge clock)
  begin
    if(READ_ONLY_MEMORY==0)
    begin
      if(write_enable_mem[0])
        memory[address_in_mem[BITSIZE_address_in*0+:BITSIZE_address_in]] <= data_in_mem[BITSIZE_data_in*0+:BITSIZE_data_in];
    end
    data_out_mem[BITSIZE_data_out*0+:BITSIZE_data_out] <= memory[address_in_mem[BITSIZE_address_in*0+:BITSIZE_address_in]];
  end
  always @(posedge clock)
  begin
      if(READ_ONLY_MEMORY==0)
      begin
        if(write_enable_mem[1])
          memory[address_in_mem[BITSIZE_address_in*1+:BITSIZE_address_in]] <= data_in_mem[BITSIZE_data_in*1+:BITSIZE_data_in];
      end
      data_out_mem[BITSIZE_data_out*1+:BITSIZE_data_out] <= memory[address_in_mem[BITSIZE_address_in*1+:BITSIZE_address_in]];
  end

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2023-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module STD_NRNW_BRAM_GEN(clock,
  write_enable,
  address_inr,
  address_inw,
  data_in,
  dout_value);
  parameter BITSIZE_write_enable=1, PORTSIZE_write_enable=2,
    BITSIZE_address_inr=1, PORTSIZE_address_inr=2,
    BITSIZE_address_inw=1, PORTSIZE_address_inw=2,
    BITSIZE_data_in=1, PORTSIZE_data_in=2,
    BITSIZE_dout_value=1, PORTSIZE_dout_value=2,
    MEMORY_INIT_file="array_a.mem",
    n_elements=32,
    READ_ONLY_MEMORY=0,
    HIGH_LATENCY=0;
  // IN
  input clock;
  input [PORTSIZE_write_enable-1:0] write_enable;
  input [(PORTSIZE_address_inr*BITSIZE_address_inr)+(-1):0] address_inr;
  input [(PORTSIZE_address_inw*BITSIZE_address_inw)+(-1):0] address_inw;
  input [(PORTSIZE_data_in*BITSIZE_data_in)+(-1):0] data_in;
  // OUT
  output [(PORTSIZE_dout_value*BITSIZE_dout_value)+(-1):0] dout_value;
  
  parameter nbit_addr = BITSIZE_address_inr > BITSIZE_address_inw ? BITSIZE_address_inr : BITSIZE_address_inw;
  wire [2*nbit_addr-1:0] address_in;
  generate
  if(PORTSIZE_address_inw == 1)
  begin
    STD_NR_BRAM #(
        .PORTSIZE_address_inr(PORTSIZE_address_inr),
        .BITSIZE_address_inr(BITSIZE_address_inr),
        .BITSIZE_address_inw(BITSIZE_address_inw),
        .BITSIZE_data_in(BITSIZE_data_in),
        .BITSIZE_data_out(BITSIZE_dout_value),
        .PORTSIZE_data_out(PORTSIZE_dout_value),
        .MEMORY_INIT_file(MEMORY_INIT_file),
        .n_elements(n_elements),
        .forwarding(0),
        .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
        .HIGH_LATENCY(HIGH_LATENCY)
      )
      STD_NR_BRAM_FB_instance (
        .clock(clock),
        .write_enable(write_enable[0]),
        .address_inr(address_inr),
        .address_inw(address_inw[0+:BITSIZE_address_inw]),
        .data_in(data_in[0+:BITSIZE_data_in]),
        .data_out(dout_value));
  end
  else if(PORTSIZE_address_inr == 2 && PORTSIZE_address_inw == 2)
  begin
    assign address_in[0+:nbit_addr] = write_enable[0] ? address_inw[0+:BITSIZE_address_inw] : address_inr[0+:BITSIZE_address_inr];
    assign address_in[nbit_addr+:nbit_addr] = write_enable[1] ? address_inw[BITSIZE_address_inw+:BITSIZE_address_inw] : address_inr[BITSIZE_address_inr+:BITSIZE_address_inr];
    STD_DP_BRAM #(
      .PORTSIZE_write_enable(PORTSIZE_write_enable),
      .BITSIZE_write_enable(1),
      .PORTSIZE_data_in(PORTSIZE_data_in),
      .BITSIZE_data_in(BITSIZE_data_in),
      .PORTSIZE_data_out(PORTSIZE_dout_value),
      .BITSIZE_data_out(BITSIZE_dout_value),
      .PORTSIZE_address_in(2),
      .BITSIZE_address_in(nbit_addr),
      .n_elements(n_elements),
      .MEMORY_INIT_file(MEMORY_INIT_file),
      .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
      .HIGH_LATENCY(HIGH_LATENCY)
    ) STD_DP_BRAM_instance (
      .clock(clock),
      .write_enable(write_enable),
      .data_in(data_in),
      .address_in(address_in),
      .data_out(dout_value)
    );
  end
  else
  begin
    STD_NRNW_BRAM_XOR #(
      .PORTSIZE_write_enable(PORTSIZE_write_enable),
      .BITSIZE_write_enable(BITSIZE_write_enable),
      .PORTSIZE_address_inr(PORTSIZE_address_inr),
      .BITSIZE_address_inr(BITSIZE_address_inr),
      .PORTSIZE_address_inw(PORTSIZE_address_inw),
      .BITSIZE_address_inw(BITSIZE_address_inw),
      .PORTSIZE_data_in(PORTSIZE_data_in),
      .BITSIZE_data_in(BITSIZE_data_in),
      .PORTSIZE_dout_value(PORTSIZE_dout_value),
      .BITSIZE_dout_value(BITSIZE_dout_value),
      .MEMORY_INIT_file(MEMORY_INIT_file),
      .n_elements(n_elements),
      .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
      .HIGH_LATENCY(HIGH_LATENCY)
    ) STD_NRNW_BRAM_inst (
      .clock(clock),
      .write_enable(write_enable),
      .data_in(data_in),
      .address_inr(address_inr),
      .address_inw(address_inw),
      .dout_value(dout_value)
    );
  end
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_BRAM_NN_SDS_BASE(clock,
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
    HIGH_LATENCY=0,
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
  parameter max_n_writes = READ_ONLY_MEMORY ? 1 : PORTSIZE_sel_STORE;
  parameter max_n_reads = PORTSIZE_sel_LOAD;
  
  wire [nbit_read_addr*max_n_reads-1:0] memory_addr_a_r;
  wire [nbit_read_addr*max_n_writes-1:0] memory_addr_a_w;
  
  wire [max_n_writes-1:0] bram_write;
  
  wire [data_size*max_n_reads-1:0] dout_a;
  wire [nbit_addr_r*max_n_reads-1:0] relative_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] relative_addr_w;
  wire [nbit_addr_r*max_n_reads-1:0] tmp_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] tmp_addr_w;
  wire [data_size*max_n_writes-1:0] din_a;
  wire [data_size*max_n_writes-1:0] din_a_mem;
  reg [data_size*max_n_writes-1:0] din_a1;
  
  STD_NRNW_BRAM_GEN #(
    .PORTSIZE_write_enable(max_n_writes),
    .BITSIZE_write_enable(1),
    .PORTSIZE_data_in(max_n_writes),
    .BITSIZE_data_in(data_size),
    .PORTSIZE_dout_value(max_n_reads),
    .BITSIZE_dout_value(data_size),
    .PORTSIZE_address_inr(max_n_reads),
    .BITSIZE_address_inr(nbit_read_addr),
    .PORTSIZE_address_inw(max_n_writes),
    .BITSIZE_address_inw(nbit_read_addr),
    .n_elements(n_elements),
    .MEMORY_INIT_file(MEMORY_INIT_file),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .HIGH_LATENCY(HIGH_LATENCY)
  ) STD_NRNW_BRAM_GEN_instance (
    .clock(clock),
    .write_enable(bram_write),
    .data_in(din_a),
    .address_inr(memory_addr_a_r),
    .address_inw(memory_addr_a_w),
    .dout_value(dout_a)
  );
  
  generate
  genvar i14;
    for (i14=0; i14<max_n_writes; i14=i14+1)
    begin : L14
      assign din_a[(i14+1)*data_size-1:i14*data_size] = (proxy_sel_STORE[i14] && proxy_in4w[i14]) ? proxy_in1[(i14+1)*BITSIZE_proxy_in1-1:i14*BITSIZE_proxy_in1] : in1[(i14+1)*BITSIZE_in1-1:i14*BITSIZE_in1];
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
  genvar ind2r;
  for (ind2r=0; ind2r<max_n_reads; ind2r=ind2r+1)
    begin : Lind2r
      assign tmp_addr_r[(ind2r+1)*nbit_addr_r-1:ind2r*nbit_addr_r] = (proxy_sel_LOAD[ind2r] && proxy_in4r[ind2r]) ? proxy_in2r[(ind2r+1)*BITSIZE_proxy_in2r-1:ind2r*BITSIZE_proxy_in2r] : in2r[(ind2r+1)*BITSIZE_in2r-1:ind2r*BITSIZE_in2r];
    end
  endgenerate
  
  generate
  genvar ind2w;
  for (ind2w=0; ind2w<max_n_writes; ind2w=ind2w+1)
    begin : Lind2w
      assign tmp_addr_w[(ind2w+1)*nbit_addr_w-1:ind2w*nbit_addr_w] = (proxy_sel_STORE[ind2w] && proxy_in4w[ind2w]) ? proxy_in2w[(ind2w+1)*BITSIZE_proxy_in2w-1:ind2w*BITSIZE_proxy_in2w] : in2w[(ind2w+1)*BITSIZE_in2w-1:ind2w*BITSIZE_in2w];
    end
  endgenerate
  
  generate
  genvar i6r;
    for (i6r=0; i6r<max_n_reads; i6r=i6r+1)
    begin : L6r
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_r[(i6r+1)*nbit_addr_r-1:i6r*nbit_addr_r] = tmp_addr_r[(i6r+1)*nbit_addr_r-1:i6r*nbit_addr_r];
      else
        assign relative_addr_r[(i6r+1)*nbit_addr_r-1:i6r*nbit_addr_r] = tmp_addr_r[(i6r+1)*nbit_addr_r-1:i6r*nbit_addr_r]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i6w;
    for (i6w=0; i6w<max_n_writes; i6w=i6w+1)
    begin : L6w
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_w[(i6w+1)*nbit_addr_w-1:i6w*nbit_addr_w] = tmp_addr_w[(i6w+1)*nbit_addr_w-1:i6w*nbit_addr_w];
      else
        assign relative_addr_w[(i6w+1)*nbit_addr_w-1:i6w*nbit_addr_w] = tmp_addr_w[(i6w+1)*nbit_addr_w-1:i6w*nbit_addr_w]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i7r;
    for (i7r=0; i7r<max_n_reads; i7r=i7r+1)
    begin : L7_Ar
      if (n_elements==1)
        assign memory_addr_a_r[(i7r+1)*nbit_read_addr-1:i7r*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_r[(i7r+1)*nbit_read_addr-1:i7r*nbit_read_addr] = relative_addr_r[nbit_read_addr+nbits_byte_offset-1+i7r*nbit_addr_r:nbits_byte_offset+i7r*nbit_addr_r];
    end
  endgenerate
  
  generate
  genvar i7w;
    for (i7w=0; i7w<max_n_writes; i7w=i7w+1)
    begin : L7_Aw
      if (n_elements==1)
        assign memory_addr_a_w[(i7w+1)*nbit_read_addr-1:i7w*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_w[(i7w+1)*nbit_read_addr-1:i7w*nbit_read_addr] = relative_addr_w[nbit_read_addr+nbits_byte_offset-1+i7w*nbit_addr_w:nbits_byte_offset+i7w*nbit_addr_w];
    end
  endgenerate
  
  assign out1 = dout_a;
  assign proxy_out1 = dout_a;
  assign Sout_Rdata_ram =Sin_Rdata_ram;
  assign Sout_DataRdy = Sin_DataRdy;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_BRAM_NN_SDS(clock,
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
  input [PORTSIZE_proxy_in4r-1:0] proxy_in4r;
  input [PORTSIZE_proxy_in4w-1:0] proxy_in4w;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  
  ARRAY_1D_STD_BRAM_NN_SDS_BASE #(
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
    .MEMORY_INIT_file(MEMORY_INIT_file),
    .n_elements(n_elements),
    .data_size(data_size),
    .address_space_begin(address_space_begin),
    .address_space_rangesize(address_space_rangesize),
    .BUS_PIPELINED(BUS_PIPELINED),
    .PRIVATE_MEMORY(PRIVATE_MEMORY),
    .READ_ONLY_MEMORY(READ_ONLY_MEMORY),
    .USE_SPARSE_MEMORY(USE_SPARSE_MEMORY),
    .HIGH_LATENCY(0),
    .ALIGNMENT(ALIGNMENT),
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
    .PORTSIZE_proxy_out1(PORTSIZE_proxy_out1)) ARRAY_1D_STD_BRAM_NN_instance (.out1(out1),
    .Sout_Rdata_ram(Sout_Rdata_ram),
    .Sout_DataRdy(Sout_DataRdy),
    .proxy_out1(proxy_out1),
    .clock(clock),
    .reset(reset),
    .in1(in1),
    .in2r(in2r),
    .in2w(in2w),
    .in3r(in3r),
    .in3w(in3w),
    .in4r(in4r),
    .in4w(in4w),
    .sel_LOAD(sel_LOAD),
    .sel_STORE(sel_STORE),
    .S_oe_ram(S_oe_ram),
    .S_we_ram(S_we_ram),
    .S_addr_ram(S_addr_ram),
    .S_Wdata_ram(S_Wdata_ram),
    .Sin_Rdata_ram(Sin_Rdata_ram),
    .S_data_ram_size(S_data_ram_size ),
    .Sin_DataRdy(Sin_DataRdy),
    .proxy_in1(proxy_in1),
    .proxy_in2r(proxy_in2r),
    .proxy_in2w(proxy_in2w),
    .proxy_in3r(proxy_in3r),
    .proxy_in3w(proxy_in3w),
    .proxy_in4r(proxy_in4r),
    .proxy_in4w(proxy_in4w),
    .proxy_sel_LOAD(proxy_sel_LOAD),
    .proxy_sel_STORE(proxy_sel_STORE));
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
module multi_read_cond_FU(in1,
  out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_out1=1;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1;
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
module ASSIGN_UNSIGNED_FU(in1,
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
module cond_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  input signed [BITSIZE_in3-1:0] in3;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != 0 ? in2 : in3;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module lt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 < in2;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module max_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  assign out1 = in1 > in2 ? in1 : in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module mult_expr_FU(clock,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PIPE_PARAMETER=0;
  // IN
  input clock;
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  
  generate
    if(PIPE_PARAMETER==1)
    begin
      reg signed [BITSIZE_out1-1:0] out1_reg;
      assign out1 = out1_reg;
      always @(posedge clock)
      begin
        out1_reg <= in1 * in2;
      end
    end
    else if(PIPE_PARAMETER>1)
    begin
      reg signed [BITSIZE_in1-1:0] in1_in;
      reg signed [BITSIZE_in2-1:0] in2_in;
      wire signed [BITSIZE_out1-1:0] mult_res;
      reg signed [BITSIZE_out1-1:0] mul [PIPE_PARAMETER-2:0];
      integer i;
      assign mult_res = in1_in * in2_in;
      always @(posedge clock)
      begin
        in1_in <= in1;
        in2_in <= in2;
        mul[PIPE_PARAMETER-2] <= mult_res;
        for (i=0; i<PIPE_PARAMETER-2; i=i+1)
          mul[i] <= mul[i+1];
      end
      assign out1 = mul[0];
    end
    else
    begin
      assign out1 = in1 * in2;
    end
    endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  assign out1 = in1 + in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module rshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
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
      assign out1 = in1 >>> (in2[arg2_bitsize-1:0]);
    else
      assign out1 = in1 >>> in2;
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module truth_and_expr_FU(in1,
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
  assign out1 = in1 && in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module truth_not_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = !in1;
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

// Datapath RTL description for forward_kernel
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_forward_kernel(clock,
  reset,
  in_port_P0,
  in_port_P1,
  M_Rdata_ram,
  M_DataRdy,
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
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE,
  fuselector_BMEMORY_CTRLN_198_i0_LOAD,
  fuselector_BMEMORY_CTRLN_198_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0,
  selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0,
  selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0,
  selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0,
  selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0,
  selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0,
  selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0,
  selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0,
  selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0,
  selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1,
  selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1,
  selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0,
  selector_MUX_253_reg_0_0_0_0,
  selector_MUX_258_reg_102_0_0_0,
  selector_MUX_259_reg_103_0_0_0,
  selector_MUX_265_reg_109_0_0_0,
  selector_MUX_267_reg_110_0_0_0,
  selector_MUX_268_reg_111_0_0_0,
  selector_MUX_269_reg_112_0_0_0,
  selector_MUX_270_reg_113_0_0_0,
  selector_MUX_271_reg_114_0_0_0,
  selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0,
  selector_MUX_286_reg_128_0_0_0,
  selector_MUX_287_reg_129_0_0_0,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0,
  selector_MUX_296_reg_137_0_0_0,
  selector_MUX_297_reg_138_0_0_0,
  selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0,
  selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0,
  selector_MUX_303_reg_143_0_0_0,
  selector_MUX_304_reg_144_0_0_0,
  selector_MUX_319_reg_23_0_0_0,
  selector_MUX_320_reg_24_0_0_0,
  selector_MUX_329_reg_32_0_0_0,
  selector_MUX_331_reg_34_0_0_0,
  selector_MUX_332_reg_35_0_0_0,
  selector_MUX_333_reg_36_0_0_0,
  selector_MUX_334_reg_37_0_0_0,
  selector_MUX_335_reg_38_0_0_0,
  selector_MUX_336_reg_39_0_0_0,
  selector_MUX_338_reg_40_0_0_0,
  selector_MUX_339_reg_41_0_0_0,
  selector_MUX_340_reg_42_0_0_0,
  selector_MUX_341_reg_43_0_0_0,
  selector_MUX_360_reg_60_0_0_0,
  selector_MUX_361_reg_61_0_0_0,
  selector_MUX_362_reg_62_0_0_0,
  selector_MUX_385_reg_83_0_0_0,
  selector_MUX_386_reg_84_0_0_0,
  selector_MUX_387_reg_85_0_0_0,
  selector_MUX_388_reg_86_0_0_0,
  selector_MUX_389_reg_87_0_0_0,
  selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0,
  selector_MUX_390_reg_88_0_0_0,
  selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0,
  selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0,
  selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0,
  selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0,
  selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0,
  selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0,
  selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0,
  selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0,
  selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0,
  selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_100,
  wrenable_reg_101,
  wrenable_reg_102,
  wrenable_reg_103,
  wrenable_reg_104,
  wrenable_reg_105,
  wrenable_reg_106,
  wrenable_reg_107,
  wrenable_reg_108,
  wrenable_reg_109,
  wrenable_reg_11,
  wrenable_reg_110,
  wrenable_reg_111,
  wrenable_reg_112,
  wrenable_reg_113,
  wrenable_reg_114,
  wrenable_reg_115,
  wrenable_reg_116,
  wrenable_reg_117,
  wrenable_reg_118,
  wrenable_reg_119,
  wrenable_reg_12,
  wrenable_reg_120,
  wrenable_reg_121,
  wrenable_reg_122,
  wrenable_reg_123,
  wrenable_reg_124,
  wrenable_reg_125,
  wrenable_reg_126,
  wrenable_reg_127,
  wrenable_reg_128,
  wrenable_reg_129,
  wrenable_reg_13,
  wrenable_reg_130,
  wrenable_reg_131,
  wrenable_reg_132,
  wrenable_reg_133,
  wrenable_reg_134,
  wrenable_reg_135,
  wrenable_reg_136,
  wrenable_reg_137,
  wrenable_reg_138,
  wrenable_reg_139,
  wrenable_reg_14,
  wrenable_reg_140,
  wrenable_reg_141,
  wrenable_reg_142,
  wrenable_reg_143,
  wrenable_reg_144,
  wrenable_reg_145,
  wrenable_reg_146,
  wrenable_reg_147,
  wrenable_reg_148,
  wrenable_reg_149,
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
  wrenable_reg_92,
  wrenable_reg_93,
  wrenable_reg_94,
  wrenable_reg_95,
  wrenable_reg_96,
  wrenable_reg_97,
  wrenable_reg_98,
  wrenable_reg_99,
  OUT_CONDITION_forward_kernel_500072_500095,
  OUT_CONDITION_forward_kernel_500072_500196,
  OUT_CONDITION_forward_kernel_500072_500584,
  OUT_CONDITION_forward_kernel_500072_501792,
  OUT_CONDITION_forward_kernel_500072_501809,
  OUT_CONDITION_forward_kernel_500072_502053,
  OUT_CONDITION_forward_kernel_500072_502070,
  OUT_CONDITION_forward_kernel_500072_502169,
  OUT_CONDITION_forward_kernel_500072_502181,
  OUT_CONDITION_forward_kernel_500072_502185,
  OUT_CONDITION_forward_kernel_500072_502189,
  OUT_MULTIIF_forward_kernel_500072_503077,
  OUT_MULTIIF_forward_kernel_500072_503090,
  OUT_MULTIIF_forward_kernel_500072_503103);
  parameter MEM_var_500110_500072=8192,
    MEM_var_500205_500072=8192,
    MEM_var_500245_500072=8192,
    MEM_var_500282_500072=8192,
    MEM_var_500333_500072=8192,
    MEM_var_500438_500072=8192,
    MEM_var_500593_500072=8192,
    MEM_var_500629_500072=8192,
    MEM_var_500649_500072=8192,
    MEM_var_500689_500072=8192,
    MEM_var_501706_500072=8192,
    MEM_var_501736_500072=8192,
    MEM_var_501818_500072=8192,
    MEM_var_501851_500072=8192,
    MEM_var_501870_500072=8192,
    MEM_var_501910_500072=8192,
    MEM_var_501970_500072=8192,
    MEM_var_502000_500072=8192,
    MEM_var_502079_500072=8192,
    MEM_var_502123_500072=8192,
    MEM_var_502208_500072=8192;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_P0;
  input [31:0] in_port_P1;
  input [127:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [127:0] Min_Wdata_ram;
  input [13:0] Min_data_ram_size;
  input fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE;
  input fuselector_BMEMORY_CTRLN_198_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_198_i0_STORE;
  input selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  input selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0;
  input selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0;
  input selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0;
  input selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0;
  input selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0;
  input selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0;
  input selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0;
  input selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0;
  input selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0;
  input selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1;
  input selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0;
  input selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  input selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  input selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0;
  input selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0;
  input selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1;
  input selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0;
  input selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0;
  input selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1;
  input selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0;
  input selector_MUX_253_reg_0_0_0_0;
  input selector_MUX_258_reg_102_0_0_0;
  input selector_MUX_259_reg_103_0_0_0;
  input selector_MUX_265_reg_109_0_0_0;
  input selector_MUX_267_reg_110_0_0_0;
  input selector_MUX_268_reg_111_0_0_0;
  input selector_MUX_269_reg_112_0_0_0;
  input selector_MUX_270_reg_113_0_0_0;
  input selector_MUX_271_reg_114_0_0_0;
  input selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0;
  input selector_MUX_286_reg_128_0_0_0;
  input selector_MUX_287_reg_129_0_0_0;
  input selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0;
  input selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1;
  input selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0;
  input selector_MUX_296_reg_137_0_0_0;
  input selector_MUX_297_reg_138_0_0_0;
  input selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0;
  input selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  input selector_MUX_303_reg_143_0_0_0;
  input selector_MUX_304_reg_144_0_0_0;
  input selector_MUX_319_reg_23_0_0_0;
  input selector_MUX_320_reg_24_0_0_0;
  input selector_MUX_329_reg_32_0_0_0;
  input selector_MUX_331_reg_34_0_0_0;
  input selector_MUX_332_reg_35_0_0_0;
  input selector_MUX_333_reg_36_0_0_0;
  input selector_MUX_334_reg_37_0_0_0;
  input selector_MUX_335_reg_38_0_0_0;
  input selector_MUX_336_reg_39_0_0_0;
  input selector_MUX_338_reg_40_0_0_0;
  input selector_MUX_339_reg_41_0_0_0;
  input selector_MUX_340_reg_42_0_0_0;
  input selector_MUX_341_reg_43_0_0_0;
  input selector_MUX_360_reg_60_0_0_0;
  input selector_MUX_361_reg_61_0_0_0;
  input selector_MUX_362_reg_62_0_0_0;
  input selector_MUX_385_reg_83_0_0_0;
  input selector_MUX_386_reg_84_0_0_0;
  input selector_MUX_387_reg_85_0_0_0;
  input selector_MUX_388_reg_86_0_0_0;
  input selector_MUX_389_reg_87_0_0_0;
  input selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0;
  input selector_MUX_390_reg_88_0_0_0;
  input selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  input selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0;
  input selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0;
  input selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0;
  input selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1;
  input selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0;
  input selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0;
  input selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0;
  input selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0;
  input selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0;
  input selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0;
  input selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0;
  input selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_100;
  input wrenable_reg_101;
  input wrenable_reg_102;
  input wrenable_reg_103;
  input wrenable_reg_104;
  input wrenable_reg_105;
  input wrenable_reg_106;
  input wrenable_reg_107;
  input wrenable_reg_108;
  input wrenable_reg_109;
  input wrenable_reg_11;
  input wrenable_reg_110;
  input wrenable_reg_111;
  input wrenable_reg_112;
  input wrenable_reg_113;
  input wrenable_reg_114;
  input wrenable_reg_115;
  input wrenable_reg_116;
  input wrenable_reg_117;
  input wrenable_reg_118;
  input wrenable_reg_119;
  input wrenable_reg_12;
  input wrenable_reg_120;
  input wrenable_reg_121;
  input wrenable_reg_122;
  input wrenable_reg_123;
  input wrenable_reg_124;
  input wrenable_reg_125;
  input wrenable_reg_126;
  input wrenable_reg_127;
  input wrenable_reg_128;
  input wrenable_reg_129;
  input wrenable_reg_13;
  input wrenable_reg_130;
  input wrenable_reg_131;
  input wrenable_reg_132;
  input wrenable_reg_133;
  input wrenable_reg_134;
  input wrenable_reg_135;
  input wrenable_reg_136;
  input wrenable_reg_137;
  input wrenable_reg_138;
  input wrenable_reg_139;
  input wrenable_reg_14;
  input wrenable_reg_140;
  input wrenable_reg_141;
  input wrenable_reg_142;
  input wrenable_reg_143;
  input wrenable_reg_144;
  input wrenable_reg_145;
  input wrenable_reg_146;
  input wrenable_reg_147;
  input wrenable_reg_148;
  input wrenable_reg_149;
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
  input wrenable_reg_92;
  input wrenable_reg_93;
  input wrenable_reg_94;
  input wrenable_reg_95;
  input wrenable_reg_96;
  input wrenable_reg_97;
  input wrenable_reg_98;
  input wrenable_reg_99;
  // OUT
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [13:0] Mout_data_ram_size;
  output OUT_CONDITION_forward_kernel_500072_500095;
  output OUT_CONDITION_forward_kernel_500072_500196;
  output OUT_CONDITION_forward_kernel_500072_500584;
  output OUT_CONDITION_forward_kernel_500072_501792;
  output OUT_CONDITION_forward_kernel_500072_501809;
  output OUT_CONDITION_forward_kernel_500072_502053;
  output OUT_CONDITION_forward_kernel_500072_502070;
  output OUT_CONDITION_forward_kernel_500072_502169;
  output OUT_CONDITION_forward_kernel_500072_502181;
  output OUT_CONDITION_forward_kernel_500072_502185;
  output OUT_CONDITION_forward_kernel_500072_502189;
  output [1:0] OUT_MULTIIF_forward_kernel_500072_503077;
  output [1:0] OUT_MULTIIF_forward_kernel_500072_503090;
  output [1:0] OUT_MULTIIF_forward_kernel_500072_503103;
  // Component and signal declarations
  wire [7:0] null_out_signal_BMEMORY_CTRLN_198_i0_out1_1;
  wire null_out_signal_array_500110_0_Sout_DataRdy_0;
  wire null_out_signal_array_500110_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500110_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500110_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500110_0_out1_1;
  wire [63:0] null_out_signal_array_500110_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500110_0_proxy_out1_1;
  wire null_out_signal_array_500205_0_Sout_DataRdy_0;
  wire null_out_signal_array_500205_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500205_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500205_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_500205_0_out1_1;
  wire [63:0] null_out_signal_array_500205_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500205_0_proxy_out1_1;
  wire null_out_signal_array_500245_0_Sout_DataRdy_0;
  wire null_out_signal_array_500245_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500245_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500245_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500245_0_out1_1;
  wire [63:0] null_out_signal_array_500245_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500245_0_proxy_out1_1;
  wire null_out_signal_array_500282_0_Sout_DataRdy_0;
  wire null_out_signal_array_500282_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500282_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500282_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500282_0_out1_1;
  wire [63:0] null_out_signal_array_500282_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500282_0_proxy_out1_1;
  wire null_out_signal_array_500333_0_Sout_DataRdy_0;
  wire null_out_signal_array_500333_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500333_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500333_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500333_0_out1_1;
  wire [63:0] null_out_signal_array_500333_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500333_0_proxy_out1_1;
  wire null_out_signal_array_500438_0_Sout_DataRdy_0;
  wire null_out_signal_array_500438_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500438_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500438_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500438_0_out1_1;
  wire [63:0] null_out_signal_array_500438_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500438_0_proxy_out1_1;
  wire null_out_signal_array_500593_0_Sout_DataRdy_0;
  wire null_out_signal_array_500593_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500593_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500593_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_500593_0_out1_1;
  wire [63:0] null_out_signal_array_500593_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500593_0_proxy_out1_1;
  wire null_out_signal_array_500629_0_Sout_DataRdy_0;
  wire null_out_signal_array_500629_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500629_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500629_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500629_0_out1_1;
  wire [63:0] null_out_signal_array_500629_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500629_0_proxy_out1_1;
  wire null_out_signal_array_500649_0_Sout_DataRdy_0;
  wire null_out_signal_array_500649_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500649_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500649_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500649_0_out1_1;
  wire [63:0] null_out_signal_array_500649_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500649_0_proxy_out1_1;
  wire null_out_signal_array_500689_0_Sout_DataRdy_0;
  wire null_out_signal_array_500689_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500689_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500689_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500689_0_out1_1;
  wire [63:0] null_out_signal_array_500689_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500689_0_proxy_out1_1;
  wire null_out_signal_array_501706_0_Sout_DataRdy_0;
  wire null_out_signal_array_501706_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501706_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501706_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501706_0_out1_1;
  wire [63:0] null_out_signal_array_501706_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501706_0_proxy_out1_1;
  wire null_out_signal_array_501736_0_Sout_DataRdy_0;
  wire null_out_signal_array_501736_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501736_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501736_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501736_0_out1_1;
  wire [63:0] null_out_signal_array_501736_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501736_0_proxy_out1_1;
  wire null_out_signal_array_501818_0_Sout_DataRdy_0;
  wire null_out_signal_array_501818_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501818_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501818_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_501818_0_out1_1;
  wire [63:0] null_out_signal_array_501818_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501818_0_proxy_out1_1;
  wire null_out_signal_array_501851_0_Sout_DataRdy_0;
  wire null_out_signal_array_501851_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501851_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501851_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501851_0_out1_1;
  wire [63:0] null_out_signal_array_501851_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501851_0_proxy_out1_1;
  wire null_out_signal_array_501870_0_Sout_DataRdy_0;
  wire null_out_signal_array_501870_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501870_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501870_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501870_0_out1_1;
  wire [63:0] null_out_signal_array_501870_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501870_0_proxy_out1_1;
  wire null_out_signal_array_501910_0_Sout_DataRdy_0;
  wire null_out_signal_array_501910_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501910_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501910_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501910_0_out1_1;
  wire [63:0] null_out_signal_array_501910_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501910_0_proxy_out1_1;
  wire null_out_signal_array_501970_0_Sout_DataRdy_0;
  wire null_out_signal_array_501970_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501970_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501970_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_501970_0_out1_1;
  wire [63:0] null_out_signal_array_501970_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501970_0_proxy_out1_1;
  wire null_out_signal_array_502000_0_Sout_DataRdy_0;
  wire null_out_signal_array_502000_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_502000_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_502000_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_502000_0_out1_1;
  wire [63:0] null_out_signal_array_502000_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_502000_0_proxy_out1_1;
  wire null_out_signal_array_502079_0_Sout_DataRdy_0;
  wire null_out_signal_array_502079_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_502079_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_502079_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_502079_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_502079_0_proxy_out1_1;
  wire null_out_signal_array_502123_0_Sout_DataRdy_0;
  wire null_out_signal_array_502123_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_502123_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_502123_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_502123_0_out1_1;
  wire [63:0] null_out_signal_array_502123_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_502123_0_proxy_out1_1;
  wire null_out_signal_array_502208_0_Sout_DataRdy_0;
  wire null_out_signal_array_502208_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_502208_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_502208_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_502208_0_out1_1;
  wire [63:0] null_out_signal_array_502208_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_502208_0_proxy_out1_1;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500110_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_20_i0_array_502208_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500245_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500282_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_array_500438_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_array_500689_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_array_501706_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_array_501736_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_array_501851_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_array_501870_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_array_501910_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_array_501970_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_array_502000_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_array_502123_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_500333_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_array_500629_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_array_500649_0;
  wire [29:0] out_ASSIGN_UNSIGNED_FU_143_i0_fu_forward_kernel_500072_500392;
  wire [29:0] out_ASSIGN_UNSIGNED_FU_152_i0_fu_forward_kernel_500072_500415;
  wire [7:0] out_BMEMORY_CTRLN_198_i0_BMEMORY_CTRLN_198_i0;
  wire signed [31:0] out_IIdata_converter_FU_154_i0_fu_forward_kernel_500072_500400;
  wire signed [31:0] out_IIdata_converter_FU_156_i0_fu_forward_kernel_500072_500320;
  wire signed [31:0] out_IIdata_converter_FU_167_i0_fu_forward_kernel_500072_501691;
  wire signed [31:0] out_IIdata_converter_FU_169_i0_fu_forward_kernel_500072_500678;
  wire signed [31:0] out_IIdata_converter_FU_180_i0_fu_forward_kernel_500072_501955;
  wire signed [31:0] out_IIdata_converter_FU_182_i0_fu_forward_kernel_500072_501899;
  wire signed [31:0] out_IIdata_converter_FU_189_i0_fu_forward_kernel_500072_502152;
  wire signed [31:0] out_IIdata_converter_FU_191_i0_fu_forward_kernel_500072_502112;
  wire [30:0] out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453;
  wire [31:0] out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502475;
  wire [30:0] out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548;
  wire [31:0] out_IUdata_converter_FU_126_i0_fu_forward_kernel_500072_502570;
  wire [63:0] out_IUdata_converter_FU_157_i0_fu_forward_kernel_500072_502637;
  wire [63:0] out_IUdata_converter_FU_170_i0_fu_forward_kernel_500072_502662;
  wire [63:0] out_IUdata_converter_FU_183_i0_fu_forward_kernel_500072_502687;
  wire [63:0] out_IUdata_converter_FU_192_i0_fu_forward_kernel_500072_502712;
  wire [30:0] out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357;
  wire [31:0] out_IUdata_converter_FU_82_i0_fu_forward_kernel_500072_502384;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  wire [31:0] out_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0;
  wire [31:0] out_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0;
  wire [31:0] out_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0;
  wire [7:0] out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0;
  wire [31:0] out_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0;
  wire [7:0] out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0;
  wire [31:0] out_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0;
  wire [63:0] out_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0;
  wire [31:0] out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0;
  wire [31:0] out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1;
  wire [7:0] out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0;
  wire [31:0] out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  wire [31:0] out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  wire [7:0] out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0;
  wire [31:0] out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0;
  wire [31:0] out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1;
  wire [31:0] out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0;
  wire [31:0] out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0;
  wire [31:0] out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1;
  wire [31:0] out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0;
  wire [31:0] out_MUX_253_reg_0_0_0_0;
  wire [63:0] out_MUX_258_reg_102_0_0_0;
  wire [31:0] out_MUX_259_reg_103_0_0_0;
  wire [31:0] out_MUX_265_reg_109_0_0_0;
  wire [31:0] out_MUX_267_reg_110_0_0_0;
  wire [31:0] out_MUX_268_reg_111_0_0_0;
  wire [31:0] out_MUX_269_reg_112_0_0_0;
  wire [31:0] out_MUX_270_reg_113_0_0_0;
  wire [31:0] out_MUX_271_reg_114_0_0_0;
  wire [63:0] out_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0;
  wire [63:0] out_MUX_286_reg_128_0_0_0;
  wire [31:0] out_MUX_287_reg_129_0_0_0;
  wire [31:0] out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0;
  wire [31:0] out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1;
  wire [31:0] out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0;
  wire [31:0] out_MUX_296_reg_137_0_0_0;
  wire [31:0] out_MUX_297_reg_138_0_0_0;
  wire [7:0] out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0;
  wire [6:0] out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  wire [63:0] out_MUX_303_reg_143_0_0_0;
  wire [31:0] out_MUX_304_reg_144_0_0_0;
  wire [31:0] out_MUX_319_reg_23_0_0_0;
  wire [31:0] out_MUX_320_reg_24_0_0_0;
  wire [31:0] out_MUX_329_reg_32_0_0_0;
  wire [31:0] out_MUX_331_reg_34_0_0_0;
  wire [31:0] out_MUX_332_reg_35_0_0_0;
  wire [31:0] out_MUX_333_reg_36_0_0_0;
  wire [31:0] out_MUX_334_reg_37_0_0_0;
  wire [31:0] out_MUX_335_reg_38_0_0_0;
  wire [31:0] out_MUX_336_reg_39_0_0_0;
  wire [31:0] out_MUX_338_reg_40_0_0_0;
  wire [31:0] out_MUX_339_reg_41_0_0_0;
  wire [31:0] out_MUX_340_reg_42_0_0_0;
  wire [31:0] out_MUX_341_reg_43_0_0_0;
  wire [63:0] out_MUX_360_reg_60_0_0_0;
  wire [31:0] out_MUX_361_reg_61_0_0_0;
  wire [31:0] out_MUX_362_reg_62_0_0_0;
  wire [31:0] out_MUX_385_reg_83_0_0_0;
  wire [31:0] out_MUX_386_reg_84_0_0_0;
  wire [31:0] out_MUX_387_reg_85_0_0_0;
  wire [31:0] out_MUX_388_reg_86_0_0_0;
  wire [31:0] out_MUX_389_reg_87_0_0_0;
  wire [31:0] out_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0;
  wire [31:0] out_MUX_390_reg_88_0_0_0;
  wire [31:0] out_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  wire [31:0] out_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0;
  wire [63:0] out_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0;
  wire [31:0] out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0;
  wire [31:0] out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1;
  wire [31:0] out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0;
  wire [7:0] out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0;
  wire [31:0] out_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0;
  wire [31:0] out_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0;
  wire [31:0] out_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0;
  wire [63:0] out_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0;
  wire [31:0] out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0;
  wire [31:0] out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1;
  wire signed [31:0] out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502449;
  wire signed [31:0] out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502461;
  wire signed [31:0] out_UIdata_converter_FU_123_i0_fu_forward_kernel_500072_502544;
  wire signed [31:0] out_UIdata_converter_FU_125_i0_fu_forward_kernel_500072_502556;
  wire signed [31:0] out_UIdata_converter_FU_153_i0_fu_forward_kernel_500072_502630;
  wire signed [31:0] out_UIdata_converter_FU_155_i0_fu_forward_kernel_500072_502633;
  wire signed [31:0] out_UIdata_converter_FU_166_i0_fu_forward_kernel_500072_502657;
  wire signed [31:0] out_UIdata_converter_FU_168_i0_fu_forward_kernel_500072_502660;
  wire signed [31:0] out_UIdata_converter_FU_179_i0_fu_forward_kernel_500072_502682;
  wire signed [31:0] out_UIdata_converter_FU_181_i0_fu_forward_kernel_500072_502685;
  wire signed [31:0] out_UIdata_converter_FU_188_i0_fu_forward_kernel_500072_502707;
  wire signed [31:0] out_UIdata_converter_FU_190_i0_fu_forward_kernel_500072_502710;
  wire signed [31:0] out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502353;
  wire signed [31:0] out_UIdata_converter_FU_81_i0_fu_forward_kernel_500072_502365;
  wire [31:0] out_UUdata_converter_FU_100_i0_fu_forward_kernel_500072_501711;
  wire out_UUdata_converter_FU_108_i0_fu_forward_kernel_500072_501808;
  wire out_UUdata_converter_FU_120_i0_fu_forward_kernel_500072_502052;
  wire [31:0] out_UUdata_converter_FU_122_i0_fu_forward_kernel_500072_501975;
  wire out_UUdata_converter_FU_130_i0_fu_forward_kernel_500072_502069;
  wire out_UUdata_converter_FU_134_i0_fu_forward_kernel_500072_502168;
  wire out_UUdata_converter_FU_144_i0_fu_forward_kernel_500072_502172;
  wire out_UUdata_converter_FU_158_i0_fu_forward_kernel_500072_502176;
  wire out_UUdata_converter_FU_171_i0_fu_forward_kernel_500072_502180;
  wire out_UUdata_converter_FU_184_i0_fu_forward_kernel_500072_502184;
  wire out_UUdata_converter_FU_193_i0_fu_forward_kernel_500072_502188;
  wire [31:0] out_UUdata_converter_FU_195_i0_fu_forward_kernel_500072_502194;
  wire [31:0] out_UUdata_converter_FU_196_i0_fu_forward_kernel_500072_502197;
  wire out_UUdata_converter_FU_26_i0_fu_forward_kernel_500072_500094;
  wire out_UUdata_converter_FU_51_i0_fu_forward_kernel_500072_500136;
  wire out_UUdata_converter_FU_54_i0_fu_forward_kernel_500072_500185;
  wire out_UUdata_converter_FU_57_i0_fu_forward_kernel_500072_500195;
  wire out_UUdata_converter_FU_70_i0_fu_forward_kernel_500072_500566;
  wire out_UUdata_converter_FU_77_i0_fu_forward_kernel_500072_500549;
  wire [31:0] out_UUdata_converter_FU_78_i0_fu_forward_kernel_500072_500454;
  wire out_UUdata_converter_FU_86_i0_fu_forward_kernel_500072_500583;
  wire out_UUdata_converter_FU_98_i0_fu_forward_kernel_500072_501791;
  wire [31:0] out_addr_expr_FU_23_i0_fu_forward_kernel_500072_502263;
  wire [31:0] out_addr_expr_FU_29_i0_fu_forward_kernel_500072_502299;
  wire [31:0] out_addr_expr_FU_30_i0_fu_forward_kernel_500072_502307;
  wire [31:0] out_addr_expr_FU_31_i0_fu_forward_kernel_500072_502311;
  wire [31:0] out_addr_expr_FU_32_i0_fu_forward_kernel_500072_502315;
  wire [31:0] out_addr_expr_FU_33_i0_fu_forward_kernel_500072_502645;
  wire [31:0] out_addr_expr_FU_34_i0_fu_forward_kernel_500072_502405;
  wire [31:0] out_addr_expr_FU_35_i0_fu_forward_kernel_500072_502413;
  wire [31:0] out_addr_expr_FU_36_i0_fu_forward_kernel_500072_502417;
  wire [31:0] out_addr_expr_FU_37_i0_fu_forward_kernel_500072_502421;
  wire [31:0] out_addr_expr_FU_38_i0_fu_forward_kernel_500072_502670;
  wire [31:0] out_addr_expr_FU_39_i0_fu_forward_kernel_500072_502484;
  wire [31:0] out_addr_expr_FU_40_i0_fu_forward_kernel_500072_502500;
  wire [31:0] out_addr_expr_FU_41_i0_fu_forward_kernel_500072_502508;
  wire [31:0] out_addr_expr_FU_42_i0_fu_forward_kernel_500072_502512;
  wire [31:0] out_addr_expr_FU_43_i0_fu_forward_kernel_500072_502516;
  wire [31:0] out_addr_expr_FU_44_i0_fu_forward_kernel_500072_502695;
  wire [31:0] out_addr_expr_FU_45_i0_fu_forward_kernel_500072_502579;
  wire [31:0] out_addr_expr_FU_46_i0_fu_forward_kernel_500072_502595;
  wire [31:0] out_addr_expr_FU_47_i0_fu_forward_kernel_500072_502720;
  wire [31:0] out_addr_expr_FU_48_i0_fu_forward_kernel_500072_502726;
  wire signed [31:0] out_cond_expr_FU_32_32_32_32_199_i0_fu_forward_kernel_500072_502378;
  wire signed [31:0] out_cond_expr_FU_32_32_32_32_199_i1_fu_forward_kernel_500072_502470;
  wire signed [31:0] out_cond_expr_FU_32_32_32_32_199_i2_fu_forward_kernel_500072_502565;
  wire out_const_0;
  wire [7:0] out_const_1;
  wire [3:0] out_const_10;
  wire [4:0] out_const_11;
  wire [5:0] out_const_12;
  wire [6:0] out_const_13;
  wire [7:0] out_const_14;
  wire [8:0] out_const_15;
  wire [11:0] out_const_16;
  wire [3:0] out_const_17;
  wire [2:0] out_const_18;
  wire [3:0] out_const_19;
  wire [4:0] out_const_2;
  wire [12:0] out_const_20;
  wire [3:0] out_const_21;
  wire [8:0] out_const_22;
  wire [7:0] out_const_23;
  wire [1:0] out_const_24;
  wire [8:0] out_const_25;
  wire [2:0] out_const_26;
  wire [3:0] out_const_27;
  wire [9:0] out_const_28;
  wire [10:0] out_const_29;
  wire [6:0] out_const_3;
  wire [13:0] out_const_30;
  wire [13:0] out_const_31;
  wire [13:0] out_const_32;
  wire [13:0] out_const_33;
  wire [13:0] out_const_34;
  wire [13:0] out_const_35;
  wire [13:0] out_const_36;
  wire [13:0] out_const_37;
  wire [13:0] out_const_38;
  wire [13:0] out_const_39;
  wire [7:0] out_const_4;
  wire [13:0] out_const_40;
  wire [13:0] out_const_41;
  wire [13:0] out_const_42;
  wire [13:0] out_const_43;
  wire [13:0] out_const_44;
  wire [13:0] out_const_45;
  wire [13:0] out_const_46;
  wire [13:0] out_const_47;
  wire [13:0] out_const_48;
  wire [13:0] out_const_49;
  wire [4:0] out_const_5;
  wire [13:0] out_const_50;
  wire [10:0] out_const_6;
  wire out_const_7;
  wire [1:0] out_const_8;
  wire [2:0] out_const_9;
  wire [31:0] out_conv_out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0_64_32;
  wire [31:0] out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0_64_32;
  wire [31:0] out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0_64_32;
  wire [31:0] out_conv_out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0_64_32;
  wire [31:0] out_conv_out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0_64_32;
  wire [31:0] out_conv_out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453_31_32;
  wire [31:0] out_conv_out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548_31_32;
  wire [31:0] out_conv_out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357_31_32;
  wire [6:0] out_conv_out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0_8_7;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [6:0] out_conv_out_const_2_5_7;
  wire [7:0] out_conv_out_const_2_5_8;
  wire [31:0] out_conv_out_const_30_14_32;
  wire [31:0] out_conv_out_const_31_14_32;
  wire [31:0] out_conv_out_const_32_14_32;
  wire [31:0] out_conv_out_const_33_14_32;
  wire [31:0] out_conv_out_const_34_14_32;
  wire [31:0] out_conv_out_const_35_14_32;
  wire [31:0] out_conv_out_const_36_14_32;
  wire [31:0] out_conv_out_const_37_14_32;
  wire [31:0] out_conv_out_const_38_14_32;
  wire [31:0] out_conv_out_const_39_14_32;
  wire [7:0] out_conv_out_const_3_7_8;
  wire [31:0] out_conv_out_const_40_14_32;
  wire [31:0] out_conv_out_const_41_14_32;
  wire [31:0] out_conv_out_const_42_14_32;
  wire [31:0] out_conv_out_const_43_14_32;
  wire [31:0] out_conv_out_const_44_14_32;
  wire [31:0] out_conv_out_const_45_14_32;
  wire [31:0] out_conv_out_const_46_14_32;
  wire [31:0] out_conv_out_const_47_14_32;
  wire [31:0] out_conv_out_const_48_14_32;
  wire [31:0] out_conv_out_const_49_14_32;
  wire [6:0] out_conv_out_const_4_8_7;
  wire [31:0] out_conv_out_const_50_14_32;
  wire [31:0] out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32;
  wire [63:0] out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64;
  wire [31:0] out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_8_32;
  wire out_lt_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502371;
  wire out_lt_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_502464;
  wire out_lt_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_502559;
  wire signed [31:0] out_max_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_500268;
  wire signed [31:0] out_max_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_500638;
  wire signed [31:0] out_max_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_501859;
  wire signed [63:0] out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0;
  wire [1:0] out_multi_read_cond_FU_159_i0_fu_forward_kernel_500072_503090;
  wire [1:0] out_multi_read_cond_FU_52_i0_fu_forward_kernel_500072_503077;
  wire [1:0] out_multi_read_cond_FU_83_i0_fu_forward_kernel_500072_503103;
  wire signed [31:0] out_plus_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502375;
  wire signed [31:0] out_plus_expr_FU_32_0_32_203_i1_fu_forward_kernel_500072_502467;
  wire signed [31:0] out_plus_expr_FU_32_0_32_203_i2_fu_forward_kernel_500072_502562;
  wire out_read_cond_FU_105_i0_fu_forward_kernel_500072_501792;
  wire out_read_cond_FU_109_i0_fu_forward_kernel_500072_501809;
  wire out_read_cond_FU_127_i0_fu_forward_kernel_500072_502053;
  wire out_read_cond_FU_131_i0_fu_forward_kernel_500072_502070;
  wire out_read_cond_FU_136_i0_fu_forward_kernel_500072_502169;
  wire out_read_cond_FU_172_i0_fu_forward_kernel_500072_502181;
  wire out_read_cond_FU_185_i0_fu_forward_kernel_500072_502185;
  wire out_read_cond_FU_194_i0_fu_forward_kernel_500072_502189;
  wire out_read_cond_FU_27_i0_fu_forward_kernel_500072_500095;
  wire out_read_cond_FU_58_i0_fu_forward_kernel_500072_500196;
  wire out_read_cond_FU_87_i0_fu_forward_kernel_500072_500584;
  wire [31:0] out_reg_0_reg_0;
  wire [26:0] out_reg_100_reg_100;
  wire [2:0] out_reg_101_reg_101;
  wire [63:0] out_reg_102_reg_102;
  wire [31:0] out_reg_103_reg_103;
  wire out_reg_104_reg_104;
  wire [63:0] out_reg_105_reg_105;
  wire [31:0] out_reg_106_reg_106;
  wire [31:0] out_reg_107_reg_107;
  wire [31:0] out_reg_108_reg_108;
  wire [31:0] out_reg_109_reg_109;
  wire [31:0] out_reg_10_reg_10;
  wire [31:0] out_reg_110_reg_110;
  wire [31:0] out_reg_111_reg_111;
  wire [31:0] out_reg_112_reg_112;
  wire [31:0] out_reg_113_reg_113;
  wire [31:0] out_reg_114_reg_114;
  wire [31:0] out_reg_115_reg_115;
  wire [31:0] out_reg_116_reg_116;
  wire [31:0] out_reg_117_reg_117;
  wire [31:0] out_reg_118_reg_118;
  wire [31:0] out_reg_119_reg_119;
  wire [31:0] out_reg_11_reg_11;
  wire [31:0] out_reg_120_reg_120;
  wire [31:0] out_reg_121_reg_121;
  wire [31:0] out_reg_122_reg_122;
  wire [31:0] out_reg_123_reg_123;
  wire [31:0] out_reg_124_reg_124;
  wire out_reg_125_reg_125;
  wire [27:0] out_reg_126_reg_126;
  wire [1:0] out_reg_127_reg_127;
  wire [63:0] out_reg_128_reg_128;
  wire [31:0] out_reg_129_reg_129;
  wire [31:0] out_reg_12_reg_12;
  wire [31:0] out_reg_130_reg_130;
  wire [31:0] out_reg_131_reg_131;
  wire out_reg_132_reg_132;
  wire [63:0] out_reg_133_reg_133;
  wire [31:0] out_reg_134_reg_134;
  wire [31:0] out_reg_135_reg_135;
  wire [31:0] out_reg_136_reg_136;
  wire [31:0] out_reg_137_reg_137;
  wire [31:0] out_reg_138_reg_138;
  wire [31:0] out_reg_139_reg_139;
  wire [31:0] out_reg_13_reg_13;
  wire out_reg_140_reg_140;
  wire [28:0] out_reg_141_reg_141;
  wire out_reg_142_reg_142;
  wire [63:0] out_reg_143_reg_143;
  wire [31:0] out_reg_144_reg_144;
  wire [31:0] out_reg_145_reg_145;
  wire [31:0] out_reg_146_reg_146;
  wire out_reg_147_reg_147;
  wire [63:0] out_reg_148_reg_148;
  wire [63:0] out_reg_149_reg_149;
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
  wire [31:0] out_reg_26_reg_26;
  wire out_reg_27_reg_27;
  wire [31:0] out_reg_28_reg_28;
  wire out_reg_29_reg_29;
  wire [31:0] out_reg_2_reg_2;
  wire out_reg_30_reg_30;
  wire [7:0] out_reg_31_reg_31;
  wire [31:0] out_reg_32_reg_32;
  wire [31:0] out_reg_33_reg_33;
  wire [31:0] out_reg_34_reg_34;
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
  wire [24:0] out_reg_44_reg_44;
  wire [25:0] out_reg_45_reg_45;
  wire [25:0] out_reg_46_reg_46;
  wire [25:0] out_reg_47_reg_47;
  wire [25:0] out_reg_48_reg_48;
  wire [28:0] out_reg_49_reg_49;
  wire [31:0] out_reg_4_reg_4;
  wire out_reg_50_reg_50;
  wire [31:0] out_reg_51_reg_51;
  wire [31:0] out_reg_52_reg_52;
  wire [31:0] out_reg_53_reg_53;
  wire [31:0] out_reg_54_reg_54;
  wire [31:0] out_reg_55_reg_55;
  wire [31:0] out_reg_56_reg_56;
  wire [28:0] out_reg_57_reg_57;
  wire out_reg_58_reg_58;
  wire out_reg_59_reg_59;
  wire [31:0] out_reg_5_reg_5;
  wire [63:0] out_reg_60_reg_60;
  wire [31:0] out_reg_61_reg_61;
  wire [31:0] out_reg_62_reg_62;
  wire [29:0] out_reg_63_reg_63;
  wire [26:0] out_reg_64_reg_64;
  wire [26:0] out_reg_65_reg_65;
  wire [2:0] out_reg_66_reg_66;
  wire out_reg_67_reg_67;
  wire [31:0] out_reg_68_reg_68;
  wire [31:0] out_reg_69_reg_69;
  wire [31:0] out_reg_6_reg_6;
  wire out_reg_70_reg_70;
  wire out_reg_71_reg_71;
  wire [63:0] out_reg_72_reg_72;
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
  wire [31:0] out_reg_91_reg_91;
  wire [31:0] out_reg_92_reg_92;
  wire [31:0] out_reg_93_reg_93;
  wire [31:0] out_reg_94_reg_94;
  wire [31:0] out_reg_95_reg_95;
  wire [31:0] out_reg_96_reg_96;
  wire [31:0] out_reg_97_reg_97;
  wire [31:0] out_reg_98_reg_98;
  wire out_reg_99_reg_99;
  wire [31:0] out_reg_9_reg_9;
  wire signed [21:0] out_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_500507;
  wire signed [21:0] out_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_501759;
  wire signed [21:0] out_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_502020;
  wire out_truth_and_expr_FU_1_1_1_205_i0_fu_forward_kernel_500072_503083;
  wire out_truth_and_expr_FU_1_1_1_205_i1_fu_forward_kernel_500072_503096;
  wire out_truth_and_expr_FU_1_1_1_205_i2_fu_forward_kernel_500072_503109;
  wire out_truth_not_expr_FU_1_1_206_i0_fu_forward_kernel_500072_503080;
  wire out_truth_not_expr_FU_1_1_206_i1_fu_forward_kernel_500072_503093;
  wire out_truth_not_expr_FU_1_1_206_i2_fu_forward_kernel_500072_503106;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_207_i0_fu_forward_kernel_500072_502874;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_207_i1_fu_forward_kernel_500072_503040;
  wire [10:0] out_ui_bit_and_expr_FU_16_0_16_208_i0_fu_forward_kernel_500072_503055;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_209_i0_fu_forward_kernel_500072_502922;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_209_i1_fu_forward_kernel_500072_502952;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_209_i2_fu_forward_kernel_500072_503027;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_209_i3_fu_forward_kernel_500072_503069;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_210_i0_fu_forward_kernel_500072_502798;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_210_i1_fu_forward_kernel_500072_502937;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_210_i2_fu_forward_kernel_500072_502997;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_211_i0_fu_forward_kernel_500072_502825;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_211_i1_fu_forward_kernel_500072_502843;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_211_i2_fu_forward_kernel_500072_502858;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_211_i3_fu_forward_kernel_500072_502890;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_211_i4_fu_forward_kernel_500072_502905;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_212_i0_fu_forward_kernel_500072_502967;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_212_i1_fu_forward_kernel_500072_502982;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_212_i2_fu_forward_kernel_500072_503012;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_213_i0_fu_forward_kernel_500072_500173;
  wire [28:0] out_ui_bit_ior_concat_expr_FU_214_i0_fu_forward_kernel_500072_500225;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_214_i1_fu_forward_kernel_500072_500254;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_214_i2_fu_forward_kernel_500072_500443;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_214_i3_fu_forward_kernel_500072_500469;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_214_i4_fu_forward_kernel_500072_500495;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_215_i0_fu_forward_kernel_500072_500411;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_215_i1_fu_forward_kernel_500072_501944;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_215_i2_fu_forward_kernel_500072_502622;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_216_i0_fu_forward_kernel_500072_500419;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_216_i1_fu_forward_kernel_500072_500430;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_216_i2_fu_forward_kernel_500072_502141;
  wire [27:0] out_ui_bit_ior_concat_expr_FU_216_i3_fu_forward_kernel_500072_502806;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_217_i0_fu_forward_kernel_500072_500480;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_217_i1_fu_forward_kernel_500072_502198;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_218_i0_fu_forward_kernel_500072_501680;
  wire [27:0] out_ui_bit_ior_concat_expr_FU_218_i1_fu_forward_kernel_500072_502279;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_218_i2_fu_forward_kernel_500072_502611;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_219_i0_fu_forward_kernel_500072_502200;
  wire out_ui_eq_expr_FU_32_0_32_220_i0_fu_forward_kernel_500072_502289;
  wire out_ui_eq_expr_FU_32_0_32_221_i0_fu_forward_kernel_500072_502330;
  wire out_ui_eq_expr_FU_32_0_32_221_i1_fu_forward_kernel_500072_502386;
  wire out_ui_eq_expr_FU_32_0_32_222_i0_fu_forward_kernel_500072_502477;
  wire out_ui_eq_expr_FU_32_0_32_222_i1_fu_forward_kernel_500072_502689;
  wire out_ui_eq_expr_FU_32_0_32_223_i0_fu_forward_kernel_500072_502572;
  wire out_ui_eq_expr_FU_32_0_32_223_i1_fu_forward_kernel_500072_502714;
  wire out_ui_eq_expr_FU_32_0_32_224_i0_fu_forward_kernel_500072_502601;
  wire out_ui_eq_expr_FU_32_0_32_225_i0_fu_forward_kernel_500072_502604;
  wire out_ui_eq_expr_FU_32_0_32_225_i1_fu_forward_kernel_500072_502639;
  wire out_ui_eq_expr_FU_32_0_32_226_i0_fu_forward_kernel_500072_502664;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_227_i0_fu_forward_kernel_500072_500154;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_228_i0_fu_forward_kernel_500072_500224;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_228_i1_fu_forward_kernel_500072_500422;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_228_i2_fu_forward_kernel_500072_502145;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_229_i0_fu_forward_kernel_500072_500258;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_229_i1_fu_forward_kernel_500072_500447;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_229_i2_fu_forward_kernel_500072_500473;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_229_i3_fu_forward_kernel_500072_500499;
  wire [28:0] out_ui_lshift_expr_FU_32_0_32_229_i4_fu_forward_kernel_500072_500540;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_230_i0_fu_forward_kernel_500072_501684;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_231_i0_fu_forward_kernel_500072_501948;
  wire [27:0] out_ui_lshift_expr_FU_32_0_32_232_i0_fu_forward_kernel_500072_502276;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_232_i10_fu_forward_kernel_500072_502934;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_232_i11_fu_forward_kernel_500072_502994;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i1_fu_forward_kernel_500072_502302;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i2_fu_forward_kernel_500072_502336;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i3_fu_forward_kernel_500072_502408;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i4_fu_forward_kernel_500072_502427;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i5_fu_forward_kernel_500072_502503;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i6_fu_forward_kernel_500072_502522;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_232_i7_fu_forward_kernel_500072_502598;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_232_i8_fu_forward_kernel_500072_502608;
  wire [27:0] out_ui_lshift_expr_FU_32_0_32_232_i9_fu_forward_kernel_500072_502793;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_233_i0_fu_forward_kernel_500072_502283;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_233_i1_fu_forward_kernel_500072_502809;
  wire [28:0] out_ui_lshift_expr_FU_32_0_32_233_i2_fu_forward_kernel_500072_502822;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_233_i3_fu_forward_kernel_500072_502839;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_233_i4_fu_forward_kernel_500072_502855;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_233_i5_fu_forward_kernel_500072_502887;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_233_i6_fu_forward_kernel_500072_502902;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i0_fu_forward_kernel_500072_502338;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i10_fu_forward_kernel_500072_502541;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i11_fu_forward_kernel_500072_502553;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i12_fu_forward_kernel_500072_502614;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i13_fu_forward_kernel_500072_502616;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i14_fu_forward_kernel_500072_502619;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i15_fu_forward_kernel_500072_502627;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i16_fu_forward_kernel_500072_502649;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i17_fu_forward_kernel_500072_502654;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i18_fu_forward_kernel_500072_502674;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i19_fu_forward_kernel_500072_502679;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i1_fu_forward_kernel_500072_502343;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i20_fu_forward_kernel_500072_502699;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i21_fu_forward_kernel_500072_502704;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_234_i22_fu_forward_kernel_500072_502964;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i23_fu_forward_kernel_500072_502979;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_234_i24_fu_forward_kernel_500072_503009;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i2_fu_forward_kernel_500072_502350;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i3_fu_forward_kernel_500072_502362;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i4_fu_forward_kernel_500072_502429;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i5_fu_forward_kernel_500072_502434;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i6_fu_forward_kernel_500072_502446;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i7_fu_forward_kernel_500072_502458;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i8_fu_forward_kernel_500072_502524;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_234_i9_fu_forward_kernel_500072_502529;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_235_i0_fu_forward_kernel_500072_502870;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_235_i1_fu_forward_kernel_500072_503037;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_236_i0_fu_forward_kernel_500072_502919;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_236_i1_fu_forward_kernel_500072_502949;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_236_i2_fu_forward_kernel_500072_503024;
  wire [27:0] out_ui_lshift_expr_FU_32_0_32_236_i3_fu_forward_kernel_500072_503066;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_237_i0_fu_forward_kernel_500072_503052;
  wire out_ui_ne_expr_FU_1_0_1_238_i0_fu_forward_kernel_500072_503073;
  wire out_ui_ne_expr_FU_1_0_1_238_i1_fu_forward_kernel_500072_503076;
  wire out_ui_ne_expr_FU_1_0_1_238_i2_fu_forward_kernel_500072_503086;
  wire out_ui_ne_expr_FU_1_0_1_238_i3_fu_forward_kernel_500072_503089;
  wire out_ui_ne_expr_FU_1_0_1_238_i4_fu_forward_kernel_500072_503099;
  wire out_ui_ne_expr_FU_1_0_1_238_i5_fu_forward_kernel_500072_503102;
  wire out_ui_ne_expr_FU_32_0_32_239_i0_fu_forward_kernel_500072_502258;
  wire out_ui_ne_expr_FU_32_0_32_240_i0_fu_forward_kernel_500072_502270;
  wire out_ui_ne_expr_FU_32_0_32_241_i0_fu_forward_kernel_500072_502294;
  wire out_ui_ne_expr_FU_32_0_32_242_i0_fu_forward_kernel_500072_502400;
  wire out_ui_ne_expr_FU_32_0_32_243_i0_fu_forward_kernel_500072_502495;
  wire out_ui_ne_expr_FU_32_0_32_244_i0_fu_forward_kernel_500072_502590;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i0_fu_forward_kernel_500072_500093;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i10_fu_forward_kernel_500072_500504;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i11_fu_forward_kernel_500072_500522;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i12_fu_forward_kernel_500072_500525;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i13_fu_forward_kernel_500072_500528;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i14_fu_forward_kernel_500072_500531;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i15_fu_forward_kernel_500072_500534;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i16_fu_forward_kernel_500072_500582;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i17_fu_forward_kernel_500072_501689;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i18_fu_forward_kernel_500072_501770;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i19_fu_forward_kernel_500072_501773;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i1_fu_forward_kernel_500072_500135;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i20_fu_forward_kernel_500072_501776;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i21_fu_forward_kernel_500072_501779;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i22_fu_forward_kernel_500072_501782;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i23_fu_forward_kernel_500072_501807;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i24_fu_forward_kernel_500072_501953;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i25_fu_forward_kernel_500072_502031;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i26_fu_forward_kernel_500072_502034;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i27_fu_forward_kernel_500072_502037;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i28_fu_forward_kernel_500072_502040;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i29_fu_forward_kernel_500072_502043;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i2_fu_forward_kernel_500072_500161;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i30_fu_forward_kernel_500072_502068;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i31_fu_forward_kernel_500072_502150;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i32_fu_forward_kernel_500072_502163;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i3_fu_forward_kernel_500072_500194;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i4_fu_forward_kernel_500072_500264;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i5_fu_forward_kernel_500072_500390;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i6_fu_forward_kernel_500072_500398;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i7_fu_forward_kernel_500072_500428;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i8_fu_forward_kernel_500072_500452;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_245_i9_fu_forward_kernel_500072_500478;
  wire [21:0] out_ui_plus_expr_FU_32_0_32_246_i0_fu_forward_kernel_500072_502867;
  wire [21:0] out_ui_plus_expr_FU_32_0_32_247_i0_fu_forward_kernel_500072_503034;
  wire [20:0] out_ui_plus_expr_FU_32_0_32_248_i0_fu_forward_kernel_500072_503049;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_249_i0_fu_forward_kernel_500072_503063;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_250_i0_fu_forward_kernel_500072_500384;
  wire [26:0] out_ui_plus_expr_FU_32_32_32_250_i10_fu_forward_kernel_500072_502931;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_250_i11_fu_forward_kernel_500072_502946;
  wire [27:0] out_ui_plus_expr_FU_32_32_32_250_i12_fu_forward_kernel_500072_502961;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_250_i13_fu_forward_kernel_500072_502976;
  wire [26:0] out_ui_plus_expr_FU_32_32_32_250_i14_fu_forward_kernel_500072_502991;
  wire [27:0] out_ui_plus_expr_FU_32_32_32_250_i15_fu_forward_kernel_500072_503006;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_250_i16_fu_forward_kernel_500072_503021;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_250_i1_fu_forward_kernel_500072_501725;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_250_i2_fu_forward_kernel_500072_501989;
  wire [24:0] out_ui_plus_expr_FU_32_32_32_250_i3_fu_forward_kernel_500072_502789;
  wire [24:0] out_ui_plus_expr_FU_32_32_32_250_i4_fu_forward_kernel_500072_502819;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_250_i5_fu_forward_kernel_500072_502836;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_250_i6_fu_forward_kernel_500072_502852;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_250_i7_fu_forward_kernel_500072_502884;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_250_i8_fu_forward_kernel_500072_502899;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_250_i9_fu_forward_kernel_500072_502916;
  wire [63:0] out_ui_plus_expr_FU_64_64_64_251_i0_fu_forward_kernel_500072_500302;
  wire [63:0] out_ui_plus_expr_FU_64_64_64_251_i1_fu_forward_kernel_500072_500667;
  wire [63:0] out_ui_plus_expr_FU_64_64_64_251_i2_fu_forward_kernel_500072_501888;
  wire [63:0] out_ui_plus_expr_FU_64_64_64_251_i3_fu_forward_kernel_500072_502101;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_252_i0_fu_forward_kernel_500072_502195;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_253_i0_fu_forward_kernel_500072_502201;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i0_fu_forward_kernel_500072_500091;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i10_fu_forward_kernel_500072_500407;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i11_fu_forward_kernel_500072_500434;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i12_fu_forward_kernel_500072_500460;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i13_fu_forward_kernel_500072_500465;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i14_fu_forward_kernel_500072_500487;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i15_fu_forward_kernel_500072_500491;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i16_fu_forward_kernel_500072_500517;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i17_fu_forward_kernel_500072_500580;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i18_fu_forward_kernel_500072_500612;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i19_fu_forward_kernel_500072_500625;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i1_fu_forward_kernel_500072_500131;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i20_fu_forward_kernel_500072_500645;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i21_fu_forward_kernel_500072_500685;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i22_fu_forward_kernel_500072_501698;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i23_fu_forward_kernel_500072_501702;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i24_fu_forward_kernel_500072_501717;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i25_fu_forward_kernel_500072_501721;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i26_fu_forward_kernel_500072_501732;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i27_fu_forward_kernel_500072_501750;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i28_fu_forward_kernel_500072_501754;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i29_fu_forward_kernel_500072_501766;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i2_fu_forward_kernel_500072_500133;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i30_fu_forward_kernel_500072_501805;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i31_fu_forward_kernel_500072_501834;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i32_fu_forward_kernel_500072_501847;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i33_fu_forward_kernel_500072_501866;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i34_fu_forward_kernel_500072_501906;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i35_fu_forward_kernel_500072_501962;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i36_fu_forward_kernel_500072_501966;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i37_fu_forward_kernel_500072_501981;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i38_fu_forward_kernel_500072_501985;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i39_fu_forward_kernel_500072_501996;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i3_fu_forward_kernel_500072_500148;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i40_fu_forward_kernel_500072_502011;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i41_fu_forward_kernel_500072_502015;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i42_fu_forward_kernel_500072_502027;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i43_fu_forward_kernel_500072_502066;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i44_fu_forward_kernel_500072_502091;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i45_fu_forward_kernel_500072_502119;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i46_fu_forward_kernel_500072_502159;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i4_fu_forward_kernel_500072_500169;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i5_fu_forward_kernel_500072_500192;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i6_fu_forward_kernel_500072_500226;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i7_fu_forward_kernel_500072_500241;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i8_fu_forward_kernel_500072_500278;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_254_i9_fu_forward_kernel_500072_500329;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_255_i0_fu_forward_kernel_500072_502782;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_255_i1_fu_forward_kernel_500072_502786;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_255_i2_fu_forward_kernel_500072_502926;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_255_i3_fu_forward_kernel_500072_502929;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_255_i4_fu_forward_kernel_500072_502986;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_255_i5_fu_forward_kernel_500072_502989;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_256_i0_fu_forward_kernel_500072_502803;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i10_fu_forward_kernel_500072_502897;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_256_i1_fu_forward_kernel_500072_502814;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_256_i2_fu_forward_kernel_500072_502817;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i3_fu_forward_kernel_500072_502830;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i4_fu_forward_kernel_500072_502833;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i5_fu_forward_kernel_500072_502847;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i6_fu_forward_kernel_500072_502850;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i7_fu_forward_kernel_500072_502879;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i8_fu_forward_kernel_500072_502882;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_256_i9_fu_forward_kernel_500072_502894;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_257_i0_fu_forward_kernel_500072_502863;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_257_i1_fu_forward_kernel_500072_503031;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i0_fu_forward_kernel_500072_502910;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i1_fu_forward_kernel_500072_502914;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i2_fu_forward_kernel_500072_502941;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i3_fu_forward_kernel_500072_502944;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i4_fu_forward_kernel_500072_503016;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_258_i5_fu_forward_kernel_500072_503019;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_258_i6_fu_forward_kernel_500072_503060;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_259_i0_fu_forward_kernel_500072_502956;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_259_i1_fu_forward_kernel_500072_502959;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_259_i2_fu_forward_kernel_500072_502971;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_259_i3_fu_forward_kernel_500072_502974;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_259_i4_fu_forward_kernel_500072_503001;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_259_i5_fu_forward_kernel_500072_503004;
  wire [20:0] out_ui_rshift_expr_FU_32_0_32_260_i0_fu_forward_kernel_500072_503045;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4;
  wire [63:0] out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5;
  wire [31:0] out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6;
  wire [31:0] out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7;
  wire [31:0] out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8;
  wire [31:0] out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9;
  wire [63:0] out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10;
  wire [31:0] out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11;
  wire [7:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13;
  wire [63:0] out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14;
  wire [7:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12;
  wire [63:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_15;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_16;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_17;
  wire [31:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_18;
  wire [31:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_19;
  wire [63:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_20;
  wire [31:0] out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_21;
  
  BMEMORY_CTRLN #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
    .PORTSIZE_in3(2),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(2),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(2),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(2),
    .BITSIZE_out1(8),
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
    .BITSIZE_M_Rdata_ram(64),
    .PORTSIZE_M_Rdata_ram(2),
    .BITSIZE_Min_Wdata_ram(64),
    .PORTSIZE_Min_Wdata_ram(2),
    .BITSIZE_Mout_Wdata_ram(64),
    .PORTSIZE_Mout_Wdata_ram(2),
    .BITSIZE_Min_data_ram_size(7),
    .PORTSIZE_Min_data_ram_size(2),
    .BITSIZE_Mout_data_ram_size(7),
    .PORTSIZE_Mout_data_ram_size(2)) BMEMORY_CTRLN_198_i0 (.out1({null_out_signal_BMEMORY_CTRLN_198_i0_out1_1,
      out_BMEMORY_CTRLN_198_i0_BMEMORY_CTRLN_198_i0}),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0}),
    .in3({7'b0000000,
      out_conv_out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0_8_7}),
    .in4({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_BMEMORY_CTRLN_198_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_BMEMORY_CTRLN_198_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0 (.out1(out_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32),
    .in2(out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_8_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0 (.out1(out_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0),
    .sel(selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in2(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0 (.out1(out_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0),
    .sel(selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0),
    .in1(out_reg_90_reg_90),
    .in2(out_reg_131_reg_131));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0 (.out1(out_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0),
    .sel(selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0),
    .in1(out_reg_97_reg_97),
    .in2(out_reg_94_reg_94));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0 (.out1(out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0),
    .sel(selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0),
    .in1(out_conv_out_const_2_5_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_115_BMEMORY_CTRLN_198_i0_1_0_0 (.out1(out_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0),
    .sel(selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0),
    .in1(in_port_P1),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_254_i1_fu_forward_kernel_500072_500131));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_116_BMEMORY_CTRLN_198_i0_2_0_0 (.out1(out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0),
    .sel(selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0),
    .in1(out_conv_out_const_2_5_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0 (.out1(out_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0),
    .sel(selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0),
    .in1(out_reg_33_reg_33),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_254_i44_fu_forward_kernel_500072_502091));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0 (.out1(out_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0),
    .sel(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64),
    .in2(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_15));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0 (.out1(out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0),
    .sel(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0),
    .in1(out_reg_76_reg_76),
    .in2(out_reg_51_reg_51));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1 (.out1(out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1),
    .sel(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i5_fu_forward_kernel_500072_500192),
    .in2(out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0 (.out1(out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0),
    .sel(selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0),
    .in1(out_conv_out_const_2_5_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 (.out1(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .sel(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .in1(out_reg_69_reg_69),
    .in2(out_reg_28_reg_28));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 (.out1(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .sel(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i0_fu_forward_kernel_500072_500091),
    .in2(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0 (.out1(out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0),
    .sel(selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0),
    .in1(out_conv_out_const_3_7_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0 (.out1(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0),
    .sel(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0),
    .in1(out_reg_68_reg_68),
    .in2(out_reg_145_reg_145));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1 (.out1(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1),
    .sel(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1),
    .in1(out_reg_130_reg_130),
    .in2(out_IIdata_converter_FU_169_i0_fu_forward_kernel_500072_500678));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0 (.out1(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0),
    .sel(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0),
    .in1(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0),
    .in2(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0 (.out1(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0),
    .sel(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0),
    .in1(out_IIdata_converter_FU_154_i0_fu_forward_kernel_500072_500400),
    .in2(out_IIdata_converter_FU_167_i0_fu_forward_kernel_500072_501691));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1 (.out1(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1),
    .sel(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1),
    .in1(out_IIdata_converter_FU_180_i0_fu_forward_kernel_500072_501955),
    .in2(out_IIdata_converter_FU_189_i0_fu_forward_kernel_500072_502152));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0 (.out1(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0),
    .sel(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0),
    .in1(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0),
    .in2(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_253_reg_0_0_0_0 (.out1(out_MUX_253_reg_0_0_0_0),
    .sel(selector_MUX_253_reg_0_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i0_fu_forward_kernel_500072_500093),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_258_reg_102_0_0_0 (.out1(out_MUX_258_reg_102_0_0_0),
    .sel(selector_MUX_258_reg_102_0_0_0),
    .in1(out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0),
    .in2(out_ui_plus_expr_FU_64_64_64_251_i1_fu_forward_kernel_500072_500667));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_259_reg_103_0_0_0 (.out1(out_MUX_259_reg_103_0_0_0),
    .sel(selector_MUX_259_reg_103_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i17_fu_forward_kernel_500072_501689),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_265_reg_109_0_0_0 (.out1(out_MUX_265_reg_109_0_0_0),
    .sel(selector_MUX_265_reg_109_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i23_fu_forward_kernel_500072_501807),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_267_reg_110_0_0_0 (.out1(out_MUX_267_reg_110_0_0_0),
    .sel(selector_MUX_267_reg_110_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i28_fu_forward_kernel_500072_502040),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_268_reg_111_0_0_0 (.out1(out_MUX_268_reg_111_0_0_0),
    .sel(selector_MUX_268_reg_111_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i25_fu_forward_kernel_500072_502031),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_269_reg_112_0_0_0 (.out1(out_MUX_269_reg_112_0_0_0),
    .sel(selector_MUX_269_reg_112_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i26_fu_forward_kernel_500072_502034),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_270_reg_113_0_0_0 (.out1(out_MUX_270_reg_113_0_0_0),
    .sel(selector_MUX_270_reg_113_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i27_fu_forward_kernel_500072_502037),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_271_reg_114_0_0_0 (.out1(out_MUX_271_reg_114_0_0_0),
    .sel(selector_MUX_271_reg_114_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i29_fu_forward_kernel_500072_502043),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0 (.out1(out_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0),
    .sel(selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64),
    .in2(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_20));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_286_reg_128_0_0_0 (.out1(out_MUX_286_reg_128_0_0_0),
    .sel(selector_MUX_286_reg_128_0_0_0),
    .in1(out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0),
    .in2(out_ui_plus_expr_FU_64_64_64_251_i2_fu_forward_kernel_500072_501888));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_287_reg_129_0_0_0 (.out1(out_MUX_287_reg_129_0_0_0),
    .sel(selector_MUX_287_reg_129_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i24_fu_forward_kernel_500072_501953),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0 (.out1(out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0),
    .sel(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0),
    .in1(out_reg_93_reg_93),
    .in2(out_reg_91_reg_91));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1 (.out1(out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1),
    .sel(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i17_fu_forward_kernel_500072_500580),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_254_i18_fu_forward_kernel_500072_500612));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0 (.out1(out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0),
    .sel(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0),
    .in1(out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0),
    .in2(out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_296_reg_137_0_0_0 (.out1(out_MUX_296_reg_137_0_0_0),
    .sel(selector_MUX_296_reg_137_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i30_fu_forward_kernel_500072_502068),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_297_reg_138_0_0_0 (.out1(out_MUX_297_reg_138_0_0_0),
    .sel(selector_MUX_297_reg_138_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i32_fu_forward_kernel_500072_502163),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0 (.out1(out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0),
    .sel(selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0),
    .in1(out_conv_out_const_2_5_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(7),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 (.out1(out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .sel(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .in1(out_conv_out_const_2_5_7),
    .in2(out_const_3));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_303_reg_143_0_0_0 (.out1(out_MUX_303_reg_143_0_0_0),
    .sel(selector_MUX_303_reg_143_0_0_0),
    .in1(out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0),
    .in2(out_ui_plus_expr_FU_64_64_64_251_i3_fu_forward_kernel_500072_502101));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_304_reg_144_0_0_0 (.out1(out_MUX_304_reg_144_0_0_0),
    .sel(selector_MUX_304_reg_144_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i31_fu_forward_kernel_500072_502150),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_319_reg_23_0_0_0 (.out1(out_MUX_319_reg_23_0_0_0),
    .sel(selector_MUX_319_reg_23_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i2_fu_forward_kernel_500072_500161),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_320_reg_24_0_0_0 (.out1(out_MUX_320_reg_24_0_0_0),
    .sel(selector_MUX_320_reg_24_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i1_fu_forward_kernel_500072_500135),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_329_reg_32_0_0_0 (.out1(out_MUX_329_reg_32_0_0_0),
    .sel(selector_MUX_329_reg_32_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i3_fu_forward_kernel_500072_500194),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_331_reg_34_0_0_0 (.out1(out_MUX_331_reg_34_0_0_0),
    .sel(selector_MUX_331_reg_34_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i4_fu_forward_kernel_500072_500264),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_332_reg_35_0_0_0 (.out1(out_MUX_332_reg_35_0_0_0),
    .sel(selector_MUX_332_reg_35_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i7_fu_forward_kernel_500072_500428),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_333_reg_36_0_0_0 (.out1(out_MUX_333_reg_36_0_0_0),
    .sel(selector_MUX_333_reg_36_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i8_fu_forward_kernel_500072_500452),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_334_reg_37_0_0_0 (.out1(out_MUX_334_reg_37_0_0_0),
    .sel(selector_MUX_334_reg_37_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i9_fu_forward_kernel_500072_500478),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_335_reg_38_0_0_0 (.out1(out_MUX_335_reg_38_0_0_0),
    .sel(selector_MUX_335_reg_38_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i10_fu_forward_kernel_500072_500504),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_336_reg_39_0_0_0 (.out1(out_MUX_336_reg_39_0_0_0),
    .sel(selector_MUX_336_reg_39_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i14_fu_forward_kernel_500072_500531),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_338_reg_40_0_0_0 (.out1(out_MUX_338_reg_40_0_0_0),
    .sel(selector_MUX_338_reg_40_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i12_fu_forward_kernel_500072_500525),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_339_reg_41_0_0_0 (.out1(out_MUX_339_reg_41_0_0_0),
    .sel(selector_MUX_339_reg_41_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i13_fu_forward_kernel_500072_500528),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_340_reg_42_0_0_0 (.out1(out_MUX_340_reg_42_0_0_0),
    .sel(selector_MUX_340_reg_42_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i15_fu_forward_kernel_500072_500534),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_341_reg_43_0_0_0 (.out1(out_MUX_341_reg_43_0_0_0),
    .sel(selector_MUX_341_reg_43_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i11_fu_forward_kernel_500072_500522),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_360_reg_60_0_0_0 (.out1(out_MUX_360_reg_60_0_0_0),
    .sel(selector_MUX_360_reg_60_0_0_0),
    .in1(out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0),
    .in2(out_ui_plus_expr_FU_64_64_64_251_i0_fu_forward_kernel_500072_500302));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_361_reg_61_0_0_0 (.out1(out_MUX_361_reg_61_0_0_0),
    .sel(selector_MUX_361_reg_61_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i6_fu_forward_kernel_500072_500398),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_362_reg_62_0_0_0 (.out1(out_MUX_362_reg_62_0_0_0),
    .sel(selector_MUX_362_reg_62_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i5_fu_forward_kernel_500072_500390),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_385_reg_83_0_0_0 (.out1(out_MUX_385_reg_83_0_0_0),
    .sel(selector_MUX_385_reg_83_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i16_fu_forward_kernel_500072_500582),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_386_reg_84_0_0_0 (.out1(out_MUX_386_reg_84_0_0_0),
    .sel(selector_MUX_386_reg_84_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i21_fu_forward_kernel_500072_501779),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_387_reg_85_0_0_0 (.out1(out_MUX_387_reg_85_0_0_0),
    .sel(selector_MUX_387_reg_85_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i18_fu_forward_kernel_500072_501770),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_388_reg_86_0_0_0 (.out1(out_MUX_388_reg_86_0_0_0),
    .sel(selector_MUX_388_reg_86_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i19_fu_forward_kernel_500072_501773),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_389_reg_87_0_0_0 (.out1(out_MUX_389_reg_87_0_0_0),
    .sel(selector_MUX_389_reg_87_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i20_fu_forward_kernel_500072_501776),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0 (.out1(out_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0),
    .sel(selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_17),
    .in2(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_19));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_390_reg_88_0_0_0 (.out1(out_MUX_390_reg_88_0_0_0),
    .sel(selector_MUX_390_reg_88_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i22_fu_forward_kernel_500072_501782),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 (.out1(out_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .sel(selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .in1(out_reg_74_reg_74),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_254_i22_fu_forward_kernel_500072_501698));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0 (.out1(out_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0),
    .sel(selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0),
    .in1(out_reg_79_reg_79),
    .in2(out_reg_77_reg_77));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0 (.out1(out_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0),
    .sel(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64),
    .in2(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0 (.out1(out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0),
    .sel(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0),
    .in1(out_reg_119_reg_119),
    .in2(out_reg_117_reg_117));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1 (.out1(out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1),
    .sel(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i30_fu_forward_kernel_500072_501805),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_254_i31_fu_forward_kernel_500072_501834));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0 (.out1(out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0),
    .sel(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0),
    .in1(out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0),
    .in2(out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0 (.out1(out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0),
    .sel(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0),
    .in1(out_conv_out_const_2_5_8),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0 (.out1(out_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0),
    .sel(selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7),
    .in2(out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0 (.out1(out_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0),
    .sel(selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0),
    .in1(out_reg_146_reg_146),
    .in2(out_reg_116_reg_116));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0 (.out1(out_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0),
    .sel(selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0),
    .in1(out_reg_123_reg_123),
    .in2(out_reg_120_reg_120));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0 (.out1(out_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0),
    .sel(selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0),
    .in1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64),
    .in2(out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0 (.out1(out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0),
    .sel(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0),
    .in1(out_reg_17_reg_17),
    .in2(out_reg_139_reg_139));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1 (.out1(out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1),
    .sel(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i43_fu_forward_kernel_500072_502066),
    .in2(out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_32));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_10 (.out1(out_uu_conv_conn_obj_18_UUdata_converter_FU_uu_conv_10),
    .in1(out_reg_143_reg_143));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_11 (.out1(out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11),
    .in1(out_ui_bit_ior_concat_expr_FU_217_i1_fu_forward_kernel_500072_502198));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) UUdata_converter_FU_uu_conv_12 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12),
    .in1(out_reg_31_reg_31));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_13 (.out1(out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13),
    .in1(out_ui_bit_ior_concat_expr_FU_219_i0_fu_forward_kernel_500072_502200));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_14 (.out1(out_uu_conv_conn_obj_21_UUdata_converter_FU_uu_conv_14),
    .in1(out_reg_149_reg_149));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_15 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_15),
    .in1(out_reg_60_reg_60));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_16 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_16),
    .in1(out_UUdata_converter_FU_78_i0_fu_forward_kernel_500072_500454));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_17 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_17),
    .in1(out_reg_81_reg_81));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_18 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_18),
    .in1(out_conv_out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357_31_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_19 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_19),
    .in1(out_reg_82_reg_82));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_107_reg_107));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_20 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_20),
    .in1(out_reg_102_reg_102));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_21 (.out1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_21),
    .in1(out_UUdata_converter_FU_100_i0_fu_forward_kernel_500072_501711));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3),
    .in1(out_conv_out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453_31_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_108_reg_108));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_128_reg_128));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6),
    .in1(out_UUdata_converter_FU_122_i0_fu_forward_kernel_500072_501975));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7),
    .in1(out_reg_135_reg_135));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8),
    .in1(out_conv_out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548_31_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_9 (.out1(out_uu_conv_conn_obj_17_UUdata_converter_FU_uu_conv_9),
    .in1(out_reg_136_reg_136));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_500110.mem"),
    .MEMORY_INIT_file_b("0_array_ref_500110.mem"),
    .n_elements(1296),
    .data_size(32),
    .address_space_begin(MEM_var_500110_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500110_0 (.out1({null_out_signal_array_500110_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500110_0}),
    .Sout_Rdata_ram({null_out_signal_array_500110_0_Sout_Rdata_ram_1,
      null_out_signal_array_500110_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500110_0_Sout_DataRdy_1,
      null_out_signal_array_500110_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500110_0_proxy_out1_1,
      null_out_signal_array_500110_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1}),
    .in3({7'b0000000,
      out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0}),
    .in4({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_out1(64),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_500205.mem"),
    .MEMORY_INIT_file_b("0_array_ref_500205.mem"),
    .n_elements(256),
    .data_size(64),
    .address_space_begin(MEM_var_500205_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500205_0 (.out1({null_out_signal_array_500205_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0}),
    .Sout_Rdata_ram({null_out_signal_array_500205_0_Sout_Rdata_ram_1,
      null_out_signal_array_500205_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500205_0_Sout_DataRdy_1,
      null_out_signal_array_500205_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500205_0_proxy_out1_1,
      null_out_signal_array_500205_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      out_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1}),
    .in3({7'b0000000,
      out_conv_out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0_8_7}),
    .in4({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500245.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_500245_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500245_0 (.out1({null_out_signal_array_500245_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500245_0}),
    .Sout_Rdata_ram({null_out_signal_array_500245_0_Sout_Rdata_ram_1,
      null_out_signal_array_500245_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500245_0_Sout_DataRdy_1,
      null_out_signal_array_500245_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500245_0_proxy_out1_1,
      null_out_signal_array_500245_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_18}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_80_reg_80}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_73_reg_73}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500282.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_500282_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500282_0 (.out1({null_out_signal_array_500282_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500282_0}),
    .Sout_Rdata_ram({null_out_signal_array_500282_0_Sout_Rdata_ram_1,
      null_out_signal_array_500282_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500282_0_Sout_DataRdy_1,
      null_out_signal_array_500282_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500282_0_proxy_out1_1,
      null_out_signal_array_500282_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0}),
    .in2r({32'b00000000000000000000000000000000,
      out_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0}),
    .in2w({32'b00000000000000000000000000000000,
      out_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500333.mem"),
    .n_elements(25),
    .data_size(32),
    .address_space_begin(MEM_var_500333_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500333_0 (.out1({null_out_signal_array_500333_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_500333_0}),
    .Sout_Rdata_ram({null_out_signal_array_500333_0_Sout_Rdata_ram_1,
      null_out_signal_array_500333_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500333_0_Sout_DataRdy_1,
      null_out_signal_array_500333_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500333_0_proxy_out1_1,
      null_out_signal_array_500333_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_ui_pointer_plus_expr_FU_32_32_32_254_i9_fu_forward_kernel_500072_500329}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500438.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_500438_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500438_0 (.out1({null_out_signal_array_500438_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_array_500438_0}),
    .Sout_Rdata_ram({null_out_signal_array_500438_0_Sout_Rdata_ram_1,
      null_out_signal_array_500438_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500438_0_Sout_DataRdy_1,
      null_out_signal_array_500438_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500438_0_proxy_out1_1,
      null_out_signal_array_500438_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_16}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_78_reg_78}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_75_reg_75}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_out1(64),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_500593.mem"),
    .MEMORY_INIT_file_b("0_array_ref_500593.mem"),
    .n_elements(8),
    .data_size(64),
    .address_space_begin(MEM_var_500593_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500593_0 (.out1({null_out_signal_array_500593_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0}),
    .Sout_Rdata_ram({null_out_signal_array_500593_0_Sout_Rdata_ram_1,
      null_out_signal_array_500593_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500593_0_Sout_DataRdy_1,
      null_out_signal_array_500593_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500593_0_proxy_out1_1,
      null_out_signal_array_500593_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      out_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0}),
    .in3({7'b0000000,
      out_conv_out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0_8_7}),
    .in4({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500629.mem"),
    .n_elements(8),
    .data_size(32),
    .address_space_begin(MEM_var_500629_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500629_0 (.out1({null_out_signal_array_500629_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_array_500629_0}),
    .Sout_Rdata_ram({null_out_signal_array_500629_0_Sout_Rdata_ram_1,
      null_out_signal_array_500629_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500629_0_Sout_DataRdy_1,
      null_out_signal_array_500629_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500629_0_proxy_out1_1,
      null_out_signal_array_500629_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_98_reg_98}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_89_reg_89}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500649.mem"),
    .n_elements(8),
    .data_size(32),
    .address_space_begin(MEM_var_500649_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500649_0 (.out1({null_out_signal_array_500649_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_array_500649_0}),
    .Sout_Rdata_ram({null_out_signal_array_500649_0_Sout_Rdata_ram_1,
      null_out_signal_array_500649_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500649_0_Sout_DataRdy_1,
      null_out_signal_array_500649_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500649_0_proxy_out1_1,
      null_out_signal_array_500649_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0}),
    .in2r({32'b00000000000000000000000000000000,
      out_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0}),
    .in2w({32'b00000000000000000000000000000000,
      out_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_500689.mem"),
    .n_elements(2048),
    .data_size(32),
    .address_space_begin(MEM_var_500689_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_500689_0 (.out1({null_out_signal_array_500689_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_array_500689_0}),
    .Sout_Rdata_ram({null_out_signal_array_500689_0_Sout_Rdata_ram_1,
      null_out_signal_array_500689_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500689_0_Sout_DataRdy_1,
      null_out_signal_array_500689_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500689_0_proxy_out1_1,
      null_out_signal_array_500689_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_ui_pointer_plus_expr_FU_32_32_32_254_i21_fu_forward_kernel_500072_500685}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501706.mem"),
    .n_elements(8),
    .data_size(32),
    .address_space_begin(MEM_var_501706_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501706_0 (.out1({null_out_signal_array_501706_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_array_501706_0}),
    .Sout_Rdata_ram({null_out_signal_array_501706_0_Sout_Rdata_ram_1,
      null_out_signal_array_501706_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501706_0_Sout_DataRdy_1,
      null_out_signal_array_501706_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501706_0_proxy_out1_1,
      null_out_signal_array_501706_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_21}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_96_reg_96}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_92_reg_92}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501736.mem"),
    .n_elements(8),
    .data_size(32),
    .address_space_begin(MEM_var_501736_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501736_0 (.out1({null_out_signal_array_501736_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_array_501736_0}),
    .Sout_Rdata_ram({null_out_signal_array_501736_0_Sout_Rdata_ram_1,
      null_out_signal_array_501736_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501736_0_Sout_DataRdy_1,
      null_out_signal_array_501736_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501736_0_proxy_out1_1,
      null_out_signal_array_501736_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_95_reg_95}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_out1(64),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_501818.mem"),
    .MEMORY_INIT_file_b("0_array_ref_501818.mem"),
    .n_elements(4),
    .data_size(64),
    .address_space_begin(MEM_var_501818_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501818_0 (.out1({null_out_signal_array_501818_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0}),
    .Sout_Rdata_ram({null_out_signal_array_501818_0_Sout_Rdata_ram_1,
      null_out_signal_array_501818_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501818_0_Sout_DataRdy_1,
      null_out_signal_array_501818_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501818_0_proxy_out1_1,
      null_out_signal_array_501818_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      out_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0}),
    .in3({7'b0000000,
      out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0_8_7}),
    .in4({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501851.mem"),
    .n_elements(4),
    .data_size(32),
    .address_space_begin(MEM_var_501851_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501851_0 (.out1({null_out_signal_array_501851_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_array_501851_0}),
    .Sout_Rdata_ram({null_out_signal_array_501851_0_Sout_Rdata_ram_1,
      null_out_signal_array_501851_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501851_0_Sout_DataRdy_1,
      null_out_signal_array_501851_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501851_0_proxy_out1_1,
      null_out_signal_array_501851_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_16_UUdata_converter_FU_uu_conv_8}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_124_reg_124}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_115_reg_115}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501870.mem"),
    .n_elements(4),
    .data_size(32),
    .address_space_begin(MEM_var_501870_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501870_0 (.out1({null_out_signal_array_501870_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_array_501870_0}),
    .Sout_Rdata_ram({null_out_signal_array_501870_0_Sout_Rdata_ram_1,
      null_out_signal_array_501870_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501870_0_Sout_DataRdy_1,
      null_out_signal_array_501870_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501870_0_proxy_out1_1,
      null_out_signal_array_501870_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0}),
    .in2r({32'b00000000000000000000000000000000,
      out_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0}),
    .in2w({32'b00000000000000000000000000000000,
      out_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501910.mem"),
    .n_elements(32),
    .data_size(32),
    .address_space_begin(MEM_var_501910_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501910_0 (.out1({null_out_signal_array_501910_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_array_501910_0}),
    .Sout_Rdata_ram({null_out_signal_array_501910_0_Sout_Rdata_ram_1,
      null_out_signal_array_501910_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501910_0_Sout_DataRdy_1,
      null_out_signal_array_501910_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501910_0_proxy_out1_1,
      null_out_signal_array_501910_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_ui_pointer_plus_expr_FU_32_32_32_254_i34_fu_forward_kernel_500072_501906}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_501970.mem"),
    .n_elements(4),
    .data_size(32),
    .address_space_begin(MEM_var_501970_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_501970_0 (.out1({null_out_signal_array_501970_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_array_501970_0}),
    .Sout_Rdata_ram({null_out_signal_array_501970_0_Sout_Rdata_ram_1,
      null_out_signal_array_501970_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501970_0_Sout_DataRdy_1,
      null_out_signal_array_501970_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501970_0_proxy_out1_1,
      null_out_signal_array_501970_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_122_reg_122}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_118_reg_118}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      out_const_3}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      out_const_7}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_502000.mem"),
    .n_elements(4),
    .data_size(32),
    .address_space_begin(MEM_var_502000_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_502000_0 (.out1({null_out_signal_array_502000_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_array_502000_0}),
    .Sout_Rdata_ram({null_out_signal_array_502000_0_Sout_Rdata_ram_1,
      null_out_signal_array_502000_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_502000_0_Sout_DataRdy_1,
      null_out_signal_array_502000_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_502000_0_proxy_out1_1,
      null_out_signal_array_502000_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_121_reg_121}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(64),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_out1(64),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_502079.mem"),
    .MEMORY_INIT_file_b("0_array_ref_502079.mem"),
    .n_elements(2),
    .data_size(64),
    .address_space_begin(MEM_var_502079_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_502079_0 (.out1({out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0,
      out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0}),
    .Sout_Rdata_ram({null_out_signal_array_502079_0_Sout_Rdata_ram_1,
      null_out_signal_array_502079_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_502079_0_Sout_DataRdy_1,
      null_out_signal_array_502079_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_502079_0_proxy_out1_1,
      null_out_signal_array_502079_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      out_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0}),
    .in2({out_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0,
      out_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1}),
    .in3({out_conv_out_const_4_8_7,
      out_conv_out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0_8_7}),
    .in4({out_const_7,
      out_const_7}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD,
      fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE,
      fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2r(32),
    .PORTSIZE_in2r(2),
    .BITSIZE_in2w(32),
    .PORTSIZE_in2w(2),
    .BITSIZE_in3r(7),
    .PORTSIZE_in3r(2),
    .BITSIZE_in3w(7),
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
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file("array_ref_502123.mem"),
    .n_elements(8),
    .data_size(32),
    .address_space_begin(MEM_var_502123_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2r(32),
    .PORTSIZE_proxy_in2r(2),
    .BITSIZE_proxy_in2w(32),
    .PORTSIZE_proxy_in2w(2),
    .BITSIZE_proxy_in3r(7),
    .PORTSIZE_proxy_in3r(2),
    .BITSIZE_proxy_in3w(7),
    .PORTSIZE_proxy_in3w(2),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(2),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_502123_0 (.out1({null_out_signal_array_502123_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_array_502123_0}),
    .Sout_Rdata_ram({null_out_signal_array_502123_0_Sout_Rdata_ram_1,
      null_out_signal_array_502123_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_502123_0_Sout_DataRdy_1,
      null_out_signal_array_502123_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_502123_0_proxy_out1_1,
      null_out_signal_array_502123_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_ui_pointer_plus_expr_FU_32_32_32_254_i45_fu_forward_kernel_500072_502119}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_3}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_7}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2r({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3r({7'b0000000,
      7'b0000000}),
    .proxy_in3w({7'b0000000,
      7'b0000000}),
    .proxy_in4r({1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  ARRAY_1D_STD_BRAM_NN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(2),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(2),
    .BITSIZE_in3(7),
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
    .BITSIZE_out1(64),
    .PORTSIZE_out1(2),
    .BITSIZE_S_addr_ram(32),
    .PORTSIZE_S_addr_ram(2),
    .BITSIZE_S_Wdata_ram(64),
    .PORTSIZE_S_Wdata_ram(2),
    .BITSIZE_Sin_Rdata_ram(64),
    .PORTSIZE_Sin_Rdata_ram(2),
    .BITSIZE_Sout_Rdata_ram(64),
    .PORTSIZE_Sout_Rdata_ram(2),
    .BITSIZE_S_data_ram_size(7),
    .PORTSIZE_S_data_ram_size(2),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(2),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(2),
    .MEMORY_INIT_file_a("array_ref_502208.mem"),
    .MEMORY_INIT_file_b("0_array_ref_502208.mem"),
    .n_elements(2),
    .data_size(32),
    .address_space_begin(MEM_var_502208_500072),
    .address_space_rangesize(8192),
    .BUS_PIPELINED(1),
    .BRAM_BITSIZE(32),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .BITSIZE_proxy_in1(64),
    .PORTSIZE_proxy_in1(2),
    .BITSIZE_proxy_in2(32),
    .PORTSIZE_proxy_in2(2),
    .BITSIZE_proxy_in3(7),
    .PORTSIZE_proxy_in3(2),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(2),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(2),
    .BITSIZE_proxy_out1(64),
    .PORTSIZE_proxy_out1(2)) array_502208_0 (.out1({null_out_signal_array_502208_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_20_i0_array_502208_0}),
    .Sout_Rdata_ram({null_out_signal_array_502208_0_Sout_Rdata_ram_1,
      null_out_signal_array_502208_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_502208_0_Sout_DataRdy_1,
      null_out_signal_array_502208_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_502208_0_proxy_out1_1,
      null_out_signal_array_502208_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({out_uu_conv_conn_obj_20_UUdata_converter_FU_uu_conv_13,
      out_uu_conv_conn_obj_19_UUdata_converter_FU_uu_conv_11}),
    .in2({out_reg_1_reg_1,
      out_reg_22_reg_22}),
    .in3({out_const_3,
      out_conv_out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0_8_7}),
    .in4({out_const_7,
      out_const_7}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD,
      fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE,
      fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0}),
    .S_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Sin_Rdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .S_data_ram_size({7'b0000000,
      7'b0000000}),
    .Sin_DataRdy({1'b0,
      1'b0}),
    .proxy_in1({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .proxy_in2({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in3({7'b0000000,
      7'b0000000}),
    .proxy_sel_LOAD({1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0}));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b00000000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b100000)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1000000)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b10000000)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b100000000)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b100000000000)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b01000)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(13),
    .value(13'b1010001000000)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b101100111)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b10111101)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b110010001)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(10),
    .value(10'b1111111111)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111111)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500110_500072)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500205_500072)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500245_500072)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500282_500072)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500333_500072)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500438_500072)) const_35 (.out1(out_const_35));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500593_500072)) const_36 (.out1(out_const_36));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500629_500072)) const_37 (.out1(out_const_37));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500649_500072)) const_38 (.out1(out_const_38));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500689_500072)) const_39 (.out1(out_const_39));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b01000000)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501706_500072)) const_40 (.out1(out_const_40));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501736_500072)) const_41 (.out1(out_const_41));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501818_500072)) const_42 (.out1(out_const_42));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501851_500072)) const_43 (.out1(out_const_43));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501870_500072)) const_44 (.out1(out_const_44));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501910_500072)) const_45 (.out1(out_const_45));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501970_500072)) const_46 (.out1(out_const_46));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_502000_500072)) const_47 (.out1(out_const_47));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_502079_500072)) const_48 (.out1(out_const_48));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_502123_500072)) const_49 (.out1(out_const_49));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b01010)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_502208_500072)) const_50 (.out1(out_const_50));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b01111111111)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(32)) conv_out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0_64_32 (.out1(out_conv_out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0_64_32),
    .in1(out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(32)) conv_out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0_64_32 (.out1(out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0_64_32),
    .in1(out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(32)) conv_out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0_64_32 (.out1(out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0_64_32),
    .in1(out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(32)) conv_out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0_64_32 (.out1(out_conv_out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0_64_32),
    .in1(out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(32)) conv_out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0_64_32 (.out1(out_conv_out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0_64_32),
    .in1(out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0));
  UUdata_converter_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(32)) conv_out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453_31_32 (.out1(out_conv_out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453_31_32),
    .in1(out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453));
  UUdata_converter_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(32)) conv_out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548_31_32 (.out1(out_conv_out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548_31_32),
    .in1(out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548));
  UUdata_converter_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(32)) conv_out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357_31_32 (.out1(out_conv_out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357_31_32),
    .in1(out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0_8_7),
    .in1(out_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0_8_7),
    .in1(out_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0_8_7),
    .in1(out_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0_8_7),
    .in1(out_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0_8_7),
    .in1(out_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0_8_7),
    .in1(out_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(5),
    .BITSIZE_out1(7)) conv_out_const_2_5_7 (.out1(out_conv_out_const_2_5_7),
    .in1(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(5),
    .BITSIZE_out1(8)) conv_out_const_2_5_8 (.out1(out_conv_out_const_2_5_8),
    .in1(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_30_14_32 (.out1(out_conv_out_const_30_14_32),
    .in1(out_const_30));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_31_14_32 (.out1(out_conv_out_const_31_14_32),
    .in1(out_const_31));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_32_14_32 (.out1(out_conv_out_const_32_14_32),
    .in1(out_const_32));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_33_14_32 (.out1(out_conv_out_const_33_14_32),
    .in1(out_const_33));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_34_14_32 (.out1(out_conv_out_const_34_14_32),
    .in1(out_const_34));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_35_14_32 (.out1(out_conv_out_const_35_14_32),
    .in1(out_const_35));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_36_14_32 (.out1(out_conv_out_const_36_14_32),
    .in1(out_const_36));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_37_14_32 (.out1(out_conv_out_const_37_14_32),
    .in1(out_const_37));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_38_14_32 (.out1(out_conv_out_const_38_14_32),
    .in1(out_const_38));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_39_14_32 (.out1(out_conv_out_const_39_14_32),
    .in1(out_const_39));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(8)) conv_out_const_3_7_8 (.out1(out_conv_out_const_3_7_8),
    .in1(out_const_3));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_40_14_32 (.out1(out_conv_out_const_40_14_32),
    .in1(out_const_40));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_41_14_32 (.out1(out_conv_out_const_41_14_32),
    .in1(out_const_41));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_42_14_32 (.out1(out_conv_out_const_42_14_32),
    .in1(out_const_42));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_43_14_32 (.out1(out_conv_out_const_43_14_32),
    .in1(out_const_43));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_44_14_32 (.out1(out_conv_out_const_44_14_32),
    .in1(out_const_44));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_45_14_32 (.out1(out_conv_out_const_45_14_32),
    .in1(out_const_45));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_46_14_32 (.out1(out_conv_out_const_46_14_32),
    .in1(out_const_46));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_47_14_32 (.out1(out_conv_out_const_47_14_32),
    .in1(out_const_47));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_48_14_32 (.out1(out_conv_out_const_48_14_32),
    .in1(out_const_48));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_49_14_32 (.out1(out_conv_out_const_49_14_32),
    .in1(out_const_49));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_const_4_8_7 (.out1(out_conv_out_const_4_8_7),
    .in1(out_const_4));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_50_14_32 (.out1(out_conv_out_const_50_14_32),
    .in1(out_const_50));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32 (.out1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(64)) conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64 (.out1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_64),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_8_32 (.out1(out_conv_out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12_8_32),
    .in1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_12));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500091 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i0_fu_forward_kernel_500072_500091),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_0_reg_0));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500093 (.out1(out_ui_plus_expr_FU_32_0_32_245_i0_fu_forward_kernel_500072_500093),
    .in1(out_reg_0_reg_0),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500094 (.out1(out_UUdata_converter_FU_26_i0_fu_forward_kernel_500072_500094),
    .in1(out_ui_ne_expr_FU_32_0_32_239_i0_fu_forward_kernel_500072_502258));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_500095 (.out1(out_read_cond_FU_27_i0_fu_forward_kernel_500072_500095),
    .in1(out_UUdata_converter_FU_26_i0_fu_forward_kernel_500072_500094));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500131 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i1_fu_forward_kernel_500072_500131),
    .in1(out_reg_25_reg_25),
    .in2(out_reg_24_reg_24));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500133 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i2_fu_forward_kernel_500072_500133),
    .in1(out_reg_26_reg_26),
    .in2(out_reg_24_reg_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500135 (.out1(out_ui_plus_expr_FU_32_0_32_245_i1_fu_forward_kernel_500072_500135),
    .in1(out_reg_24_reg_24),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500136 (.out1(out_UUdata_converter_FU_51_i0_fu_forward_kernel_500072_500136),
    .in1(out_ui_ne_expr_FU_32_0_32_240_i0_fu_forward_kernel_500072_502270));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500148 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i3_fu_forward_kernel_500072_500148),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_227_i0_fu_forward_kernel_500072_500154));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_500154 (.out1(out_ui_lshift_expr_FU_32_0_32_227_i0_fu_forward_kernel_500072_500154),
    .in1(out_reg_23_reg_23),
    .in2(out_const_26));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500161 (.out1(out_ui_plus_expr_FU_32_0_32_245_i2_fu_forward_kernel_500072_500161),
    .in1(out_reg_23_reg_23),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500169 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i4_fu_forward_kernel_500072_500169),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_bit_ior_concat_expr_FU_213_i0_fu_forward_kernel_500072_500173));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500173 (.out1(out_ui_bit_ior_concat_expr_FU_213_i0_fu_forward_kernel_500072_500173),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i1_fu_forward_kernel_500072_502809),
    .in2(out_const_10),
    .in3(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500185 (.out1(out_UUdata_converter_FU_54_i0_fu_forward_kernel_500072_500185),
    .in1(out_ui_eq_expr_FU_32_0_32_220_i0_fu_forward_kernel_500072_502289));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500192 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i5_fu_forward_kernel_500072_500192),
    .in1(out_reg_3_reg_3),
    .in2(out_reg_32_reg_32));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500194 (.out1(out_ui_plus_expr_FU_32_0_32_245_i3_fu_forward_kernel_500072_500194),
    .in1(out_reg_32_reg_32),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500195 (.out1(out_UUdata_converter_FU_57_i0_fu_forward_kernel_500072_500195),
    .in1(out_ui_ne_expr_FU_32_0_32_241_i0_fu_forward_kernel_500072_502294));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_500196 (.out1(out_read_cond_FU_58_i0_fu_forward_kernel_500072_500196),
    .in1(out_UUdata_converter_FU_57_i0_fu_forward_kernel_500072_500195));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500224 (.out1(out_ui_lshift_expr_FU_32_0_32_228_i0_fu_forward_kernel_500072_500224),
    .in1(out_reg_43_reg_43),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(29),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500225 (.out1(out_ui_bit_ior_concat_expr_FU_214_i0_fu_forward_kernel_500072_500225),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i2_fu_forward_kernel_500072_502822),
    .in2(out_ui_bit_and_expr_FU_8_0_8_211_i0_fu_forward_kernel_500072_502825),
    .in3(out_const_9));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500226 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i6_fu_forward_kernel_500072_500226),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i1_fu_forward_kernel_500072_502302));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500241 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i7_fu_forward_kernel_500072_500241),
    .in1(out_reg_6_reg_6),
    .in2(out_reg_55_reg_55));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500254 (.out1(out_ui_bit_ior_concat_expr_FU_214_i1_fu_forward_kernel_500072_500254),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i5_fu_forward_kernel_500072_502887),
    .in2(out_ui_bit_and_expr_FU_8_0_8_211_i3_fu_forward_kernel_500072_502890),
    .in3(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500258 (.out1(out_ui_lshift_expr_FU_32_0_32_229_i0_fu_forward_kernel_500072_500258),
    .in1(out_reg_34_reg_34),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500264 (.out1(out_ui_plus_expr_FU_32_0_32_245_i4_fu_forward_kernel_500072_500264),
    .in1(out_reg_34_reg_34),
    .in2(out_const_7));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500268 (.out1(out_max_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_500268),
    .in1(out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502353),
    .in2(out_const_0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500278 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i8_fu_forward_kernel_500072_500278),
    .in1(out_reg_4_reg_4),
    .in2(out_reg_55_reg_55));
  ui_plus_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_500302 (.out1(out_ui_plus_expr_FU_64_64_64_251_i0_fu_forward_kernel_500072_500302),
    .in1(out_reg_60_reg_60),
    .in2(out_reg_72_reg_72));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500320 (.out1(out_IIdata_converter_FU_156_i0_fu_forward_kernel_500072_500320),
    .in1(out_UIdata_converter_FU_155_i0_fu_forward_kernel_500072_502633));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500329 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i9_fu_forward_kernel_500072_500329),
    .in1(out_reg_18_reg_18),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i15_fu_forward_kernel_500072_502627));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500384 (.out1(out_ui_plus_expr_FU_32_32_32_250_i0_fu_forward_kernel_500072_500384),
    .in1(out_reg_62_reg_62),
    .in2(out_reg_63_reg_63));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500390 (.out1(out_ui_plus_expr_FU_32_0_32_245_i5_fu_forward_kernel_500072_500390),
    .in1(out_reg_62_reg_62),
    .in2(out_const_7));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500392 (.out1(out_ASSIGN_UNSIGNED_FU_143_i0_fu_forward_kernel_500072_500392),
    .in1(out_ui_bit_ior_concat_expr_FU_215_i2_fu_forward_kernel_500072_502622));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500398 (.out1(out_ui_plus_expr_FU_32_0_32_245_i6_fu_forward_kernel_500072_500398),
    .in1(out_reg_61_reg_61),
    .in2(out_const_7));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500400 (.out1(out_IIdata_converter_FU_154_i0_fu_forward_kernel_500072_500400),
    .in1(out_UIdata_converter_FU_153_i0_fu_forward_kernel_500072_502630));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500407 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i10_fu_forward_kernel_500072_500407),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i13_fu_forward_kernel_500072_502616));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_500411 (.out1(out_ui_bit_ior_concat_expr_FU_215_i0_fu_forward_kernel_500072_500411),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i22_fu_forward_kernel_500072_502964),
    .in2(out_ui_bit_and_expr_FU_8_0_8_212_i0_fu_forward_kernel_500072_502967),
    .in3(out_const_8));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500415 (.out1(out_ASSIGN_UNSIGNED_FU_152_i0_fu_forward_kernel_500072_500415),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i12_fu_forward_kernel_500072_502614));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500419 (.out1(out_ui_bit_ior_concat_expr_FU_216_i0_fu_forward_kernel_500072_500419),
    .in1(out_ui_lshift_expr_FU_32_0_32_236_i0_fu_forward_kernel_500072_502919),
    .in2(out_ui_bit_and_expr_FU_1_0_1_209_i0_fu_forward_kernel_500072_502922),
    .in3(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500422 (.out1(out_ui_lshift_expr_FU_32_0_32_228_i1_fu_forward_kernel_500072_500422),
    .in1(out_reg_35_reg_35),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500428 (.out1(out_ui_plus_expr_FU_32_0_32_245_i7_fu_forward_kernel_500072_500428),
    .in1(out_reg_35_reg_35),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500430 (.out1(out_ui_bit_ior_concat_expr_FU_216_i1_fu_forward_kernel_500072_500430),
    .in1(out_ui_lshift_expr_FU_32_0_32_236_i1_fu_forward_kernel_500072_502949),
    .in2(out_ui_bit_and_expr_FU_1_0_1_209_i1_fu_forward_kernel_500072_502952),
    .in3(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500434 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i11_fu_forward_kernel_500072_500434),
    .in1(out_reg_5_reg_5),
    .in2(out_reg_53_reg_53));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500443 (.out1(out_ui_bit_ior_concat_expr_FU_214_i2_fu_forward_kernel_500072_500443),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i3_fu_forward_kernel_500072_502839),
    .in2(out_ui_bit_and_expr_FU_8_0_8_211_i1_fu_forward_kernel_500072_502843),
    .in3(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500447 (.out1(out_ui_lshift_expr_FU_32_0_32_229_i1_fu_forward_kernel_500072_500447),
    .in1(out_reg_36_reg_36),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500452 (.out1(out_ui_plus_expr_FU_32_0_32_245_i8_fu_forward_kernel_500072_500452),
    .in1(out_reg_36_reg_36),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500454 (.out1(out_UUdata_converter_FU_78_i0_fu_forward_kernel_500072_500454),
    .in1(out_conv_out_ARRAY_1D_STD_BRAM_NN_1_i0_array_500205_0_64_32));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500460 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i12_fu_forward_kernel_500072_500460),
    .in1(out_reg_3_reg_3),
    .in2(out_reg_52_reg_52));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500465 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i13_fu_forward_kernel_500072_500465),
    .in1(out_reg_4_reg_4),
    .in2(out_reg_54_reg_54));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500469 (.out1(out_ui_bit_ior_concat_expr_FU_214_i3_fu_forward_kernel_500072_500469),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i4_fu_forward_kernel_500072_502855),
    .in2(out_ui_bit_and_expr_FU_8_0_8_211_i2_fu_forward_kernel_500072_502858),
    .in3(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500473 (.out1(out_ui_lshift_expr_FU_32_0_32_229_i2_fu_forward_kernel_500072_500473),
    .in1(out_reg_37_reg_37),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500478 (.out1(out_ui_plus_expr_FU_32_0_32_245_i9_fu_forward_kernel_500072_500478),
    .in1(out_reg_37_reg_37),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(10),
    .BITSIZE_in3(4),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(10)) fu_forward_kernel_500072_500480 (.out1(out_ui_bit_ior_concat_expr_FU_217_i0_fu_forward_kernel_500072_500480),
    .in1(out_ui_lshift_expr_FU_32_0_32_235_i0_fu_forward_kernel_500072_502870),
    .in2(out_ui_bit_and_expr_FU_16_0_16_207_i0_fu_forward_kernel_500072_502874),
    .in3(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500487 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i14_fu_forward_kernel_500072_500487),
    .in1(out_reg_5_reg_5),
    .in2(out_reg_54_reg_54));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500491 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i15_fu_forward_kernel_500072_500491),
    .in1(out_reg_4_reg_4),
    .in2(out_reg_56_reg_56));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500495 (.out1(out_ui_bit_ior_concat_expr_FU_214_i4_fu_forward_kernel_500072_500495),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i6_fu_forward_kernel_500072_502902),
    .in2(out_ui_bit_and_expr_FU_8_0_8_211_i4_fu_forward_kernel_500072_502905),
    .in3(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500499 (.out1(out_ui_lshift_expr_FU_32_0_32_229_i3_fu_forward_kernel_500072_500499),
    .in1(out_reg_38_reg_38),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500504 (.out1(out_ui_plus_expr_FU_32_0_32_245_i10_fu_forward_kernel_500072_500504),
    .in1(out_reg_38_reg_38),
    .in2(out_const_7));
  rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_500507 (.out1(out_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_500507),
    .in1(out_cond_expr_FU_32_32_32_32_199_i0_fu_forward_kernel_500072_502378),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500517 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i16_fu_forward_kernel_500072_500517),
    .in1(out_reg_6_reg_6),
    .in2(out_reg_56_reg_56));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500522 (.out1(out_ui_plus_expr_FU_32_0_32_245_i11_fu_forward_kernel_500072_500522),
    .in1(out_reg_43_reg_43),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500525 (.out1(out_ui_plus_expr_FU_32_0_32_245_i12_fu_forward_kernel_500072_500525),
    .in1(out_reg_40_reg_40),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500528 (.out1(out_ui_plus_expr_FU_32_0_32_245_i13_fu_forward_kernel_500072_500528),
    .in1(out_reg_41_reg_41),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500531 (.out1(out_ui_plus_expr_FU_32_0_32_245_i14_fu_forward_kernel_500072_500531),
    .in1(out_reg_39_reg_39),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500534 (.out1(out_ui_plus_expr_FU_32_0_32_245_i15_fu_forward_kernel_500072_500534),
    .in1(out_reg_42_reg_42),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_500540 (.out1(out_ui_lshift_expr_FU_32_0_32_229_i4_fu_forward_kernel_500072_500540),
    .in1(out_reg_35_reg_35),
    .in2(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500549 (.out1(out_UUdata_converter_FU_77_i0_fu_forward_kernel_500072_500549),
    .in1(out_ui_eq_expr_FU_32_0_32_221_i0_fu_forward_kernel_500072_502330));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500566 (.out1(out_UUdata_converter_FU_70_i0_fu_forward_kernel_500072_500566),
    .in1(out_ui_eq_expr_FU_32_0_32_221_i1_fu_forward_kernel_500072_502386));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500580 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i17_fu_forward_kernel_500072_500580),
    .in1(out_reg_7_reg_7),
    .in2(out_reg_83_reg_83));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500582 (.out1(out_ui_plus_expr_FU_32_0_32_245_i16_fu_forward_kernel_500072_500582),
    .in1(out_reg_83_reg_83),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500583 (.out1(out_UUdata_converter_FU_86_i0_fu_forward_kernel_500072_500583),
    .in1(out_ui_ne_expr_FU_32_0_32_242_i0_fu_forward_kernel_500072_502400));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_500584 (.out1(out_read_cond_FU_87_i0_fu_forward_kernel_500072_500584),
    .in1(out_UUdata_converter_FU_86_i0_fu_forward_kernel_500072_500583));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500612 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i18_fu_forward_kernel_500072_500612),
    .in1(out_reg_7_reg_7),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i3_fu_forward_kernel_500072_502408));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500625 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i19_fu_forward_kernel_500072_500625),
    .in1(out_reg_10_reg_10),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i6_fu_forward_kernel_500072_502446));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500638 (.out1(out_max_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_500638),
    .in1(out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502449),
    .in2(out_const_0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500645 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i20_fu_forward_kernel_500072_500645),
    .in1(out_reg_8_reg_8),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i6_fu_forward_kernel_500072_502446));
  ui_plus_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_500667 (.out1(out_ui_plus_expr_FU_64_64_64_251_i1_fu_forward_kernel_500072_500667),
    .in1(out_reg_102_reg_102),
    .in2(out_reg_105_reg_105));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500678 (.out1(out_IIdata_converter_FU_169_i0_fu_forward_kernel_500072_500678),
    .in1(out_UIdata_converter_FU_168_i0_fu_forward_kernel_500072_502660));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500685 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i21_fu_forward_kernel_500072_500685),
    .in1(out_reg_19_reg_19),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i17_fu_forward_kernel_500072_502654));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_501680 (.out1(out_ui_bit_ior_concat_expr_FU_218_i0_fu_forward_kernel_500072_501680),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i11_fu_forward_kernel_500072_502994),
    .in2(out_reg_101_reg_101),
    .in3(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_501684 (.out1(out_ui_lshift_expr_FU_32_0_32_230_i0_fu_forward_kernel_500072_501684),
    .in1(out_reg_103_reg_103),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501689 (.out1(out_ui_plus_expr_FU_32_0_32_245_i17_fu_forward_kernel_500072_501689),
    .in1(out_reg_103_reg_103),
    .in2(out_const_7));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501691 (.out1(out_IIdata_converter_FU_167_i0_fu_forward_kernel_500072_501691),
    .in1(out_UIdata_converter_FU_166_i0_fu_forward_kernel_500072_502657));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501698 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i22_fu_forward_kernel_500072_501698),
    .in1(out_reg_4_reg_4),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i16_fu_forward_kernel_500072_502649));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501702 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i23_fu_forward_kernel_500072_501702),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i4_fu_forward_kernel_500072_502429));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501711 (.out1(out_UUdata_converter_FU_100_i0_fu_forward_kernel_500072_501711),
    .in1(out_conv_out_ARRAY_1D_STD_BRAM_NN_6_i0_array_500593_0_64_32));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_501717 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i24_fu_forward_kernel_500072_501717),
    .in1(out_reg_7_reg_7),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i4_fu_forward_kernel_500072_502427));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501721 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i25_fu_forward_kernel_500072_501721),
    .in1(out_reg_8_reg_8),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i5_fu_forward_kernel_500072_502434));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501725 (.out1(out_ui_plus_expr_FU_32_32_32_250_i1_fu_forward_kernel_500072_501725),
    .in1(out_reg_106_reg_106),
    .in2(out_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_array_501706_0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501732 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i26_fu_forward_kernel_500072_501732),
    .in1(out_reg_11_reg_11),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i5_fu_forward_kernel_500072_502434));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501750 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i27_fu_forward_kernel_500072_501750),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i5_fu_forward_kernel_500072_502434));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501754 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i28_fu_forward_kernel_500072_501754),
    .in1(out_reg_8_reg_8),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i7_fu_forward_kernel_500072_502458));
  rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501759 (.out1(out_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_501759),
    .in1(out_cond_expr_FU_32_32_32_32_199_i1_fu_forward_kernel_500072_502470),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501766 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i29_fu_forward_kernel_500072_501766),
    .in1(out_reg_10_reg_10),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i7_fu_forward_kernel_500072_502458));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501770 (.out1(out_ui_plus_expr_FU_32_0_32_245_i18_fu_forward_kernel_500072_501770),
    .in1(out_reg_85_reg_85),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501773 (.out1(out_ui_plus_expr_FU_32_0_32_245_i19_fu_forward_kernel_500072_501773),
    .in1(out_reg_86_reg_86),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501776 (.out1(out_ui_plus_expr_FU_32_0_32_245_i20_fu_forward_kernel_500072_501776),
    .in1(out_reg_87_reg_87),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501779 (.out1(out_ui_plus_expr_FU_32_0_32_245_i21_fu_forward_kernel_500072_501779),
    .in1(out_reg_84_reg_84),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501782 (.out1(out_ui_plus_expr_FU_32_0_32_245_i22_fu_forward_kernel_500072_501782),
    .in1(out_reg_88_reg_88),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_501791 (.out1(out_UUdata_converter_FU_98_i0_fu_forward_kernel_500072_501791),
    .in1(out_ui_eq_expr_FU_32_0_32_222_i0_fu_forward_kernel_500072_502477));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_501792 (.out1(out_read_cond_FU_105_i0_fu_forward_kernel_500072_501792),
    .in1(out_reg_99_reg_99));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_501805 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i30_fu_forward_kernel_500072_501805),
    .in1(out_reg_12_reg_12),
    .in2(out_reg_109_reg_109));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501807 (.out1(out_ui_plus_expr_FU_32_0_32_245_i23_fu_forward_kernel_500072_501807),
    .in1(out_reg_109_reg_109),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_501808 (.out1(out_UUdata_converter_FU_108_i0_fu_forward_kernel_500072_501808),
    .in1(out_ui_ne_expr_FU_32_0_32_243_i0_fu_forward_kernel_500072_502495));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_501809 (.out1(out_read_cond_FU_109_i0_fu_forward_kernel_500072_501809),
    .in1(out_UUdata_converter_FU_108_i0_fu_forward_kernel_500072_501808));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_501834 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i31_fu_forward_kernel_500072_501834),
    .in1(out_reg_12_reg_12),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i5_fu_forward_kernel_500072_502503));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501847 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i32_fu_forward_kernel_500072_501847),
    .in1(out_reg_15_reg_15),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i10_fu_forward_kernel_500072_502541));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501859 (.out1(out_max_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_501859),
    .in1(out_UIdata_converter_FU_123_i0_fu_forward_kernel_500072_502544),
    .in2(out_const_0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501866 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i33_fu_forward_kernel_500072_501866),
    .in1(out_reg_13_reg_13),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i10_fu_forward_kernel_500072_502541));
  ui_plus_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_501888 (.out1(out_ui_plus_expr_FU_64_64_64_251_i2_fu_forward_kernel_500072_501888),
    .in1(out_reg_128_reg_128),
    .in2(out_reg_133_reg_133));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501899 (.out1(out_IIdata_converter_FU_182_i0_fu_forward_kernel_500072_501899),
    .in1(out_UIdata_converter_FU_181_i0_fu_forward_kernel_500072_502685));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501906 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i34_fu_forward_kernel_500072_501906),
    .in1(out_reg_20_reg_20),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i19_fu_forward_kernel_500072_502679));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_501944 (.out1(out_ui_bit_ior_concat_expr_FU_215_i1_fu_forward_kernel_500072_501944),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i24_fu_forward_kernel_500072_503009),
    .in2(out_reg_127_reg_127),
    .in3(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_501948 (.out1(out_ui_lshift_expr_FU_32_0_32_231_i0_fu_forward_kernel_500072_501948),
    .in1(out_reg_129_reg_129),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501953 (.out1(out_ui_plus_expr_FU_32_0_32_245_i24_fu_forward_kernel_500072_501953),
    .in1(out_reg_129_reg_129),
    .in2(out_const_7));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501955 (.out1(out_IIdata_converter_FU_180_i0_fu_forward_kernel_500072_501955),
    .in1(out_UIdata_converter_FU_179_i0_fu_forward_kernel_500072_502682));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501962 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i35_fu_forward_kernel_500072_501962),
    .in1(out_reg_8_reg_8),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i18_fu_forward_kernel_500072_502674));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501966 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i36_fu_forward_kernel_500072_501966),
    .in1(out_reg_14_reg_14),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i8_fu_forward_kernel_500072_502524));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501975 (.out1(out_UUdata_converter_FU_122_i0_fu_forward_kernel_500072_501975),
    .in1(out_conv_out_ARRAY_1D_STD_BRAM_NN_12_i0_array_501818_0_64_32));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_501981 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i37_fu_forward_kernel_500072_501981),
    .in1(out_reg_12_reg_12),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i6_fu_forward_kernel_500072_502522));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501985 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i38_fu_forward_kernel_500072_501985),
    .in1(out_reg_13_reg_13),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i9_fu_forward_kernel_500072_502529));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501989 (.out1(out_ui_plus_expr_FU_32_32_32_250_i2_fu_forward_kernel_500072_501989),
    .in1(out_reg_134_reg_134),
    .in2(out_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_array_501970_0));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_501996 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i39_fu_forward_kernel_500072_501996),
    .in1(out_reg_16_reg_16),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i9_fu_forward_kernel_500072_502529));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_502011 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i40_fu_forward_kernel_500072_502011),
    .in1(out_reg_14_reg_14),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i9_fu_forward_kernel_500072_502529));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_502015 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i41_fu_forward_kernel_500072_502015),
    .in1(out_reg_13_reg_13),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i11_fu_forward_kernel_500072_502553));
  rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_502020 (.out1(out_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_502020),
    .in1(out_cond_expr_FU_32_32_32_32_199_i2_fu_forward_kernel_500072_502565),
    .in2(out_const_5));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_502027 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i42_fu_forward_kernel_500072_502027),
    .in1(out_reg_15_reg_15),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i11_fu_forward_kernel_500072_502553));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502031 (.out1(out_ui_plus_expr_FU_32_0_32_245_i25_fu_forward_kernel_500072_502031),
    .in1(out_reg_111_reg_111),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502034 (.out1(out_ui_plus_expr_FU_32_0_32_245_i26_fu_forward_kernel_500072_502034),
    .in1(out_reg_112_reg_112),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502037 (.out1(out_ui_plus_expr_FU_32_0_32_245_i27_fu_forward_kernel_500072_502037),
    .in1(out_reg_113_reg_113),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502040 (.out1(out_ui_plus_expr_FU_32_0_32_245_i28_fu_forward_kernel_500072_502040),
    .in1(out_reg_110_reg_110),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502043 (.out1(out_ui_plus_expr_FU_32_0_32_245_i29_fu_forward_kernel_500072_502043),
    .in1(out_reg_114_reg_114),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502052 (.out1(out_UUdata_converter_FU_120_i0_fu_forward_kernel_500072_502052),
    .in1(out_ui_eq_expr_FU_32_0_32_223_i0_fu_forward_kernel_500072_502572));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502053 (.out1(out_read_cond_FU_127_i0_fu_forward_kernel_500072_502053),
    .in1(out_reg_125_reg_125));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_502066 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i43_fu_forward_kernel_500072_502066),
    .in1(out_reg_17_reg_17),
    .in2(out_reg_137_reg_137));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502068 (.out1(out_ui_plus_expr_FU_32_0_32_245_i30_fu_forward_kernel_500072_502068),
    .in1(out_reg_137_reg_137),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502069 (.out1(out_UUdata_converter_FU_130_i0_fu_forward_kernel_500072_502069),
    .in1(out_ui_ne_expr_FU_32_0_32_244_i0_fu_forward_kernel_500072_502590));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502070 (.out1(out_read_cond_FU_131_i0_fu_forward_kernel_500072_502070),
    .in1(out_UUdata_converter_FU_130_i0_fu_forward_kernel_500072_502069));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_502091 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i44_fu_forward_kernel_500072_502091),
    .in1(out_reg_17_reg_17),
    .in2(out_ui_lshift_expr_FU_32_0_32_232_i7_fu_forward_kernel_500072_502598));
  ui_plus_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_502101 (.out1(out_ui_plus_expr_FU_64_64_64_251_i3_fu_forward_kernel_500072_502101),
    .in1(out_reg_143_reg_143),
    .in2(out_reg_148_reg_148));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502112 (.out1(out_IIdata_converter_FU_191_i0_fu_forward_kernel_500072_502112),
    .in1(out_UIdata_converter_FU_190_i0_fu_forward_kernel_500072_502710));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_502119 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i45_fu_forward_kernel_500072_502119),
    .in1(out_reg_21_reg_21),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i21_fu_forward_kernel_500072_502704));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_502141 (.out1(out_ui_bit_ior_concat_expr_FU_216_i2_fu_forward_kernel_500072_502141),
    .in1(out_ui_lshift_expr_FU_32_0_32_236_i2_fu_forward_kernel_500072_503024),
    .in2(out_reg_142_reg_142),
    .in3(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502145 (.out1(out_ui_lshift_expr_FU_32_0_32_228_i2_fu_forward_kernel_500072_502145),
    .in1(out_reg_144_reg_144),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502150 (.out1(out_ui_plus_expr_FU_32_0_32_245_i31_fu_forward_kernel_500072_502150),
    .in1(out_reg_144_reg_144),
    .in2(out_const_7));
  IIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502152 (.out1(out_IIdata_converter_FU_189_i0_fu_forward_kernel_500072_502152),
    .in1(out_UIdata_converter_FU_188_i0_fu_forward_kernel_500072_502707));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_502159 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_254_i46_fu_forward_kernel_500072_502159),
    .in1(out_reg_13_reg_13),
    .in2(out_ui_lshift_expr_FU_32_0_32_234_i20_fu_forward_kernel_500072_502699));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502163 (.out1(out_ui_plus_expr_FU_32_0_32_245_i32_fu_forward_kernel_500072_502163),
    .in1(out_reg_138_reg_138),
    .in2(out_const_7));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502168 (.out1(out_UUdata_converter_FU_134_i0_fu_forward_kernel_500072_502168),
    .in1(out_ui_eq_expr_FU_32_0_32_224_i0_fu_forward_kernel_500072_502601));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502169 (.out1(out_read_cond_FU_136_i0_fu_forward_kernel_500072_502169),
    .in1(out_reg_140_reg_140));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502172 (.out1(out_UUdata_converter_FU_144_i0_fu_forward_kernel_500072_502172),
    .in1(out_ui_eq_expr_FU_32_0_32_225_i0_fu_forward_kernel_500072_502604));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502176 (.out1(out_UUdata_converter_FU_158_i0_fu_forward_kernel_500072_502176),
    .in1(out_ui_eq_expr_FU_32_0_32_225_i1_fu_forward_kernel_500072_502639));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502180 (.out1(out_UUdata_converter_FU_171_i0_fu_forward_kernel_500072_502180),
    .in1(out_ui_eq_expr_FU_32_0_32_226_i0_fu_forward_kernel_500072_502664));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502181 (.out1(out_read_cond_FU_172_i0_fu_forward_kernel_500072_502181),
    .in1(out_reg_104_reg_104));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502184 (.out1(out_UUdata_converter_FU_184_i0_fu_forward_kernel_500072_502184),
    .in1(out_ui_eq_expr_FU_32_0_32_222_i1_fu_forward_kernel_500072_502689));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502185 (.out1(out_read_cond_FU_185_i0_fu_forward_kernel_500072_502185),
    .in1(out_reg_132_reg_132));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502188 (.out1(out_UUdata_converter_FU_193_i0_fu_forward_kernel_500072_502188),
    .in1(out_ui_eq_expr_FU_32_0_32_223_i1_fu_forward_kernel_500072_502714));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_502189 (.out1(out_read_cond_FU_194_i0_fu_forward_kernel_500072_502189),
    .in1(out_reg_147_reg_147));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502194 (.out1(out_UUdata_converter_FU_195_i0_fu_forward_kernel_500072_502194),
    .in1(out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i0_array_502079_0_64_32));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_502195 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_252_i0_fu_forward_kernel_500072_502195),
    .in1(out_reg_17_reg_17),
    .in2(out_const_10));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502197 (.out1(out_UUdata_converter_FU_196_i0_fu_forward_kernel_500072_502197),
    .in1(out_conv_out_ARRAY_1D_STD_BRAM_NN_18_i1_array_502079_0_64_32));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(10),
    .BITSIZE_in3(4),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(10)) fu_forward_kernel_500072_502198 (.out1(out_ui_bit_ior_concat_expr_FU_217_i1_fu_forward_kernel_500072_502198),
    .in1(out_ui_lshift_expr_FU_32_0_32_235_i1_fu_forward_kernel_500072_503037),
    .in2(out_ui_bit_and_expr_FU_16_0_16_207_i1_fu_forward_kernel_500072_503040),
    .in3(out_const_19));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_in3(4),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(11)) fu_forward_kernel_500072_502200 (.out1(out_ui_bit_ior_concat_expr_FU_219_i0_fu_forward_kernel_500072_502200),
    .in1(out_ui_lshift_expr_FU_32_0_32_237_i0_fu_forward_kernel_500072_503052),
    .in2(out_ui_bit_and_expr_FU_16_0_16_208_i0_fu_forward_kernel_500072_503055),
    .in3(out_const_21));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_502201 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_253_i0_fu_forward_kernel_500072_502201),
    .in1(out_addr_expr_FU_48_i0_fu_forward_kernel_500072_502726),
    .in2(out_const_9));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(13),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502258 (.out1(out_ui_ne_expr_FU_32_0_32_239_i0_fu_forward_kernel_500072_502258),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i0_fu_forward_kernel_500072_500093),
    .in2(out_const_20));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502263 (.out1(out_addr_expr_FU_23_i0_fu_forward_kernel_500072_502263),
    .in1(out_conv_out_const_30_14_32));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502270 (.out1(out_ui_ne_expr_FU_32_0_32_240_i0_fu_forward_kernel_500072_502270),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i1_fu_forward_kernel_500072_500135),
    .in2(out_const_14));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502276 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i0_fu_forward_kernel_500072_502276),
    .in1(out_reg_23_reg_23),
    .in2(out_const_24));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(28),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_502279 (.out1(out_ui_bit_ior_concat_expr_FU_218_i1_fu_forward_kernel_500072_502279),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i9_fu_forward_kernel_500072_502793),
    .in2(out_ui_bit_and_expr_FU_8_0_8_210_i0_fu_forward_kernel_500072_502798),
    .in3(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502283 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i0_fu_forward_kernel_500072_502283),
    .in1(out_ui_bit_ior_concat_expr_FU_218_i1_fu_forward_kernel_500072_502279),
    .in2(out_const_9));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502289 (.out1(out_ui_eq_expr_FU_32_0_32_220_i0_fu_forward_kernel_500072_502289),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i2_fu_forward_kernel_500072_500161),
    .in2(out_const_12));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502294 (.out1(out_ui_ne_expr_FU_32_0_32_241_i0_fu_forward_kernel_500072_502294),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i3_fu_forward_kernel_500072_500194),
    .in2(out_const_16));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502299 (.out1(out_addr_expr_FU_29_i0_fu_forward_kernel_500072_502299),
    .in1(out_conv_out_const_31_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502302 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i1_fu_forward_kernel_500072_502302),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i0_fu_forward_kernel_500072_500225),
    .in2(out_const_24));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502307 (.out1(out_addr_expr_FU_30_i0_fu_forward_kernel_500072_502307),
    .in1(out_conv_out_const_33_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502311 (.out1(out_addr_expr_FU_31_i0_fu_forward_kernel_500072_502311),
    .in1(out_conv_out_const_35_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502315 (.out1(out_addr_expr_FU_32_i0_fu_forward_kernel_500072_502315),
    .in1(out_conv_out_const_32_14_32));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502330 (.out1(out_ui_eq_expr_FU_32_0_32_221_i0_fu_forward_kernel_500072_502330),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i10_fu_forward_kernel_500072_500504),
    .in2(out_const_11));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502336 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i2_fu_forward_kernel_500072_502336),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i2_fu_forward_kernel_500072_500443),
    .in2(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502338 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i0_fu_forward_kernel_500072_502338),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i2_fu_forward_kernel_500072_500443),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502343 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i1_fu_forward_kernel_500072_502343),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i3_fu_forward_kernel_500072_500469),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502350 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i2_fu_forward_kernel_500072_502350),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i1_fu_forward_kernel_500072_500254),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502353 (.out1(out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502353),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500282_0));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502357 (.out1(out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502357),
    .in1(out_max_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_500268));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502362 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i3_fu_forward_kernel_500072_502362),
    .in1(out_ui_bit_ior_concat_expr_FU_214_i4_fu_forward_kernel_500072_500495),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502365 (.out1(out_UIdata_converter_FU_81_i0_fu_forward_kernel_500072_502365),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500245_0));
  lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502371 (.out1(out_lt_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502371),
    .in1(out_UIdata_converter_FU_81_i0_fu_forward_kernel_500072_502365),
    .in2(out_const_0));
  plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502375 (.out1(out_plus_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502375),
    .in1(out_UIdata_converter_FU_81_i0_fu_forward_kernel_500072_502365),
    .in2(out_const_6));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502378 (.out1(out_cond_expr_FU_32_32_32_32_199_i0_fu_forward_kernel_500072_502378),
    .in1(out_lt_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502371),
    .in2(out_plus_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502375),
    .in3(out_UIdata_converter_FU_81_i0_fu_forward_kernel_500072_502365));
  IUdata_converter_FU #(.BITSIZE_in1(22),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502384 (.out1(out_IUdata_converter_FU_82_i0_fu_forward_kernel_500072_502384),
    .in1(out_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_500507));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502386 (.out1(out_ui_eq_expr_FU_32_0_32_221_i1_fu_forward_kernel_500072_502386),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i15_fu_forward_kernel_500072_500534),
    .in2(out_const_11));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502400 (.out1(out_ui_ne_expr_FU_32_0_32_242_i0_fu_forward_kernel_500072_502400),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i16_fu_forward_kernel_500072_500582),
    .in2(out_const_13));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502405 (.out1(out_addr_expr_FU_34_i0_fu_forward_kernel_500072_502405),
    .in1(out_conv_out_const_36_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502408 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i3_fu_forward_kernel_500072_502408),
    .in1(out_reg_85_reg_85),
    .in2(out_const_24));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502413 (.out1(out_addr_expr_FU_35_i0_fu_forward_kernel_500072_502413),
    .in1(out_conv_out_const_38_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502417 (.out1(out_addr_expr_FU_36_i0_fu_forward_kernel_500072_502417),
    .in1(out_conv_out_const_40_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502421 (.out1(out_addr_expr_FU_37_i0_fu_forward_kernel_500072_502421),
    .in1(out_conv_out_const_37_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502427 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i4_fu_forward_kernel_500072_502427),
    .in1(out_reg_86_reg_86),
    .in2(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502429 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i4_fu_forward_kernel_500072_502429),
    .in1(out_reg_86_reg_86),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502434 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i5_fu_forward_kernel_500072_502434),
    .in1(out_reg_87_reg_87),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502446 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i6_fu_forward_kernel_500072_502446),
    .in1(out_reg_84_reg_84),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502449 (.out1(out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502449),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_array_500649_0));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502453 (.out1(out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502453),
    .in1(out_max_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_500638));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502458 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i7_fu_forward_kernel_500072_502458),
    .in1(out_reg_88_reg_88),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502461 (.out1(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502461),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_array_500629_0));
  lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502464 (.out1(out_lt_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_502464),
    .in1(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502461),
    .in2(out_const_0));
  plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502467 (.out1(out_plus_expr_FU_32_0_32_203_i1_fu_forward_kernel_500072_502467),
    .in1(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502461),
    .in2(out_const_6));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502470 (.out1(out_cond_expr_FU_32_32_32_32_199_i1_fu_forward_kernel_500072_502470),
    .in1(out_lt_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_502464),
    .in2(out_plus_expr_FU_32_0_32_203_i1_fu_forward_kernel_500072_502467),
    .in3(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502461));
  IUdata_converter_FU #(.BITSIZE_in1(22),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502475 (.out1(out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502475),
    .in1(out_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_501759));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502477 (.out1(out_ui_eq_expr_FU_32_0_32_222_i0_fu_forward_kernel_500072_502477),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i22_fu_forward_kernel_500072_501782),
    .in2(out_const_10));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502484 (.out1(out_addr_expr_FU_39_i0_fu_forward_kernel_500072_502484),
    .in1(out_conv_out_const_41_14_32));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502495 (.out1(out_ui_ne_expr_FU_32_0_32_243_i0_fu_forward_kernel_500072_502495),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i23_fu_forward_kernel_500072_501807),
    .in2(out_const_12));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502500 (.out1(out_addr_expr_FU_40_i0_fu_forward_kernel_500072_502500),
    .in1(out_conv_out_const_42_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502503 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i5_fu_forward_kernel_500072_502503),
    .in1(out_reg_111_reg_111),
    .in2(out_const_24));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502508 (.out1(out_addr_expr_FU_41_i0_fu_forward_kernel_500072_502508),
    .in1(out_conv_out_const_44_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502512 (.out1(out_addr_expr_FU_42_i0_fu_forward_kernel_500072_502512),
    .in1(out_conv_out_const_46_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502516 (.out1(out_addr_expr_FU_43_i0_fu_forward_kernel_500072_502516),
    .in1(out_conv_out_const_43_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502522 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i6_fu_forward_kernel_500072_502522),
    .in1(out_reg_112_reg_112),
    .in2(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502524 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i8_fu_forward_kernel_500072_502524),
    .in1(out_reg_112_reg_112),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502529 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i9_fu_forward_kernel_500072_502529),
    .in1(out_reg_113_reg_113),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502541 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i10_fu_forward_kernel_500072_502541),
    .in1(out_reg_110_reg_110),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502544 (.out1(out_UIdata_converter_FU_123_i0_fu_forward_kernel_500072_502544),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_array_501870_0));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502548 (.out1(out_IUdata_converter_FU_124_i0_fu_forward_kernel_500072_502548),
    .in1(out_max_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_501859));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502553 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i11_fu_forward_kernel_500072_502553),
    .in1(out_reg_114_reg_114),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502556 (.out1(out_UIdata_converter_FU_125_i0_fu_forward_kernel_500072_502556),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_array_501851_0));
  lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502559 (.out1(out_lt_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_502559),
    .in1(out_UIdata_converter_FU_125_i0_fu_forward_kernel_500072_502556),
    .in2(out_const_0));
  plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502562 (.out1(out_plus_expr_FU_32_0_32_203_i2_fu_forward_kernel_500072_502562),
    .in1(out_UIdata_converter_FU_125_i0_fu_forward_kernel_500072_502556),
    .in2(out_const_6));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502565 (.out1(out_cond_expr_FU_32_32_32_32_199_i2_fu_forward_kernel_500072_502565),
    .in1(out_lt_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_502559),
    .in2(out_plus_expr_FU_32_0_32_203_i2_fu_forward_kernel_500072_502562),
    .in3(out_UIdata_converter_FU_125_i0_fu_forward_kernel_500072_502556));
  IUdata_converter_FU #(.BITSIZE_in1(22),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502570 (.out1(out_IUdata_converter_FU_126_i0_fu_forward_kernel_500072_502570),
    .in1(out_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_502020));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502572 (.out1(out_ui_eq_expr_FU_32_0_32_223_i0_fu_forward_kernel_500072_502572),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i29_fu_forward_kernel_500072_502043),
    .in2(out_const_9));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502579 (.out1(out_addr_expr_FU_45_i0_fu_forward_kernel_500072_502579),
    .in1(out_conv_out_const_47_14_32));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502590 (.out1(out_ui_ne_expr_FU_32_0_32_244_i0_fu_forward_kernel_500072_502590),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i30_fu_forward_kernel_500072_502068),
    .in2(out_const_11));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502595 (.out1(out_addr_expr_FU_46_i0_fu_forward_kernel_500072_502595),
    .in1(out_conv_out_const_48_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502598 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i7_fu_forward_kernel_500072_502598),
    .in1(out_reg_138_reg_138),
    .in2(out_const_24));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502601 (.out1(out_ui_eq_expr_FU_32_0_32_224_i0_fu_forward_kernel_500072_502601),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i32_fu_forward_kernel_500072_502163),
    .in2(out_const_8));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502604 (.out1(out_ui_eq_expr_FU_32_0_32_225_i0_fu_forward_kernel_500072_502604),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i6_fu_forward_kernel_500072_500398),
    .in2(out_const_18));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502608 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i8_fu_forward_kernel_500072_502608),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i0_fu_forward_kernel_500072_500419),
    .in2(out_const_24));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_502611 (.out1(out_ui_bit_ior_concat_expr_FU_218_i2_fu_forward_kernel_500072_502611),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i10_fu_forward_kernel_500072_502934),
    .in2(out_reg_66_reg_66),
    .in3(out_const_24));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502614 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i12_fu_forward_kernel_500072_502614),
    .in1(out_ui_bit_ior_concat_expr_FU_218_i2_fu_forward_kernel_500072_502611),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502616 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i13_fu_forward_kernel_500072_502616),
    .in1(out_ui_bit_ior_concat_expr_FU_215_i0_fu_forward_kernel_500072_500411),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502619 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i14_fu_forward_kernel_500072_502619),
    .in1(out_reg_61_reg_61),
    .in2(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_502622 (.out1(out_ui_bit_ior_concat_expr_FU_215_i2_fu_forward_kernel_500072_502622),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i23_fu_forward_kernel_500072_502979),
    .in2(out_ui_bit_and_expr_FU_8_0_8_212_i1_fu_forward_kernel_500072_502982),
    .in3(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502627 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i15_fu_forward_kernel_500072_502627),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i0_fu_forward_kernel_500072_500384),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502630 (.out1(out_UIdata_converter_FU_153_i0_fu_forward_kernel_500072_502630),
    .in1(out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500110_0));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502633 (.out1(out_UIdata_converter_FU_155_i0_fu_forward_kernel_500072_502633),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_array_500333_0));
  IUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_502637 (.out1(out_IUdata_converter_FU_157_i0_fu_forward_kernel_500072_502637),
    .in1(out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502639 (.out1(out_ui_eq_expr_FU_32_0_32_225_i1_fu_forward_kernel_500072_502639),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i5_fu_forward_kernel_500072_500390),
    .in2(out_const_18));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502645 (.out1(out_addr_expr_FU_33_i0_fu_forward_kernel_500072_502645),
    .in1(out_conv_out_const_34_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502649 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i16_fu_forward_kernel_500072_502649),
    .in1(out_reg_103_reg_103),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502654 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i17_fu_forward_kernel_500072_502654),
    .in1(out_ui_bit_ior_concat_expr_FU_218_i0_fu_forward_kernel_500072_501680),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502657 (.out1(out_UIdata_converter_FU_166_i0_fu_forward_kernel_500072_502657),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500282_0));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502660 (.out1(out_UIdata_converter_FU_168_i0_fu_forward_kernel_500072_502660),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_array_500689_0));
  IUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_502662 (.out1(out_IUdata_converter_FU_170_i0_fu_forward_kernel_500072_502662),
    .in1(out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(9),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502664 (.out1(out_ui_eq_expr_FU_32_0_32_226_i0_fu_forward_kernel_500072_502664),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i17_fu_forward_kernel_500072_501689),
    .in2(out_const_15));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502670 (.out1(out_addr_expr_FU_38_i0_fu_forward_kernel_500072_502670),
    .in1(out_conv_out_const_39_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502674 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i18_fu_forward_kernel_500072_502674),
    .in1(out_reg_129_reg_129),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502679 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i19_fu_forward_kernel_500072_502679),
    .in1(out_ui_bit_ior_concat_expr_FU_215_i1_fu_forward_kernel_500072_501944),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502682 (.out1(out_UIdata_converter_FU_179_i0_fu_forward_kernel_500072_502682),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_array_500649_0));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502685 (.out1(out_UIdata_converter_FU_181_i0_fu_forward_kernel_500072_502685),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_array_501910_0));
  IUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_502687 (.out1(out_IUdata_converter_FU_183_i0_fu_forward_kernel_500072_502687),
    .in1(out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502689 (.out1(out_ui_eq_expr_FU_32_0_32_222_i1_fu_forward_kernel_500072_502689),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i24_fu_forward_kernel_500072_501953),
    .in2(out_const_10));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502695 (.out1(out_addr_expr_FU_44_i0_fu_forward_kernel_500072_502695),
    .in1(out_conv_out_const_45_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502699 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i20_fu_forward_kernel_500072_502699),
    .in1(out_reg_144_reg_144),
    .in2(out_const_8));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502704 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i21_fu_forward_kernel_500072_502704),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i2_fu_forward_kernel_500072_502141),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502707 (.out1(out_UIdata_converter_FU_188_i0_fu_forward_kernel_500072_502707),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_array_501870_0));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502710 (.out1(out_UIdata_converter_FU_190_i0_fu_forward_kernel_500072_502710),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_array_502123_0));
  IUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_forward_kernel_500072_502712 (.out1(out_IUdata_converter_FU_192_i0_fu_forward_kernel_500072_502712),
    .in1(out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502714 (.out1(out_ui_eq_expr_FU_32_0_32_223_i1_fu_forward_kernel_500072_502714),
    .in1(out_ui_plus_expr_FU_32_0_32_245_i31_fu_forward_kernel_500072_502150),
    .in2(out_const_9));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502720 (.out1(out_addr_expr_FU_47_i0_fu_forward_kernel_500072_502720),
    .in1(out_conv_out_const_49_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502726 (.out1(out_addr_expr_FU_48_i0_fu_forward_kernel_500072_502726),
    .in1(out_conv_out_const_50_14_32));
  ui_rshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(2),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_502782 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i0_fu_forward_kernel_500072_502782),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i0_fu_forward_kernel_500072_502276),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_502786 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i1_fu_forward_kernel_500072_502786),
    .in1(out_reg_23_reg_23),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(25),
    .BITSIZE_out1(25)) fu_forward_kernel_500072_502789 (.out1(out_ui_plus_expr_FU_32_32_32_250_i3_fu_forward_kernel_500072_502789),
    .in1(out_ui_rshift_expr_FU_32_0_32_255_i0_fu_forward_kernel_500072_502782),
    .in2(out_ui_rshift_expr_FU_32_0_32_255_i1_fu_forward_kernel_500072_502786));
  ui_lshift_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502793 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i9_fu_forward_kernel_500072_502793),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i3_fu_forward_kernel_500072_502789),
    .in2(out_const_24));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_502798 (.out1(out_ui_bit_and_expr_FU_8_0_8_210_i0_fu_forward_kernel_500072_502798),
    .in1(out_reg_23_reg_23),
    .in2(out_const_26));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502803 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i0_fu_forward_kernel_500072_502803),
    .in1(out_ui_lshift_expr_FU_32_0_32_233_i0_fu_forward_kernel_500072_502283),
    .in2(out_const_9));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(28),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_502806 (.out1(out_ui_bit_ior_concat_expr_FU_216_i3_fu_forward_kernel_500072_502806),
    .in1(out_ui_lshift_expr_FU_32_0_32_236_i3_fu_forward_kernel_500072_503066),
    .in2(out_ui_bit_and_expr_FU_1_0_1_209_i3_fu_forward_kernel_500072_503069),
    .in3(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502809 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i1_fu_forward_kernel_500072_502809),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i3_fu_forward_kernel_500072_502806),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(3),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_502814 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i1_fu_forward_kernel_500072_502814),
    .in1(out_ui_lshift_expr_FU_32_0_32_229_i4_fu_forward_kernel_500072_500540),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_502817 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i2_fu_forward_kernel_500072_502817),
    .in1(out_reg_43_reg_43),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(25),
    .BITSIZE_out1(25)) fu_forward_kernel_500072_502819 (.out1(out_ui_plus_expr_FU_32_32_32_250_i4_fu_forward_kernel_500072_502819),
    .in1(out_reg_44_reg_44),
    .in2(out_ui_rshift_expr_FU_32_0_32_256_i2_fu_forward_kernel_500072_502817));
  ui_lshift_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(3),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502822 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i2_fu_forward_kernel_500072_502822),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i4_fu_forward_kernel_500072_502819),
    .in2(out_const_9));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502825 (.out1(out_ui_bit_and_expr_FU_8_0_8_211_i0_fu_forward_kernel_500072_502825),
    .in1(out_reg_43_reg_43),
    .in2(out_const_27));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502830 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i3_fu_forward_kernel_500072_502830),
    .in1(out_reg_40_reg_40),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502833 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i4_fu_forward_kernel_500072_502833),
    .in1(out_ui_lshift_expr_FU_32_0_32_229_i1_fu_forward_kernel_500072_500447),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502836 (.out1(out_ui_plus_expr_FU_32_32_32_250_i5_fu_forward_kernel_500072_502836),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i3_fu_forward_kernel_500072_502830),
    .in2(out_reg_45_reg_45));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502839 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i3_fu_forward_kernel_500072_502839),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i5_fu_forward_kernel_500072_502836),
    .in2(out_const_9));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502843 (.out1(out_ui_bit_and_expr_FU_8_0_8_211_i1_fu_forward_kernel_500072_502843),
    .in1(out_reg_40_reg_40),
    .in2(out_const_27));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502847 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i5_fu_forward_kernel_500072_502847),
    .in1(out_reg_41_reg_41),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502850 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i6_fu_forward_kernel_500072_502850),
    .in1(out_ui_lshift_expr_FU_32_0_32_229_i2_fu_forward_kernel_500072_500473),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502852 (.out1(out_ui_plus_expr_FU_32_32_32_250_i6_fu_forward_kernel_500072_502852),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i5_fu_forward_kernel_500072_502847),
    .in2(out_reg_46_reg_46));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502855 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i4_fu_forward_kernel_500072_502855),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i6_fu_forward_kernel_500072_502852),
    .in2(out_const_9));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502858 (.out1(out_ui_bit_and_expr_FU_8_0_8_211_i2_fu_forward_kernel_500072_502858),
    .in1(out_reg_41_reg_41),
    .in2(out_const_27));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_502863 (.out1(out_ui_rshift_expr_FU_32_0_32_257_i0_fu_forward_kernel_500072_502863),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_array_500438_0),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(22)) fu_forward_kernel_500072_502867 (.out1(out_ui_plus_expr_FU_32_0_32_246_i0_fu_forward_kernel_500072_502867),
    .in1(out_ui_rshift_expr_FU_32_0_32_257_i0_fu_forward_kernel_500072_502863),
    .in2(out_const_25));
  ui_lshift_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502870 (.out1(out_ui_lshift_expr_FU_32_0_32_235_i0_fu_forward_kernel_500072_502870),
    .in1(out_ui_plus_expr_FU_32_0_32_246_i0_fu_forward_kernel_500072_502867),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_502874 (.out1(out_ui_bit_and_expr_FU_16_0_16_207_i0_fu_forward_kernel_500072_502874),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_array_500438_0),
    .in2(out_const_28));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502879 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i7_fu_forward_kernel_500072_502879),
    .in1(out_reg_39_reg_39),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502882 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i8_fu_forward_kernel_500072_502882),
    .in1(out_ui_lshift_expr_FU_32_0_32_229_i0_fu_forward_kernel_500072_500258),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502884 (.out1(out_ui_plus_expr_FU_32_32_32_250_i7_fu_forward_kernel_500072_502884),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i7_fu_forward_kernel_500072_502879),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502887 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i5_fu_forward_kernel_500072_502887),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i7_fu_forward_kernel_500072_502884),
    .in2(out_const_9));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502890 (.out1(out_ui_bit_and_expr_FU_8_0_8_211_i3_fu_forward_kernel_500072_502890),
    .in1(out_reg_39_reg_39),
    .in2(out_const_27));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502894 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i9_fu_forward_kernel_500072_502894),
    .in1(out_reg_42_reg_42),
    .in2(out_const_9));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502897 (.out1(out_ui_rshift_expr_FU_32_0_32_256_i10_fu_forward_kernel_500072_502897),
    .in1(out_ui_lshift_expr_FU_32_0_32_229_i3_fu_forward_kernel_500072_500499),
    .in2(out_const_9));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502899 (.out1(out_ui_plus_expr_FU_32_32_32_250_i8_fu_forward_kernel_500072_502899),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i9_fu_forward_kernel_500072_502894),
    .in2(out_reg_48_reg_48));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502902 (.out1(out_ui_lshift_expr_FU_32_0_32_233_i6_fu_forward_kernel_500072_502902),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i8_fu_forward_kernel_500072_502899),
    .in2(out_const_9));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502905 (.out1(out_ui_bit_and_expr_FU_8_0_8_211_i4_fu_forward_kernel_500072_502905),
    .in1(out_reg_42_reg_42),
    .in2(out_const_27));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502910 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i0_fu_forward_kernel_500072_502910),
    .in1(out_reg_61_reg_61),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502914 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i1_fu_forward_kernel_500072_502914),
    .in1(out_ui_lshift_expr_FU_32_0_32_228_i1_fu_forward_kernel_500072_500422),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_502916 (.out1(out_ui_plus_expr_FU_32_32_32_250_i9_fu_forward_kernel_500072_502916),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i0_fu_forward_kernel_500072_502910),
    .in2(out_reg_49_reg_49));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502919 (.out1(out_ui_lshift_expr_FU_32_0_32_236_i0_fu_forward_kernel_500072_502919),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i9_fu_forward_kernel_500072_502916),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502922 (.out1(out_ui_bit_and_expr_FU_1_0_1_209_i0_fu_forward_kernel_500072_502922),
    .in1(out_reg_61_reg_61),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502926 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i2_fu_forward_kernel_500072_502926),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i8_fu_forward_kernel_500072_502608),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502929 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i3_fu_forward_kernel_500072_502929),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i0_fu_forward_kernel_500072_500419),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502931 (.out1(out_ui_plus_expr_FU_32_32_32_250_i10_fu_forward_kernel_500072_502931),
    .in1(out_reg_64_reg_64),
    .in2(out_reg_65_reg_65));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502934 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i10_fu_forward_kernel_500072_502934),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i10_fu_forward_kernel_500072_502931),
    .in2(out_const_24));
  ui_bit_and_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_502937 (.out1(out_ui_bit_and_expr_FU_8_0_8_210_i1_fu_forward_kernel_500072_502937),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i0_fu_forward_kernel_500072_500419),
    .in2(out_const_26));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502941 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i2_fu_forward_kernel_500072_502941),
    .in1(out_reg_62_reg_62),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502944 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i3_fu_forward_kernel_500072_502944),
    .in1(out_ui_lshift_expr_FU_32_0_32_228_i0_fu_forward_kernel_500072_500224),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_502946 (.out1(out_ui_plus_expr_FU_32_32_32_250_i11_fu_forward_kernel_500072_502946),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i2_fu_forward_kernel_500072_502941),
    .in2(out_reg_57_reg_57));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502949 (.out1(out_ui_lshift_expr_FU_32_0_32_236_i1_fu_forward_kernel_500072_502949),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i11_fu_forward_kernel_500072_502946),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502952 (.out1(out_ui_bit_and_expr_FU_1_0_1_209_i1_fu_forward_kernel_500072_502952),
    .in1(out_reg_62_reg_62),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502956 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i0_fu_forward_kernel_500072_502956),
    .in1(out_ASSIGN_UNSIGNED_FU_152_i0_fu_forward_kernel_500072_500415),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502959 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i1_fu_forward_kernel_500072_502959),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i1_fu_forward_kernel_500072_500430),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(28),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_502961 (.out1(out_ui_plus_expr_FU_32_32_32_250_i12_fu_forward_kernel_500072_502961),
    .in1(out_ui_rshift_expr_FU_32_0_32_259_i0_fu_forward_kernel_500072_502956),
    .in2(out_ui_rshift_expr_FU_32_0_32_259_i1_fu_forward_kernel_500072_502959));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502964 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i22_fu_forward_kernel_500072_502964),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i12_fu_forward_kernel_500072_502961),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502967 (.out1(out_ui_bit_and_expr_FU_8_0_8_212_i0_fu_forward_kernel_500072_502967),
    .in1(out_ui_bit_ior_concat_expr_FU_216_i1_fu_forward_kernel_500072_500430),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502971 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i2_fu_forward_kernel_500072_502971),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i14_fu_forward_kernel_500072_502619),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502974 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i3_fu_forward_kernel_500072_502974),
    .in1(out_reg_61_reg_61),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502976 (.out1(out_ui_plus_expr_FU_32_32_32_250_i13_fu_forward_kernel_500072_502976),
    .in1(out_ui_rshift_expr_FU_32_0_32_259_i2_fu_forward_kernel_500072_502971),
    .in2(out_ui_rshift_expr_FU_32_0_32_259_i3_fu_forward_kernel_500072_502974));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502979 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i23_fu_forward_kernel_500072_502979),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i13_fu_forward_kernel_500072_502976),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502982 (.out1(out_ui_bit_and_expr_FU_8_0_8_212_i1_fu_forward_kernel_500072_502982),
    .in1(out_reg_61_reg_61),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502986 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i4_fu_forward_kernel_500072_502986),
    .in1(out_ui_lshift_expr_FU_32_0_32_230_i0_fu_forward_kernel_500072_501684),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502989 (.out1(out_ui_rshift_expr_FU_32_0_32_255_i5_fu_forward_kernel_500072_502989),
    .in1(out_reg_85_reg_85),
    .in2(out_const_24));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502991 (.out1(out_ui_plus_expr_FU_32_32_32_250_i14_fu_forward_kernel_500072_502991),
    .in1(out_ui_rshift_expr_FU_32_0_32_255_i4_fu_forward_kernel_500072_502986),
    .in2(out_reg_100_reg_100));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502994 (.out1(out_ui_lshift_expr_FU_32_0_32_232_i11_fu_forward_kernel_500072_502994),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i14_fu_forward_kernel_500072_502991),
    .in2(out_const_24));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_502997 (.out1(out_ui_bit_and_expr_FU_8_0_8_210_i2_fu_forward_kernel_500072_502997),
    .in1(out_reg_85_reg_85),
    .in2(out_const_26));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503001 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i4_fu_forward_kernel_500072_503001),
    .in1(out_ui_lshift_expr_FU_32_0_32_231_i0_fu_forward_kernel_500072_501948),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503004 (.out1(out_ui_rshift_expr_FU_32_0_32_259_i5_fu_forward_kernel_500072_503004),
    .in1(out_reg_111_reg_111),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(28),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503006 (.out1(out_ui_plus_expr_FU_32_32_32_250_i15_fu_forward_kernel_500072_503006),
    .in1(out_ui_rshift_expr_FU_32_0_32_259_i4_fu_forward_kernel_500072_503001),
    .in2(out_reg_126_reg_126));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_503009 (.out1(out_ui_lshift_expr_FU_32_0_32_234_i24_fu_forward_kernel_500072_503009),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i15_fu_forward_kernel_500072_503006),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503012 (.out1(out_ui_bit_and_expr_FU_8_0_8_212_i2_fu_forward_kernel_500072_503012),
    .in1(out_reg_111_reg_111),
    .in2(out_const_24));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_503016 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i4_fu_forward_kernel_500072_503016),
    .in1(out_ui_lshift_expr_FU_32_0_32_228_i2_fu_forward_kernel_500072_502145),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_503019 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i5_fu_forward_kernel_500072_503019),
    .in1(out_reg_138_reg_138),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_503021 (.out1(out_ui_plus_expr_FU_32_32_32_250_i16_fu_forward_kernel_500072_503021),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i4_fu_forward_kernel_500072_503016),
    .in2(out_reg_141_reg_141));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_503024 (.out1(out_ui_lshift_expr_FU_32_0_32_236_i2_fu_forward_kernel_500072_503024),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i16_fu_forward_kernel_500072_503021),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503027 (.out1(out_ui_bit_and_expr_FU_1_0_1_209_i2_fu_forward_kernel_500072_503027),
    .in1(out_reg_138_reg_138),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_503031 (.out1(out_ui_rshift_expr_FU_32_0_32_257_i1_fu_forward_kernel_500072_503031),
    .in1(out_UUdata_converter_FU_195_i0_fu_forward_kernel_500072_502194),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(22)) fu_forward_kernel_500072_503034 (.out1(out_ui_plus_expr_FU_32_0_32_247_i0_fu_forward_kernel_500072_503034),
    .in1(out_ui_rshift_expr_FU_32_0_32_257_i1_fu_forward_kernel_500072_503031),
    .in2(out_const_22));
  ui_lshift_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503037 (.out1(out_ui_lshift_expr_FU_32_0_32_235_i1_fu_forward_kernel_500072_503037),
    .in1(out_ui_plus_expr_FU_32_0_32_247_i0_fu_forward_kernel_500072_503034),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_503040 (.out1(out_ui_bit_and_expr_FU_16_0_16_207_i1_fu_forward_kernel_500072_503040),
    .in1(out_UUdata_converter_FU_195_i0_fu_forward_kernel_500072_502194),
    .in2(out_const_28));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(21),
    .PRECISION(32)) fu_forward_kernel_500072_503045 (.out1(out_ui_rshift_expr_FU_32_0_32_260_i0_fu_forward_kernel_500072_503045),
    .in1(out_UUdata_converter_FU_196_i0_fu_forward_kernel_500072_502197),
    .in2(out_const_21));
  ui_plus_expr_FU #(.BITSIZE_in1(21),
    .BITSIZE_in2(8),
    .BITSIZE_out1(21)) fu_forward_kernel_500072_503049 (.out1(out_ui_plus_expr_FU_32_0_32_248_i0_fu_forward_kernel_500072_503049),
    .in1(out_ui_rshift_expr_FU_32_0_32_260_i0_fu_forward_kernel_500072_503045),
    .in2(out_const_23));
  ui_lshift_expr_FU #(.BITSIZE_in1(21),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503052 (.out1(out_ui_lshift_expr_FU_32_0_32_237_i0_fu_forward_kernel_500072_503052),
    .in1(out_ui_plus_expr_FU_32_0_32_248_i0_fu_forward_kernel_500072_503049),
    .in2(out_const_21));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) fu_forward_kernel_500072_503055 (.out1(out_ui_bit_and_expr_FU_16_0_16_208_i0_fu_forward_kernel_500072_503055),
    .in1(out_UUdata_converter_FU_196_i0_fu_forward_kernel_500072_502197),
    .in2(out_const_29));
  ui_rshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(1),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_503060 (.out1(out_ui_rshift_expr_FU_32_0_32_258_i6_fu_forward_kernel_500072_503060),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i0_fu_forward_kernel_500072_502803),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(4),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_503063 (.out1(out_ui_plus_expr_FU_32_0_32_249_i0_fu_forward_kernel_500072_503063),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i6_fu_forward_kernel_500072_503060),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(1),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503066 (.out1(out_ui_lshift_expr_FU_32_0_32_236_i3_fu_forward_kernel_500072_503066),
    .in1(out_ui_plus_expr_FU_32_0_32_249_i0_fu_forward_kernel_500072_503063),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503069 (.out1(out_ui_bit_and_expr_FU_1_0_1_209_i3_fu_forward_kernel_500072_503069),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i0_fu_forward_kernel_500072_502803),
    .in2(out_const_7));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503073 (.out1(out_ui_ne_expr_FU_1_0_1_238_i0_fu_forward_kernel_500072_503073),
    .in1(out_UUdata_converter_FU_51_i0_fu_forward_kernel_500072_500136),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503076 (.out1(out_ui_ne_expr_FU_1_0_1_238_i1_fu_forward_kernel_500072_503076),
    .in1(out_UUdata_converter_FU_54_i0_fu_forward_kernel_500072_500185),
    .in2(out_const_0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503077 (.out1(out_multi_read_cond_FU_52_i0_fu_forward_kernel_500072_503077),
    .in1({out_reg_30_reg_30,
      out_reg_29_reg_29}));
  truth_not_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503080 (.out1(out_truth_not_expr_FU_1_1_206_i0_fu_forward_kernel_500072_503080),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i0_fu_forward_kernel_500072_503073));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503083 (.out1(out_truth_and_expr_FU_1_1_1_205_i0_fu_forward_kernel_500072_503083),
    .in1(out_reg_27_reg_27),
    .in2(out_truth_not_expr_FU_1_1_206_i0_fu_forward_kernel_500072_503080));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503086 (.out1(out_ui_ne_expr_FU_1_0_1_238_i2_fu_forward_kernel_500072_503086),
    .in1(out_UUdata_converter_FU_158_i0_fu_forward_kernel_500072_502176),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503089 (.out1(out_ui_ne_expr_FU_1_0_1_238_i3_fu_forward_kernel_500072_503089),
    .in1(out_UUdata_converter_FU_144_i0_fu_forward_kernel_500072_502172),
    .in2(out_const_0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503090 (.out1(out_multi_read_cond_FU_159_i0_fu_forward_kernel_500072_503090),
    .in1({out_reg_71_reg_71,
      out_reg_70_reg_70}));
  truth_not_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503093 (.out1(out_truth_not_expr_FU_1_1_206_i1_fu_forward_kernel_500072_503093),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i2_fu_forward_kernel_500072_503086));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503096 (.out1(out_truth_and_expr_FU_1_1_1_205_i1_fu_forward_kernel_500072_503096),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i2_fu_forward_kernel_500072_503086),
    .in2(out_reg_67_reg_67));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503099 (.out1(out_ui_ne_expr_FU_1_0_1_238_i4_fu_forward_kernel_500072_503099),
    .in1(out_UUdata_converter_FU_70_i0_fu_forward_kernel_500072_500566),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503102 (.out1(out_ui_ne_expr_FU_1_0_1_238_i5_fu_forward_kernel_500072_503102),
    .in1(out_UUdata_converter_FU_77_i0_fu_forward_kernel_500072_500549),
    .in2(out_const_0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503103 (.out1(out_multi_read_cond_FU_83_i0_fu_forward_kernel_500072_503103),
    .in1({out_reg_59_reg_59,
      out_reg_58_reg_58}));
  truth_not_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503106 (.out1(out_truth_not_expr_FU_1_1_206_i2_fu_forward_kernel_500072_503106),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i4_fu_forward_kernel_500072_503099));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503109 (.out1(out_truth_and_expr_FU_1_1_1_205_i2_fu_forward_kernel_500072_503109),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i4_fu_forward_kernel_500072_503099),
    .in2(out_reg_50_reg_50));
  mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(64),
    .PIPE_PARAMETER(0)) mult_expr_FU_32_32_32_0_202_i0 (.out1(out_mult_expr_FU_32_32_32_0_202_i0_mult_expr_FU_32_32_32_0_202_i0),
    .clock(clock),
    .in1(out_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0),
    .in2(out_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_253_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_253_i0_fu_forward_kernel_500072_502201),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_37_i0_fu_forward_kernel_500072_502421),
    .wenable(wrenable_reg_10));
  register_SE #(.BITSIZE_in1(27),
    .BITSIZE_out1(27)) reg_100 (.out1(out_reg_100_reg_100),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_255_i5_fu_forward_kernel_500072_502989),
    .wenable(wrenable_reg_100));
  register_SE #(.BITSIZE_in1(3),
    .BITSIZE_out1(3)) reg_101 (.out1(out_reg_101_reg_101),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_210_i2_fu_forward_kernel_500072_502997),
    .wenable(wrenable_reg_101));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_102 (.out1(out_reg_102_reg_102),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_258_reg_102_0_0_0),
    .wenable(wrenable_reg_102));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_103 (.out1(out_reg_103_reg_103),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_259_reg_103_0_0_0),
    .wenable(wrenable_reg_103));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_104 (.out1(out_reg_104_reg_104),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_171_i0_fu_forward_kernel_500072_502180),
    .wenable(wrenable_reg_104));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_105 (.out1(out_reg_105_reg_105),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_170_i0_fu_forward_kernel_500072_502662),
    .wenable(wrenable_reg_105));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_106 (.out1(out_reg_106_reg_106),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_array_501736_0),
    .wenable(wrenable_reg_106));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_107 (.out1(out_reg_107_reg_107),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i1_fu_forward_kernel_500072_501725),
    .wenable(wrenable_reg_107));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_108 (.out1(out_reg_108_reg_108),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502475),
    .wenable(wrenable_reg_108));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_109 (.out1(out_reg_109_reg_109),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_265_reg_109_0_0_0),
    .wenable(wrenable_reg_109));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_39_i0_fu_forward_kernel_500072_502484),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_110 (.out1(out_reg_110_reg_110),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_267_reg_110_0_0_0),
    .wenable(wrenable_reg_110));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_111 (.out1(out_reg_111_reg_111),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_268_reg_111_0_0_0),
    .wenable(wrenable_reg_111));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_112 (.out1(out_reg_112_reg_112),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_269_reg_112_0_0_0),
    .wenable(wrenable_reg_112));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_113 (.out1(out_reg_113_reg_113),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_270_reg_113_0_0_0),
    .wenable(wrenable_reg_113));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_114 (.out1(out_reg_114_reg_114),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_271_reg_114_0_0_0),
    .wenable(wrenable_reg_114));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_115 (.out1(out_reg_115_reg_115),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i32_fu_forward_kernel_500072_501847),
    .wenable(wrenable_reg_115));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_116 (.out1(out_reg_116_reg_116),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i33_fu_forward_kernel_500072_501866),
    .wenable(wrenable_reg_116));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_117 (.out1(out_reg_117_reg_117),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i31_fu_forward_kernel_500072_501834),
    .wenable(wrenable_reg_117));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_118 (.out1(out_reg_118_reg_118),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i36_fu_forward_kernel_500072_501966),
    .wenable(wrenable_reg_118));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_119 (.out1(out_reg_119_reg_119),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i37_fu_forward_kernel_500072_501981),
    .wenable(wrenable_reg_119));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_40_i0_fu_forward_kernel_500072_502500),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_120 (.out1(out_reg_120_reg_120),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i38_fu_forward_kernel_500072_501985),
    .wenable(wrenable_reg_120));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_121 (.out1(out_reg_121_reg_121),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i39_fu_forward_kernel_500072_501996),
    .wenable(wrenable_reg_121));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_122 (.out1(out_reg_122_reg_122),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i40_fu_forward_kernel_500072_502011),
    .wenable(wrenable_reg_122));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_123 (.out1(out_reg_123_reg_123),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i41_fu_forward_kernel_500072_502015),
    .wenable(wrenable_reg_123));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_124 (.out1(out_reg_124_reg_124),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i42_fu_forward_kernel_500072_502027),
    .wenable(wrenable_reg_124));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_125 (.out1(out_reg_125_reg_125),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_120_i0_fu_forward_kernel_500072_502052),
    .wenable(wrenable_reg_125));
  register_SE #(.BITSIZE_in1(28),
    .BITSIZE_out1(28)) reg_126 (.out1(out_reg_126_reg_126),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_259_i5_fu_forward_kernel_500072_503004),
    .wenable(wrenable_reg_126));
  register_SE #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_127 (.out1(out_reg_127_reg_127),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_212_i2_fu_forward_kernel_500072_503012),
    .wenable(wrenable_reg_127));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_128 (.out1(out_reg_128_reg_128),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_286_reg_128_0_0_0),
    .wenable(wrenable_reg_128));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_129 (.out1(out_reg_129_reg_129),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_287_reg_129_0_0_0),
    .wenable(wrenable_reg_129));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_41_i0_fu_forward_kernel_500072_502508),
    .wenable(wrenable_reg_13));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_130 (.out1(out_reg_130_reg_130),
    .clock(clock),
    .reset(reset),
    .in1(out_IIdata_converter_FU_182_i0_fu_forward_kernel_500072_501899),
    .wenable(wrenable_reg_130));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_131 (.out1(out_reg_131_reg_131),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i35_fu_forward_kernel_500072_501962),
    .wenable(wrenable_reg_131));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_132 (.out1(out_reg_132_reg_132),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_184_i0_fu_forward_kernel_500072_502184),
    .wenable(wrenable_reg_132));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_133 (.out1(out_reg_133_reg_133),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_183_i0_fu_forward_kernel_500072_502687),
    .wenable(wrenable_reg_133));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_134 (.out1(out_reg_134_reg_134),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_array_502000_0),
    .wenable(wrenable_reg_134));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_135 (.out1(out_reg_135_reg_135),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_250_i2_fu_forward_kernel_500072_501989),
    .wenable(wrenable_reg_135));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_136 (.out1(out_reg_136_reg_136),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_126_i0_fu_forward_kernel_500072_502570),
    .wenable(wrenable_reg_136));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_137 (.out1(out_reg_137_reg_137),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_296_reg_137_0_0_0),
    .wenable(wrenable_reg_137));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_138 (.out1(out_reg_138_reg_138),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_297_reg_138_0_0_0),
    .wenable(wrenable_reg_138));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_139 (.out1(out_reg_139_reg_139),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i44_fu_forward_kernel_500072_502091),
    .wenable(wrenable_reg_139));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_42_i0_fu_forward_kernel_500072_502512),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_140 (.out1(out_reg_140_reg_140),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_134_i0_fu_forward_kernel_500072_502168),
    .wenable(wrenable_reg_140));
  register_SE #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_141 (.out1(out_reg_141_reg_141),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i5_fu_forward_kernel_500072_503019),
    .wenable(wrenable_reg_141));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_142 (.out1(out_reg_142_reg_142),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_209_i2_fu_forward_kernel_500072_503027),
    .wenable(wrenable_reg_142));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_143 (.out1(out_reg_143_reg_143),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_303_reg_143_0_0_0),
    .wenable(wrenable_reg_143));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_144 (.out1(out_reg_144_reg_144),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_304_reg_144_0_0_0),
    .wenable(wrenable_reg_144));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_145 (.out1(out_reg_145_reg_145),
    .clock(clock),
    .reset(reset),
    .in1(out_IIdata_converter_FU_191_i0_fu_forward_kernel_500072_502112),
    .wenable(wrenable_reg_145));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_146 (.out1(out_reg_146_reg_146),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i46_fu_forward_kernel_500072_502159),
    .wenable(wrenable_reg_146));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_147 (.out1(out_reg_147_reg_147),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_193_i0_fu_forward_kernel_500072_502188),
    .wenable(wrenable_reg_147));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_148 (.out1(out_reg_148_reg_148),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_192_i0_fu_forward_kernel_500072_502712),
    .wenable(wrenable_reg_148));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_149 (.out1(out_reg_149_reg_149),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_20_i0_array_502208_0),
    .wenable(wrenable_reg_149));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_43_i0_fu_forward_kernel_500072_502516),
    .wenable(wrenable_reg_15));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_45_i0_fu_forward_kernel_500072_502579),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_46_i0_fu_forward_kernel_500072_502595),
    .wenable(wrenable_reg_17));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_33_i0_fu_forward_kernel_500072_502645),
    .wenable(wrenable_reg_18));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_38_i0_fu_forward_kernel_500072_502670),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_23_i0_fu_forward_kernel_500072_502263),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_44_i0_fu_forward_kernel_500072_502695),
    .wenable(wrenable_reg_20));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_47_i0_fu_forward_kernel_500072_502720),
    .wenable(wrenable_reg_21));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_48_i0_fu_forward_kernel_500072_502726),
    .wenable(wrenable_reg_22));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_319_reg_23_0_0_0),
    .wenable(wrenable_reg_23));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_320_reg_24_0_0_0),
    .wenable(wrenable_reg_24));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i3_fu_forward_kernel_500072_500148),
    .wenable(wrenable_reg_25));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i4_fu_forward_kernel_500072_500169),
    .wenable(wrenable_reg_26));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i1_fu_forward_kernel_500072_503076),
    .wenable(wrenable_reg_27));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i2_fu_forward_kernel_500072_500133),
    .wenable(wrenable_reg_28));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i0_fu_forward_kernel_500072_503073),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_29_i0_fu_forward_kernel_500072_502299),
    .wenable(wrenable_reg_3));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_1_1_205_i0_fu_forward_kernel_500072_503083),
    .wenable(wrenable_reg_30));
  register_STD #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) reg_31 (.out1(out_reg_31_reg_31),
    .clock(clock),
    .reset(reset),
    .in1(out_BMEMORY_CTRLN_198_i0_BMEMORY_CTRLN_198_i0),
    .wenable(wrenable_reg_31));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_32 (.out1(out_reg_32_reg_32),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_329_reg_32_0_0_0),
    .wenable(wrenable_reg_32));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_33 (.out1(out_reg_33_reg_33),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_252_i0_fu_forward_kernel_500072_502195),
    .wenable(wrenable_reg_33));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_34 (.out1(out_reg_34_reg_34),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_331_reg_34_0_0_0),
    .wenable(wrenable_reg_34));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_35 (.out1(out_reg_35_reg_35),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_332_reg_35_0_0_0),
    .wenable(wrenable_reg_35));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_36 (.out1(out_reg_36_reg_36),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_333_reg_36_0_0_0),
    .wenable(wrenable_reg_36));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_37 (.out1(out_reg_37_reg_37),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_334_reg_37_0_0_0),
    .wenable(wrenable_reg_37));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_38 (.out1(out_reg_38_reg_38),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_335_reg_38_0_0_0),
    .wenable(wrenable_reg_38));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_39 (.out1(out_reg_39_reg_39),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_336_reg_39_0_0_0),
    .wenable(wrenable_reg_39));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_30_i0_fu_forward_kernel_500072_502307),
    .wenable(wrenable_reg_4));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_40 (.out1(out_reg_40_reg_40),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_338_reg_40_0_0_0),
    .wenable(wrenable_reg_40));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_41 (.out1(out_reg_41_reg_41),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_339_reg_41_0_0_0),
    .wenable(wrenable_reg_41));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_42 (.out1(out_reg_42_reg_42),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_340_reg_42_0_0_0),
    .wenable(wrenable_reg_42));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_43 (.out1(out_reg_43_reg_43),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_341_reg_43_0_0_0),
    .wenable(wrenable_reg_43));
  register_SE #(.BITSIZE_in1(25),
    .BITSIZE_out1(25)) reg_44 (.out1(out_reg_44_reg_44),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i1_fu_forward_kernel_500072_502814),
    .wenable(wrenable_reg_44));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_45 (.out1(out_reg_45_reg_45),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i4_fu_forward_kernel_500072_502833),
    .wenable(wrenable_reg_45));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_46 (.out1(out_reg_46_reg_46),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i6_fu_forward_kernel_500072_502850),
    .wenable(wrenable_reg_46));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_47 (.out1(out_reg_47_reg_47),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i8_fu_forward_kernel_500072_502882),
    .wenable(wrenable_reg_47));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_48 (.out1(out_reg_48_reg_48),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_256_i10_fu_forward_kernel_500072_502897),
    .wenable(wrenable_reg_48));
  register_SE #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_49 (.out1(out_reg_49_reg_49),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i1_fu_forward_kernel_500072_502914),
    .wenable(wrenable_reg_49));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_31_i0_fu_forward_kernel_500072_502311),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_50 (.out1(out_reg_50_reg_50),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i5_fu_forward_kernel_500072_503102),
    .wenable(wrenable_reg_50));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_51 (.out1(out_reg_51_reg_51),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i6_fu_forward_kernel_500072_500226),
    .wenable(wrenable_reg_51));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_52 (.out1(out_reg_52_reg_52),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_232_i2_fu_forward_kernel_500072_502336),
    .wenable(wrenable_reg_52));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_53 (.out1(out_reg_53_reg_53),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i0_fu_forward_kernel_500072_502338),
    .wenable(wrenable_reg_53));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_54 (.out1(out_reg_54_reg_54),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i1_fu_forward_kernel_500072_502343),
    .wenable(wrenable_reg_54));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_55 (.out1(out_reg_55_reg_55),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i2_fu_forward_kernel_500072_502350),
    .wenable(wrenable_reg_55));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_56 (.out1(out_reg_56_reg_56),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_234_i3_fu_forward_kernel_500072_502362),
    .wenable(wrenable_reg_56));
  register_SE #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_57 (.out1(out_reg_57_reg_57),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_258_i3_fu_forward_kernel_500072_502944),
    .wenable(wrenable_reg_57));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_58 (.out1(out_reg_58_reg_58),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_not_expr_FU_1_1_206_i2_fu_forward_kernel_500072_503106),
    .wenable(wrenable_reg_58));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_59 (.out1(out_reg_59_reg_59),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_1_1_205_i2_fu_forward_kernel_500072_503109),
    .wenable(wrenable_reg_59));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_32_i0_fu_forward_kernel_500072_502315),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_60 (.out1(out_reg_60_reg_60),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_360_reg_60_0_0_0),
    .wenable(wrenable_reg_60));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_61 (.out1(out_reg_61_reg_61),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_361_reg_61_0_0_0),
    .wenable(wrenable_reg_61));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_62 (.out1(out_reg_62_reg_62),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_362_reg_62_0_0_0),
    .wenable(wrenable_reg_62));
  register_SE #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_63 (.out1(out_reg_63_reg_63),
    .clock(clock),
    .reset(reset),
    .in1(out_ASSIGN_UNSIGNED_FU_143_i0_fu_forward_kernel_500072_500392),
    .wenable(wrenable_reg_63));
  register_SE #(.BITSIZE_in1(27),
    .BITSIZE_out1(27)) reg_64 (.out1(out_reg_64_reg_64),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_255_i2_fu_forward_kernel_500072_502926),
    .wenable(wrenable_reg_64));
  register_SE #(.BITSIZE_in1(27),
    .BITSIZE_out1(27)) reg_65 (.out1(out_reg_65_reg_65),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_255_i3_fu_forward_kernel_500072_502929),
    .wenable(wrenable_reg_65));
  register_SE #(.BITSIZE_in1(3),
    .BITSIZE_out1(3)) reg_66 (.out1(out_reg_66_reg_66),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_210_i1_fu_forward_kernel_500072_502937),
    .wenable(wrenable_reg_66));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_67 (.out1(out_reg_67_reg_67),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ne_expr_FU_1_0_1_238_i3_fu_forward_kernel_500072_503089),
    .wenable(wrenable_reg_67));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_68 (.out1(out_reg_68_reg_68),
    .clock(clock),
    .reset(reset),
    .in1(out_IIdata_converter_FU_156_i0_fu_forward_kernel_500072_500320),
    .wenable(wrenable_reg_68));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_69 (.out1(out_reg_69_reg_69),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i10_fu_forward_kernel_500072_500407),
    .wenable(wrenable_reg_69));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_34_i0_fu_forward_kernel_500072_502405),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_70 (.out1(out_reg_70_reg_70),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_not_expr_FU_1_1_206_i1_fu_forward_kernel_500072_503093),
    .wenable(wrenable_reg_70));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_71 (.out1(out_reg_71_reg_71),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_1_1_205_i1_fu_forward_kernel_500072_503096),
    .wenable(wrenable_reg_71));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_72 (.out1(out_reg_72_reg_72),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_157_i0_fu_forward_kernel_500072_502637),
    .wenable(wrenable_reg_72));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_73 (.out1(out_reg_73_reg_73),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i7_fu_forward_kernel_500072_500241),
    .wenable(wrenable_reg_73));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_74 (.out1(out_reg_74_reg_74),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i8_fu_forward_kernel_500072_500278),
    .wenable(wrenable_reg_74));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_75 (.out1(out_reg_75_reg_75),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i11_fu_forward_kernel_500072_500434),
    .wenable(wrenable_reg_75));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_76 (.out1(out_reg_76_reg_76),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i12_fu_forward_kernel_500072_500460),
    .wenable(wrenable_reg_76));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_77 (.out1(out_reg_77_reg_77),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i13_fu_forward_kernel_500072_500465),
    .wenable(wrenable_reg_77));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_78 (.out1(out_reg_78_reg_78),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i14_fu_forward_kernel_500072_500487),
    .wenable(wrenable_reg_78));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_79 (.out1(out_reg_79_reg_79),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i15_fu_forward_kernel_500072_500491),
    .wenable(wrenable_reg_79));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_35_i0_fu_forward_kernel_500072_502413),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_80 (.out1(out_reg_80_reg_80),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i16_fu_forward_kernel_500072_500517),
    .wenable(wrenable_reg_80));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_81 (.out1(out_reg_81_reg_81),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_217_i0_fu_forward_kernel_500072_500480),
    .wenable(wrenable_reg_81));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_82 (.out1(out_reg_82_reg_82),
    .clock(clock),
    .reset(reset),
    .in1(out_IUdata_converter_FU_82_i0_fu_forward_kernel_500072_502384),
    .wenable(wrenable_reg_82));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_83 (.out1(out_reg_83_reg_83),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_385_reg_83_0_0_0),
    .wenable(wrenable_reg_83));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_84 (.out1(out_reg_84_reg_84),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_386_reg_84_0_0_0),
    .wenable(wrenable_reg_84));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_85 (.out1(out_reg_85_reg_85),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_387_reg_85_0_0_0),
    .wenable(wrenable_reg_85));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_86 (.out1(out_reg_86_reg_86),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_388_reg_86_0_0_0),
    .wenable(wrenable_reg_86));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_87 (.out1(out_reg_87_reg_87),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_389_reg_87_0_0_0),
    .wenable(wrenable_reg_87));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_88 (.out1(out_reg_88_reg_88),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_390_reg_88_0_0_0),
    .wenable(wrenable_reg_88));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_89 (.out1(out_reg_89_reg_89),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i19_fu_forward_kernel_500072_500625),
    .wenable(wrenable_reg_89));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_36_i0_fu_forward_kernel_500072_502417),
    .wenable(wrenable_reg_9));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_90 (.out1(out_reg_90_reg_90),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i20_fu_forward_kernel_500072_500645),
    .wenable(wrenable_reg_90));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_91 (.out1(out_reg_91_reg_91),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i18_fu_forward_kernel_500072_500612),
    .wenable(wrenable_reg_91));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_92 (.out1(out_reg_92_reg_92),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i23_fu_forward_kernel_500072_501702),
    .wenable(wrenable_reg_92));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_93 (.out1(out_reg_93_reg_93),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i24_fu_forward_kernel_500072_501717),
    .wenable(wrenable_reg_93));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_94 (.out1(out_reg_94_reg_94),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i25_fu_forward_kernel_500072_501721),
    .wenable(wrenable_reg_94));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_95 (.out1(out_reg_95_reg_95),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i26_fu_forward_kernel_500072_501732),
    .wenable(wrenable_reg_95));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_96 (.out1(out_reg_96_reg_96),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i27_fu_forward_kernel_500072_501750),
    .wenable(wrenable_reg_96));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_97 (.out1(out_reg_97_reg_97),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i28_fu_forward_kernel_500072_501754),
    .wenable(wrenable_reg_97));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_98 (.out1(out_reg_98_reg_98),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_254_i29_fu_forward_kernel_500072_501766),
    .wenable(wrenable_reg_98));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_99 (.out1(out_reg_99_reg_99),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_98_i0_fu_forward_kernel_500072_501791),
    .wenable(wrenable_reg_99));
  // io-signal post fix
  assign OUT_CONDITION_forward_kernel_500072_500095 = out_read_cond_FU_27_i0_fu_forward_kernel_500072_500095;
  assign OUT_CONDITION_forward_kernel_500072_500196 = out_read_cond_FU_58_i0_fu_forward_kernel_500072_500196;
  assign OUT_CONDITION_forward_kernel_500072_500584 = out_read_cond_FU_87_i0_fu_forward_kernel_500072_500584;
  assign OUT_CONDITION_forward_kernel_500072_501792 = out_read_cond_FU_105_i0_fu_forward_kernel_500072_501792;
  assign OUT_CONDITION_forward_kernel_500072_501809 = out_read_cond_FU_109_i0_fu_forward_kernel_500072_501809;
  assign OUT_CONDITION_forward_kernel_500072_502053 = out_read_cond_FU_127_i0_fu_forward_kernel_500072_502053;
  assign OUT_CONDITION_forward_kernel_500072_502070 = out_read_cond_FU_131_i0_fu_forward_kernel_500072_502070;
  assign OUT_CONDITION_forward_kernel_500072_502169 = out_read_cond_FU_136_i0_fu_forward_kernel_500072_502169;
  assign OUT_CONDITION_forward_kernel_500072_502181 = out_read_cond_FU_172_i0_fu_forward_kernel_500072_502181;
  assign OUT_CONDITION_forward_kernel_500072_502185 = out_read_cond_FU_185_i0_fu_forward_kernel_500072_502185;
  assign OUT_CONDITION_forward_kernel_500072_502189 = out_read_cond_FU_194_i0_fu_forward_kernel_500072_502189;
  assign OUT_MULTIIF_forward_kernel_500072_503077 = out_multi_read_cond_FU_52_i0_fu_forward_kernel_500072_503077;
  assign OUT_MULTIIF_forward_kernel_500072_503090 = out_multi_read_cond_FU_159_i0_fu_forward_kernel_500072_503090;
  assign OUT_MULTIIF_forward_kernel_500072_503103 = out_multi_read_cond_FU_83_i0_fu_forward_kernel_500072_503103;

endmodule

// FSM based controller description for forward_kernel
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_forward_kernel(done_port,
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE,
  fuselector_BMEMORY_CTRLN_198_i0_LOAD,
  fuselector_BMEMORY_CTRLN_198_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0,
  selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0,
  selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0,
  selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0,
  selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0,
  selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0,
  selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0,
  selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0,
  selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0,
  selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1,
  selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1,
  selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1,
  selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1,
  selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0,
  selector_MUX_253_reg_0_0_0_0,
  selector_MUX_258_reg_102_0_0_0,
  selector_MUX_259_reg_103_0_0_0,
  selector_MUX_265_reg_109_0_0_0,
  selector_MUX_267_reg_110_0_0_0,
  selector_MUX_268_reg_111_0_0_0,
  selector_MUX_269_reg_112_0_0_0,
  selector_MUX_270_reg_113_0_0_0,
  selector_MUX_271_reg_114_0_0_0,
  selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0,
  selector_MUX_286_reg_128_0_0_0,
  selector_MUX_287_reg_129_0_0_0,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1,
  selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0,
  selector_MUX_296_reg_137_0_0_0,
  selector_MUX_297_reg_138_0_0_0,
  selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0,
  selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0,
  selector_MUX_303_reg_143_0_0_0,
  selector_MUX_304_reg_144_0_0_0,
  selector_MUX_319_reg_23_0_0_0,
  selector_MUX_320_reg_24_0_0_0,
  selector_MUX_329_reg_32_0_0_0,
  selector_MUX_331_reg_34_0_0_0,
  selector_MUX_332_reg_35_0_0_0,
  selector_MUX_333_reg_36_0_0_0,
  selector_MUX_334_reg_37_0_0_0,
  selector_MUX_335_reg_38_0_0_0,
  selector_MUX_336_reg_39_0_0_0,
  selector_MUX_338_reg_40_0_0_0,
  selector_MUX_339_reg_41_0_0_0,
  selector_MUX_340_reg_42_0_0_0,
  selector_MUX_341_reg_43_0_0_0,
  selector_MUX_360_reg_60_0_0_0,
  selector_MUX_361_reg_61_0_0_0,
  selector_MUX_362_reg_62_0_0_0,
  selector_MUX_385_reg_83_0_0_0,
  selector_MUX_386_reg_84_0_0_0,
  selector_MUX_387_reg_85_0_0_0,
  selector_MUX_388_reg_86_0_0_0,
  selector_MUX_389_reg_87_0_0_0,
  selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0,
  selector_MUX_390_reg_88_0_0_0,
  selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0,
  selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0,
  selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0,
  selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0,
  selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0,
  selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0,
  selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0,
  selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0,
  selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0,
  selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_100,
  wrenable_reg_101,
  wrenable_reg_102,
  wrenable_reg_103,
  wrenable_reg_104,
  wrenable_reg_105,
  wrenable_reg_106,
  wrenable_reg_107,
  wrenable_reg_108,
  wrenable_reg_109,
  wrenable_reg_11,
  wrenable_reg_110,
  wrenable_reg_111,
  wrenable_reg_112,
  wrenable_reg_113,
  wrenable_reg_114,
  wrenable_reg_115,
  wrenable_reg_116,
  wrenable_reg_117,
  wrenable_reg_118,
  wrenable_reg_119,
  wrenable_reg_12,
  wrenable_reg_120,
  wrenable_reg_121,
  wrenable_reg_122,
  wrenable_reg_123,
  wrenable_reg_124,
  wrenable_reg_125,
  wrenable_reg_126,
  wrenable_reg_127,
  wrenable_reg_128,
  wrenable_reg_129,
  wrenable_reg_13,
  wrenable_reg_130,
  wrenable_reg_131,
  wrenable_reg_132,
  wrenable_reg_133,
  wrenable_reg_134,
  wrenable_reg_135,
  wrenable_reg_136,
  wrenable_reg_137,
  wrenable_reg_138,
  wrenable_reg_139,
  wrenable_reg_14,
  wrenable_reg_140,
  wrenable_reg_141,
  wrenable_reg_142,
  wrenable_reg_143,
  wrenable_reg_144,
  wrenable_reg_145,
  wrenable_reg_146,
  wrenable_reg_147,
  wrenable_reg_148,
  wrenable_reg_149,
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
  wrenable_reg_92,
  wrenable_reg_93,
  wrenable_reg_94,
  wrenable_reg_95,
  wrenable_reg_96,
  wrenable_reg_97,
  wrenable_reg_98,
  wrenable_reg_99,
  OUT_CONDITION_forward_kernel_500072_500095,
  OUT_CONDITION_forward_kernel_500072_500196,
  OUT_CONDITION_forward_kernel_500072_500584,
  OUT_CONDITION_forward_kernel_500072_501792,
  OUT_CONDITION_forward_kernel_500072_501809,
  OUT_CONDITION_forward_kernel_500072_502053,
  OUT_CONDITION_forward_kernel_500072_502070,
  OUT_CONDITION_forward_kernel_500072_502169,
  OUT_CONDITION_forward_kernel_500072_502181,
  OUT_CONDITION_forward_kernel_500072_502185,
  OUT_CONDITION_forward_kernel_500072_502189,
  OUT_MULTIIF_forward_kernel_500072_503077,
  OUT_MULTIIF_forward_kernel_500072_503090,
  OUT_MULTIIF_forward_kernel_500072_503103,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_forward_kernel_500072_500095;
  input OUT_CONDITION_forward_kernel_500072_500196;
  input OUT_CONDITION_forward_kernel_500072_500584;
  input OUT_CONDITION_forward_kernel_500072_501792;
  input OUT_CONDITION_forward_kernel_500072_501809;
  input OUT_CONDITION_forward_kernel_500072_502053;
  input OUT_CONDITION_forward_kernel_500072_502070;
  input OUT_CONDITION_forward_kernel_500072_502169;
  input OUT_CONDITION_forward_kernel_500072_502181;
  input OUT_CONDITION_forward_kernel_500072_502185;
  input OUT_CONDITION_forward_kernel_500072_502189;
  input [1:0] OUT_MULTIIF_forward_kernel_500072_503077;
  input [1:0] OUT_MULTIIF_forward_kernel_500072_503090;
  input [1:0] OUT_MULTIIF_forward_kernel_500072_503103;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE;
  output fuselector_BMEMORY_CTRLN_198_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_198_i0_STORE;
  output selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  output selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0;
  output selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0;
  output selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0;
  output selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0;
  output selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0;
  output selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0;
  output selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0;
  output selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0;
  output selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0;
  output selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1;
  output selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0;
  output selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  output selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  output selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0;
  output selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0;
  output selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1;
  output selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0;
  output selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0;
  output selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1;
  output selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0;
  output selector_MUX_253_reg_0_0_0_0;
  output selector_MUX_258_reg_102_0_0_0;
  output selector_MUX_259_reg_103_0_0_0;
  output selector_MUX_265_reg_109_0_0_0;
  output selector_MUX_267_reg_110_0_0_0;
  output selector_MUX_268_reg_111_0_0_0;
  output selector_MUX_269_reg_112_0_0_0;
  output selector_MUX_270_reg_113_0_0_0;
  output selector_MUX_271_reg_114_0_0_0;
  output selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0;
  output selector_MUX_286_reg_128_0_0_0;
  output selector_MUX_287_reg_129_0_0_0;
  output selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0;
  output selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1;
  output selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0;
  output selector_MUX_296_reg_137_0_0_0;
  output selector_MUX_297_reg_138_0_0_0;
  output selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0;
  output selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  output selector_MUX_303_reg_143_0_0_0;
  output selector_MUX_304_reg_144_0_0_0;
  output selector_MUX_319_reg_23_0_0_0;
  output selector_MUX_320_reg_24_0_0_0;
  output selector_MUX_329_reg_32_0_0_0;
  output selector_MUX_331_reg_34_0_0_0;
  output selector_MUX_332_reg_35_0_0_0;
  output selector_MUX_333_reg_36_0_0_0;
  output selector_MUX_334_reg_37_0_0_0;
  output selector_MUX_335_reg_38_0_0_0;
  output selector_MUX_336_reg_39_0_0_0;
  output selector_MUX_338_reg_40_0_0_0;
  output selector_MUX_339_reg_41_0_0_0;
  output selector_MUX_340_reg_42_0_0_0;
  output selector_MUX_341_reg_43_0_0_0;
  output selector_MUX_360_reg_60_0_0_0;
  output selector_MUX_361_reg_61_0_0_0;
  output selector_MUX_362_reg_62_0_0_0;
  output selector_MUX_385_reg_83_0_0_0;
  output selector_MUX_386_reg_84_0_0_0;
  output selector_MUX_387_reg_85_0_0_0;
  output selector_MUX_388_reg_86_0_0_0;
  output selector_MUX_389_reg_87_0_0_0;
  output selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0;
  output selector_MUX_390_reg_88_0_0_0;
  output selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  output selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0;
  output selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0;
  output selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0;
  output selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1;
  output selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0;
  output selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0;
  output selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0;
  output selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0;
  output selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0;
  output selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0;
  output selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0;
  output selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_100;
  output wrenable_reg_101;
  output wrenable_reg_102;
  output wrenable_reg_103;
  output wrenable_reg_104;
  output wrenable_reg_105;
  output wrenable_reg_106;
  output wrenable_reg_107;
  output wrenable_reg_108;
  output wrenable_reg_109;
  output wrenable_reg_11;
  output wrenable_reg_110;
  output wrenable_reg_111;
  output wrenable_reg_112;
  output wrenable_reg_113;
  output wrenable_reg_114;
  output wrenable_reg_115;
  output wrenable_reg_116;
  output wrenable_reg_117;
  output wrenable_reg_118;
  output wrenable_reg_119;
  output wrenable_reg_12;
  output wrenable_reg_120;
  output wrenable_reg_121;
  output wrenable_reg_122;
  output wrenable_reg_123;
  output wrenable_reg_124;
  output wrenable_reg_125;
  output wrenable_reg_126;
  output wrenable_reg_127;
  output wrenable_reg_128;
  output wrenable_reg_129;
  output wrenable_reg_13;
  output wrenable_reg_130;
  output wrenable_reg_131;
  output wrenable_reg_132;
  output wrenable_reg_133;
  output wrenable_reg_134;
  output wrenable_reg_135;
  output wrenable_reg_136;
  output wrenable_reg_137;
  output wrenable_reg_138;
  output wrenable_reg_139;
  output wrenable_reg_14;
  output wrenable_reg_140;
  output wrenable_reg_141;
  output wrenable_reg_142;
  output wrenable_reg_143;
  output wrenable_reg_144;
  output wrenable_reg_145;
  output wrenable_reg_146;
  output wrenable_reg_147;
  output wrenable_reg_148;
  output wrenable_reg_149;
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
  output wrenable_reg_92;
  output wrenable_reg_93;
  output wrenable_reg_94;
  output wrenable_reg_95;
  output wrenable_reg_96;
  output wrenable_reg_97;
  output wrenable_reg_98;
  output wrenable_reg_99;
  parameter [6:0] S_1 = 7'd1,
    S_0 = 7'd0,
    S_5 = 7'd5,
    S_2 = 7'd2,
    S_3 = 7'd3,
    S_4 = 7'd4,
    S_7 = 7'd7,
    S_6 = 7'd6,
    S_11 = 7'd11,
    S_8 = 7'd8,
    S_9 = 7'd9,
    S_10 = 7'd10,
    S_49 = 7'd49,
    S_50 = 7'd50,
    S_51 = 7'd51,
    S_52 = 7'd52,
    S_53 = 7'd53,
    S_12 = 7'd12,
    S_13 = 7'd13,
    S_14 = 7'd14,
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
    S_54 = 7'd54,
    S_55 = 7'd55,
    S_56 = 7'd56,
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
    S_57 = 7'd57,
    S_58 = 7'd58,
    S_59 = 7'd59,
    S_37 = 7'd37,
    S_38 = 7'd38,
    S_39 = 7'd39,
    S_40 = 7'd40,
    S_41 = 7'd41,
    S_42 = 7'd42,
    S_43 = 7'd43,
    S_44 = 7'd44,
    S_45 = 7'd45,
    S_46 = 7'd46,
    S_47 = 7'd47,
    S_60 = 7'd60,
    S_61 = 7'd61,
    S_62 = 7'd62,
    S_48 = 7'd48,
    S_63 = 7'd63,
    S_64 = 7'd64,
    S_65 = 7'd65,
    S_66 = 7'd66,
    S_67 = 7'd67,
    S_68 = 7'd68;
  reg [6:0] _present_state=S_1, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE;
  reg fuselector_BMEMORY_CTRLN_198_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_198_i0_STORE;
  reg selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  reg selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0;
  reg selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0;
  reg selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0;
  reg selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0;
  reg selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0;
  reg selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0;
  reg selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0;
  reg selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0;
  reg selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0;
  reg selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1;
  reg selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0;
  reg selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  reg selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  reg selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0;
  reg selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0;
  reg selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1;
  reg selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0;
  reg selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0;
  reg selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1;
  reg selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0;
  reg selector_MUX_253_reg_0_0_0_0;
  reg selector_MUX_258_reg_102_0_0_0;
  reg selector_MUX_259_reg_103_0_0_0;
  reg selector_MUX_265_reg_109_0_0_0;
  reg selector_MUX_267_reg_110_0_0_0;
  reg selector_MUX_268_reg_111_0_0_0;
  reg selector_MUX_269_reg_112_0_0_0;
  reg selector_MUX_270_reg_113_0_0_0;
  reg selector_MUX_271_reg_114_0_0_0;
  reg selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0;
  reg selector_MUX_286_reg_128_0_0_0;
  reg selector_MUX_287_reg_129_0_0_0;
  reg selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0;
  reg selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1;
  reg selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0;
  reg selector_MUX_296_reg_137_0_0_0;
  reg selector_MUX_297_reg_138_0_0_0;
  reg selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0;
  reg selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  reg selector_MUX_303_reg_143_0_0_0;
  reg selector_MUX_304_reg_144_0_0_0;
  reg selector_MUX_319_reg_23_0_0_0;
  reg selector_MUX_320_reg_24_0_0_0;
  reg selector_MUX_329_reg_32_0_0_0;
  reg selector_MUX_331_reg_34_0_0_0;
  reg selector_MUX_332_reg_35_0_0_0;
  reg selector_MUX_333_reg_36_0_0_0;
  reg selector_MUX_334_reg_37_0_0_0;
  reg selector_MUX_335_reg_38_0_0_0;
  reg selector_MUX_336_reg_39_0_0_0;
  reg selector_MUX_338_reg_40_0_0_0;
  reg selector_MUX_339_reg_41_0_0_0;
  reg selector_MUX_340_reg_42_0_0_0;
  reg selector_MUX_341_reg_43_0_0_0;
  reg selector_MUX_360_reg_60_0_0_0;
  reg selector_MUX_361_reg_61_0_0_0;
  reg selector_MUX_362_reg_62_0_0_0;
  reg selector_MUX_385_reg_83_0_0_0;
  reg selector_MUX_386_reg_84_0_0_0;
  reg selector_MUX_387_reg_85_0_0_0;
  reg selector_MUX_388_reg_86_0_0_0;
  reg selector_MUX_389_reg_87_0_0_0;
  reg selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0;
  reg selector_MUX_390_reg_88_0_0_0;
  reg selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  reg selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0;
  reg selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0;
  reg selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0;
  reg selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1;
  reg selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0;
  reg selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0;
  reg selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0;
  reg selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0;
  reg selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0;
  reg selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0;
  reg selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0;
  reg selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_100;
  reg wrenable_reg_101;
  reg wrenable_reg_102;
  reg wrenable_reg_103;
  reg wrenable_reg_104;
  reg wrenable_reg_105;
  reg wrenable_reg_106;
  reg wrenable_reg_107;
  reg wrenable_reg_108;
  reg wrenable_reg_109;
  reg wrenable_reg_11;
  reg wrenable_reg_110;
  reg wrenable_reg_111;
  reg wrenable_reg_112;
  reg wrenable_reg_113;
  reg wrenable_reg_114;
  reg wrenable_reg_115;
  reg wrenable_reg_116;
  reg wrenable_reg_117;
  reg wrenable_reg_118;
  reg wrenable_reg_119;
  reg wrenable_reg_12;
  reg wrenable_reg_120;
  reg wrenable_reg_121;
  reg wrenable_reg_122;
  reg wrenable_reg_123;
  reg wrenable_reg_124;
  reg wrenable_reg_125;
  reg wrenable_reg_126;
  reg wrenable_reg_127;
  reg wrenable_reg_128;
  reg wrenable_reg_129;
  reg wrenable_reg_13;
  reg wrenable_reg_130;
  reg wrenable_reg_131;
  reg wrenable_reg_132;
  reg wrenable_reg_133;
  reg wrenable_reg_134;
  reg wrenable_reg_135;
  reg wrenable_reg_136;
  reg wrenable_reg_137;
  reg wrenable_reg_138;
  reg wrenable_reg_139;
  reg wrenable_reg_14;
  reg wrenable_reg_140;
  reg wrenable_reg_141;
  reg wrenable_reg_142;
  reg wrenable_reg_143;
  reg wrenable_reg_144;
  reg wrenable_reg_145;
  reg wrenable_reg_146;
  reg wrenable_reg_147;
  reg wrenable_reg_148;
  reg wrenable_reg_149;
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
  reg wrenable_reg_92;
  reg wrenable_reg_93;
  reg wrenable_reg_94;
  reg wrenable_reg_95;
  reg wrenable_reg_96;
  reg wrenable_reg_97;
  reg wrenable_reg_98;
  reg wrenable_reg_99;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_1;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_198_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_198_i0_STORE = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0 = 1'b0;
    selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0 = 1'b0;
    selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0 = 1'b0;
    selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0 = 1'b0;
    selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0 = 1'b0;
    selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0 = 1'b0;
    selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0 = 1'b0;
    selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0 = 1'b0;
    selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0 = 1'b0;
    selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0 = 1'b0;
    selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1 = 1'b0;
    selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0 = 1'b0;
    selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 = 1'b0;
    selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 = 1'b0;
    selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0 = 1'b0;
    selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0 = 1'b0;
    selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1 = 1'b0;
    selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0 = 1'b0;
    selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0 = 1'b0;
    selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1 = 1'b0;
    selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0 = 1'b0;
    selector_MUX_253_reg_0_0_0_0 = 1'b0;
    selector_MUX_258_reg_102_0_0_0 = 1'b0;
    selector_MUX_259_reg_103_0_0_0 = 1'b0;
    selector_MUX_265_reg_109_0_0_0 = 1'b0;
    selector_MUX_267_reg_110_0_0_0 = 1'b0;
    selector_MUX_268_reg_111_0_0_0 = 1'b0;
    selector_MUX_269_reg_112_0_0_0 = 1'b0;
    selector_MUX_270_reg_113_0_0_0 = 1'b0;
    selector_MUX_271_reg_114_0_0_0 = 1'b0;
    selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0 = 1'b0;
    selector_MUX_286_reg_128_0_0_0 = 1'b0;
    selector_MUX_287_reg_129_0_0_0 = 1'b0;
    selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0 = 1'b0;
    selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1 = 1'b0;
    selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0 = 1'b0;
    selector_MUX_296_reg_137_0_0_0 = 1'b0;
    selector_MUX_297_reg_138_0_0_0 = 1'b0;
    selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0 = 1'b0;
    selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 = 1'b0;
    selector_MUX_303_reg_143_0_0_0 = 1'b0;
    selector_MUX_304_reg_144_0_0_0 = 1'b0;
    selector_MUX_319_reg_23_0_0_0 = 1'b0;
    selector_MUX_320_reg_24_0_0_0 = 1'b0;
    selector_MUX_329_reg_32_0_0_0 = 1'b0;
    selector_MUX_331_reg_34_0_0_0 = 1'b0;
    selector_MUX_332_reg_35_0_0_0 = 1'b0;
    selector_MUX_333_reg_36_0_0_0 = 1'b0;
    selector_MUX_334_reg_37_0_0_0 = 1'b0;
    selector_MUX_335_reg_38_0_0_0 = 1'b0;
    selector_MUX_336_reg_39_0_0_0 = 1'b0;
    selector_MUX_338_reg_40_0_0_0 = 1'b0;
    selector_MUX_339_reg_41_0_0_0 = 1'b0;
    selector_MUX_340_reg_42_0_0_0 = 1'b0;
    selector_MUX_341_reg_43_0_0_0 = 1'b0;
    selector_MUX_360_reg_60_0_0_0 = 1'b0;
    selector_MUX_361_reg_61_0_0_0 = 1'b0;
    selector_MUX_362_reg_62_0_0_0 = 1'b0;
    selector_MUX_385_reg_83_0_0_0 = 1'b0;
    selector_MUX_386_reg_84_0_0_0 = 1'b0;
    selector_MUX_387_reg_85_0_0_0 = 1'b0;
    selector_MUX_388_reg_86_0_0_0 = 1'b0;
    selector_MUX_389_reg_87_0_0_0 = 1'b0;
    selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0 = 1'b0;
    selector_MUX_390_reg_88_0_0_0 = 1'b0;
    selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 = 1'b0;
    selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0 = 1'b0;
    selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0 = 1'b0;
    selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0 = 1'b0;
    selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1 = 1'b0;
    selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0 = 1'b0;
    selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0 = 1'b0;
    selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0 = 1'b0;
    selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0 = 1'b0;
    selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0 = 1'b0;
    selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0 = 1'b0;
    selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0 = 1'b0;
    selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_100 = 1'b0;
    wrenable_reg_101 = 1'b0;
    wrenable_reg_102 = 1'b0;
    wrenable_reg_103 = 1'b0;
    wrenable_reg_104 = 1'b0;
    wrenable_reg_105 = 1'b0;
    wrenable_reg_106 = 1'b0;
    wrenable_reg_107 = 1'b0;
    wrenable_reg_108 = 1'b0;
    wrenable_reg_109 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_110 = 1'b0;
    wrenable_reg_111 = 1'b0;
    wrenable_reg_112 = 1'b0;
    wrenable_reg_113 = 1'b0;
    wrenable_reg_114 = 1'b0;
    wrenable_reg_115 = 1'b0;
    wrenable_reg_116 = 1'b0;
    wrenable_reg_117 = 1'b0;
    wrenable_reg_118 = 1'b0;
    wrenable_reg_119 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_120 = 1'b0;
    wrenable_reg_121 = 1'b0;
    wrenable_reg_122 = 1'b0;
    wrenable_reg_123 = 1'b0;
    wrenable_reg_124 = 1'b0;
    wrenable_reg_125 = 1'b0;
    wrenable_reg_126 = 1'b0;
    wrenable_reg_127 = 1'b0;
    wrenable_reg_128 = 1'b0;
    wrenable_reg_129 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_130 = 1'b0;
    wrenable_reg_131 = 1'b0;
    wrenable_reg_132 = 1'b0;
    wrenable_reg_133 = 1'b0;
    wrenable_reg_134 = 1'b0;
    wrenable_reg_135 = 1'b0;
    wrenable_reg_136 = 1'b0;
    wrenable_reg_137 = 1'b0;
    wrenable_reg_138 = 1'b0;
    wrenable_reg_139 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_140 = 1'b0;
    wrenable_reg_141 = 1'b0;
    wrenable_reg_142 = 1'b0;
    wrenable_reg_143 = 1'b0;
    wrenable_reg_144 = 1'b0;
    wrenable_reg_145 = 1'b0;
    wrenable_reg_146 = 1'b0;
    wrenable_reg_147 = 1'b0;
    wrenable_reg_148 = 1'b0;
    wrenable_reg_149 = 1'b0;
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
    wrenable_reg_92 = 1'b0;
    wrenable_reg_93 = 1'b0;
    wrenable_reg_94 = 1'b0;
    wrenable_reg_95 = 1'b0;
    wrenable_reg_96 = 1'b0;
    wrenable_reg_97 = 1'b0;
    wrenable_reg_98 = 1'b0;
    wrenable_reg_99 = 1'b0;
    case (_present_state)
      S_1 :
        if(start_port == 1'b1)
        begin
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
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
          wrenable_reg_2 = 1'b1;
          wrenable_reg_20 = 1'b1;
          wrenable_reg_21 = 1'b1;
          wrenable_reg_22 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_0;
        end
        else
        begin
          _next_state = S_1;
        end
      S_0 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0 = 1'b1;
          selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 = 1'b1;
          selector_MUX_253_reg_0_0_0_0 = 1'b1;
          selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_23 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_500095 == 1'b1)
            begin
              _next_state = S_0;
              wrenable_reg_23 = 1'b0;
            end
          else
            begin
              _next_state = S_5;
              selector_MUX_253_reg_0_0_0_0 = 1'b0;
              wrenable_reg_0 = 1'b0;
            end
        end
      S_5 :
        begin
          selector_MUX_319_reg_23_0_0_0 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_24 = 1'b1;
          wrenable_reg_25 = 1'b1;
          wrenable_reg_26 = 1'b1;
          wrenable_reg_27 = 1'b1;
          _next_state = S_2;
        end
      S_2 :
        begin
          fuselector_BMEMORY_CTRLN_198_i0_LOAD = 1'b1;
          selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0 = 1'b1;
          selector_MUX_320_reg_24_0_0_0 = 1'b1;
          wrenable_reg_24 = 1'b1;
          wrenable_reg_28 = 1'b1;
          wrenable_reg_29 = 1'b1;
          wrenable_reg_30 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          wrenable_reg_31 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE = 1'b1;
          selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 = 1'b1;
          casez (OUT_MULTIIF_forward_kernel_500072_503077)
            2'b01 :
              begin
                _next_state = S_2;
              end
            2'b10 :
              begin
                _next_state = S_7;
              end
            default:
              begin
                _next_state = S_5;
              end
          endcase
        end
      S_7 :
        begin
          wrenable_reg_32 = 1'b1;
          wrenable_reg_33 = 1'b1;
          _next_state = S_6;
        end
      S_6 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE = 1'b1;
          selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0 = 1'b1;
          selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1 = 1'b1;
          selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0 = 1'b1;
          selector_MUX_329_reg_32_0_0_0 = 1'b1;
          wrenable_reg_32 = 1'b1;
          wrenable_reg_34 = 1'b1;
          wrenable_reg_35 = 1'b1;
          wrenable_reg_36 = 1'b1;
          wrenable_reg_37 = 1'b1;
          wrenable_reg_38 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_500196 == 1'b1)
            begin
              _next_state = S_6;
              wrenable_reg_34 = 1'b0;
              wrenable_reg_35 = 1'b0;
              wrenable_reg_36 = 1'b0;
              wrenable_reg_37 = 1'b0;
              wrenable_reg_38 = 1'b0;
            end
          else
            begin
              _next_state = S_11;
              selector_MUX_329_reg_32_0_0_0 = 1'b0;
              wrenable_reg_32 = 1'b0;
            end
        end
      S_11 :
        begin
          selector_MUX_331_reg_34_0_0_0 = 1'b1;
          selector_MUX_332_reg_35_0_0_0 = 1'b1;
          selector_MUX_333_reg_36_0_0_0 = 1'b1;
          selector_MUX_334_reg_37_0_0_0 = 1'b1;
          selector_MUX_335_reg_38_0_0_0 = 1'b1;
          wrenable_reg_34 = 1'b1;
          wrenable_reg_35 = 1'b1;
          wrenable_reg_36 = 1'b1;
          wrenable_reg_37 = 1'b1;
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
          _next_state = S_8;
        end
      S_8 :
        begin
          selector_MUX_336_reg_39_0_0_0 = 1'b1;
          selector_MUX_338_reg_40_0_0_0 = 1'b1;
          selector_MUX_339_reg_41_0_0_0 = 1'b1;
          selector_MUX_340_reg_42_0_0_0 = 1'b1;
          selector_MUX_341_reg_43_0_0_0 = 1'b1;
          wrenable_reg_39 = 1'b1;
          wrenable_reg_40 = 1'b1;
          wrenable_reg_41 = 1'b1;
          wrenable_reg_42 = 1'b1;
          wrenable_reg_43 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_54 = 1'b1;
          wrenable_reg_55 = 1'b1;
          wrenable_reg_56 = 1'b1;
          wrenable_reg_57 = 1'b1;
          wrenable_reg_58 = 1'b1;
          wrenable_reg_59 = 1'b1;
          _next_state = S_9;
        end
      S_9 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD = 1'b1;
          _next_state = S_10;
        end
      S_10 :
        begin
          selector_MUX_360_reg_60_0_0_0 = 1'b1;
          wrenable_reg_60 = 1'b1;
          wrenable_reg_61 = 1'b1;
          _next_state = S_49;
        end
      S_49 :
        begin
          selector_MUX_361_reg_61_0_0_0 = 1'b1;
          wrenable_reg_61 = 1'b1;
          wrenable_reg_62 = 1'b1;
          wrenable_reg_63 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_65 = 1'b1;
          wrenable_reg_66 = 1'b1;
          wrenable_reg_67 = 1'b1;
          _next_state = S_50;
        end
      S_50 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD = 1'b1;
          selector_MUX_362_reg_62_0_0_0 = 1'b1;
          wrenable_reg_62 = 1'b1;
          wrenable_reg_68 = 1'b1;
          wrenable_reg_69 = 1'b1;
          wrenable_reg_70 = 1'b1;
          wrenable_reg_71 = 1'b1;
          _next_state = S_51;
        end
      S_51 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD = 1'b1;
          selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 = 1'b1;
          _next_state = S_52;
        end
      S_52 :
        begin
          selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0 = 1'b1;
          selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0 = 1'b1;
          selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0 = 1'b1;
          selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0 = 1'b1;
          wrenable_reg_72 = 1'b1;
          _next_state = S_53;
        end
      S_53 :
        begin
          wrenable_reg_60 = 1'b1;
          casez (OUT_MULTIIF_forward_kernel_500072_503090)
            2'b01 :
              begin
                _next_state = S_50;
              end
            2'b10 :
              begin
                _next_state = S_12;
              end
            default:
              begin
                _next_state = S_49;
              end
          endcase
        end
      S_12 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE = 1'b1;
          wrenable_reg_73 = 1'b1;
          wrenable_reg_74 = 1'b1;
          wrenable_reg_75 = 1'b1;
          wrenable_reg_76 = 1'b1;
          wrenable_reg_77 = 1'b1;
          wrenable_reg_78 = 1'b1;
          wrenable_reg_79 = 1'b1;
          wrenable_reg_80 = 1'b1;
          _next_state = S_13;
        end
      S_13 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD = 1'b1;
          selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0 = 1'b1;
          _next_state = S_14;
        end
      S_14 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD = 1'b1;
          _next_state = S_16;
        end
      S_16 :
        begin
          wrenable_reg_81 = 1'b1;
          _next_state = S_17;
        end
      S_17 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE = 1'b1;
          selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0 = 1'b1;
          _next_state = S_18;
        end
      S_18 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 = 1'b1;
          _next_state = S_19;
        end
      S_19 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE = 1'b1;
          _next_state = S_20;
        end
      S_20 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD = 1'b1;
          _next_state = S_21;
        end
      S_21 :
        begin
          wrenable_reg_82 = 1'b1;
          _next_state = S_22;
        end
      S_22 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE = 1'b1;
          selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0 = 1'b1;
          wrenable_reg_83 = 1'b1;
          casez (OUT_MULTIIF_forward_kernel_500072_503103)
            2'b01 :
              begin
                _next_state = S_8;
                wrenable_reg_83 = 1'b0;
              end
            2'b10 :
              begin
                _next_state = S_23;
              end
            default:
              begin
                _next_state = S_11;
                wrenable_reg_83 = 1'b0;
              end
          endcase
        end
      S_23 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE = 1'b1;
          selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0 = 1'b1;
          selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1 = 1'b1;
          selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0 = 1'b1;
          selector_MUX_385_reg_83_0_0_0 = 1'b1;
          wrenable_reg_83 = 1'b1;
          wrenable_reg_84 = 1'b1;
          wrenable_reg_85 = 1'b1;
          wrenable_reg_86 = 1'b1;
          wrenable_reg_87 = 1'b1;
          wrenable_reg_88 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_500584 == 1'b1)
            begin
              _next_state = S_23;
              wrenable_reg_84 = 1'b0;
              wrenable_reg_85 = 1'b0;
              wrenable_reg_86 = 1'b0;
              wrenable_reg_87 = 1'b0;
              wrenable_reg_88 = 1'b0;
            end
          else
            begin
              _next_state = S_24;
              selector_MUX_385_reg_83_0_0_0 = 1'b0;
              wrenable_reg_83 = 1'b0;
            end
        end
      S_24 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD = 1'b1;
          selector_MUX_386_reg_84_0_0_0 = 1'b1;
          selector_MUX_387_reg_85_0_0_0 = 1'b1;
          selector_MUX_388_reg_86_0_0_0 = 1'b1;
          selector_MUX_389_reg_87_0_0_0 = 1'b1;
          selector_MUX_390_reg_88_0_0_0 = 1'b1;
          wrenable_reg_100 = 1'b1;
          wrenable_reg_101 = 1'b1;
          wrenable_reg_84 = 1'b1;
          wrenable_reg_85 = 1'b1;
          wrenable_reg_86 = 1'b1;
          wrenable_reg_87 = 1'b1;
          wrenable_reg_88 = 1'b1;
          wrenable_reg_89 = 1'b1;
          wrenable_reg_90 = 1'b1;
          wrenable_reg_91 = 1'b1;
          wrenable_reg_92 = 1'b1;
          wrenable_reg_93 = 1'b1;
          wrenable_reg_94 = 1'b1;
          wrenable_reg_95 = 1'b1;
          wrenable_reg_96 = 1'b1;
          wrenable_reg_97 = 1'b1;
          wrenable_reg_98 = 1'b1;
          wrenable_reg_99 = 1'b1;
          _next_state = S_25;
        end
      S_25 :
        begin
          selector_MUX_258_reg_102_0_0_0 = 1'b1;
          wrenable_reg_102 = 1'b1;
          wrenable_reg_103 = 1'b1;
          _next_state = S_54;
        end
      S_54 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD = 1'b1;
          selector_MUX_259_reg_103_0_0_0 = 1'b1;
          wrenable_reg_103 = 1'b1;
          wrenable_reg_104 = 1'b1;
          _next_state = S_55;
        end
      S_55 :
        begin
          selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0 = 1'b1;
          wrenable_reg_105 = 1'b1;
          _next_state = S_56;
        end
      S_56 :
        begin
          wrenable_reg_102 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502181 == 1'b1)
            begin
              _next_state = S_26;
            end
          else
            begin
              _next_state = S_54;
            end
        end
      S_26 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD = 1'b1;
          selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0 = 1'b1;
          wrenable_reg_106 = 1'b1;
          _next_state = S_27;
        end
      S_27 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD = 1'b1;
          selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0 = 1'b1;
          selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0 = 1'b1;
          _next_state = S_28;
        end
      S_28 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE = 1'b1;
          _next_state = S_29;
        end
      S_29 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD = 1'b1;
          wrenable_reg_107 = 1'b1;
          _next_state = S_30;
        end
      S_30 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE = 1'b1;
          selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0 = 1'b1;
          _next_state = S_31;
        end
      S_31 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD = 1'b1;
          selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0 = 1'b1;
          _next_state = S_32;
        end
      S_32 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD = 1'b1;
          wrenable_reg_108 = 1'b1;
          _next_state = S_33;
        end
      S_33 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE = 1'b1;
          selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0 = 1'b1;
          wrenable_reg_109 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_501792 == 1'b1)
            begin
              _next_state = S_34;
            end
          else
            begin
              _next_state = S_24;
              wrenable_reg_109 = 1'b0;
            end
        end
      S_34 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE = 1'b1;
          selector_MUX_265_reg_109_0_0_0 = 1'b1;
          selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0 = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1 = 1'b1;
          selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0 = 1'b1;
          wrenable_reg_109 = 1'b1;
          wrenable_reg_110 = 1'b1;
          wrenable_reg_111 = 1'b1;
          wrenable_reg_112 = 1'b1;
          wrenable_reg_113 = 1'b1;
          wrenable_reg_114 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_501809 == 1'b1)
            begin
              _next_state = S_34;
              wrenable_reg_110 = 1'b0;
              wrenable_reg_111 = 1'b0;
              wrenable_reg_112 = 1'b0;
              wrenable_reg_113 = 1'b0;
              wrenable_reg_114 = 1'b0;
            end
          else
            begin
              _next_state = S_35;
              selector_MUX_265_reg_109_0_0_0 = 1'b0;
              wrenable_reg_109 = 1'b0;
            end
        end
      S_35 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD = 1'b1;
          selector_MUX_267_reg_110_0_0_0 = 1'b1;
          selector_MUX_268_reg_111_0_0_0 = 1'b1;
          selector_MUX_269_reg_112_0_0_0 = 1'b1;
          selector_MUX_270_reg_113_0_0_0 = 1'b1;
          selector_MUX_271_reg_114_0_0_0 = 1'b1;
          wrenable_reg_110 = 1'b1;
          wrenable_reg_111 = 1'b1;
          wrenable_reg_112 = 1'b1;
          wrenable_reg_113 = 1'b1;
          wrenable_reg_114 = 1'b1;
          wrenable_reg_115 = 1'b1;
          wrenable_reg_116 = 1'b1;
          wrenable_reg_117 = 1'b1;
          wrenable_reg_118 = 1'b1;
          wrenable_reg_119 = 1'b1;
          wrenable_reg_120 = 1'b1;
          wrenable_reg_121 = 1'b1;
          wrenable_reg_122 = 1'b1;
          wrenable_reg_123 = 1'b1;
          wrenable_reg_124 = 1'b1;
          wrenable_reg_125 = 1'b1;
          wrenable_reg_126 = 1'b1;
          wrenable_reg_127 = 1'b1;
          _next_state = S_36;
        end
      S_36 :
        begin
          selector_MUX_286_reg_128_0_0_0 = 1'b1;
          wrenable_reg_128 = 1'b1;
          wrenable_reg_129 = 1'b1;
          _next_state = S_57;
        end
      S_57 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD = 1'b1;
          selector_MUX_287_reg_129_0_0_0 = 1'b1;
          wrenable_reg_129 = 1'b1;
          wrenable_reg_130 = 1'b1;
          wrenable_reg_131 = 1'b1;
          wrenable_reg_132 = 1'b1;
          _next_state = S_58;
        end
      S_58 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD = 1'b1;
          selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1 = 1'b1;
          selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1 = 1'b1;
          wrenable_reg_133 = 1'b1;
          _next_state = S_59;
        end
      S_59 :
        begin
          wrenable_reg_128 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502185 == 1'b1)
            begin
              _next_state = S_37;
            end
          else
            begin
              _next_state = S_57;
            end
        end
      S_37 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0 = 1'b1;
          wrenable_reg_134 = 1'b1;
          _next_state = S_38;
        end
      S_38 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0 = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0 = 1'b1;
          _next_state = S_39;
        end
      S_39 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE = 1'b1;
          _next_state = S_40;
        end
      S_40 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD = 1'b1;
          wrenable_reg_135 = 1'b1;
          _next_state = S_41;
        end
      S_41 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE = 1'b1;
          selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0 = 1'b1;
          _next_state = S_42;
        end
      S_42 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD = 1'b1;
          _next_state = S_43;
        end
      S_43 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD = 1'b1;
          wrenable_reg_136 = 1'b1;
          _next_state = S_44;
        end
      S_44 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE = 1'b1;
          selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0 = 1'b1;
          wrenable_reg_137 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502053 == 1'b1)
            begin
              _next_state = S_45;
            end
          else
            begin
              _next_state = S_35;
              wrenable_reg_137 = 1'b0;
            end
        end
      S_45 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE = 1'b1;
          selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0 = 1'b1;
          selector_MUX_296_reg_137_0_0_0 = 1'b1;
          selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0 = 1'b1;
          selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1 = 1'b1;
          wrenable_reg_137 = 1'b1;
          wrenable_reg_138 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502070 == 1'b1)
            begin
              _next_state = S_45;
              wrenable_reg_138 = 1'b0;
            end
          else
            begin
              _next_state = S_46;
              selector_MUX_296_reg_137_0_0_0 = 1'b0;
              wrenable_reg_137 = 1'b0;
            end
        end
      S_46 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD = 1'b1;
          selector_MUX_297_reg_138_0_0_0 = 1'b1;
          wrenable_reg_138 = 1'b1;
          wrenable_reg_139 = 1'b1;
          wrenable_reg_140 = 1'b1;
          wrenable_reg_141 = 1'b1;
          wrenable_reg_142 = 1'b1;
          _next_state = S_47;
        end
      S_47 :
        begin
          selector_MUX_303_reg_143_0_0_0 = 1'b1;
          wrenable_reg_143 = 1'b1;
          wrenable_reg_144 = 1'b1;
          _next_state = S_60;
        end
      S_60 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD = 1'b1;
          selector_MUX_304_reg_144_0_0_0 = 1'b1;
          wrenable_reg_144 = 1'b1;
          wrenable_reg_145 = 1'b1;
          wrenable_reg_146 = 1'b1;
          wrenable_reg_147 = 1'b1;
          _next_state = S_61;
        end
      S_61 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD = 1'b1;
          selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0 = 1'b1;
          selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0 = 1'b1;
          wrenable_reg_148 = 1'b1;
          _next_state = S_62;
        end
      S_62 :
        begin
          wrenable_reg_143 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502189 == 1'b1)
            begin
              _next_state = S_48;
            end
          else
            begin
              _next_state = S_60;
            end
        end
      S_48 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_502169 == 1'b1)
            begin
              _next_state = S_63;
            end
          else
            begin
              _next_state = S_46;
            end
        end
      S_63 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD = 1'b1;
          selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0 = 1'b1;
          selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0 = 1'b1;
          _next_state = S_64;
        end
      S_64 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE = 1'b1;
          selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0 = 1'b1;
          _next_state = S_65;
        end
      S_65 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD = 1'b1;
          _next_state = S_66;
        end
      S_66 :
        begin
          wrenable_reg_149 = 1'b1;
          _next_state = S_67;
        end
      S_67 :
        begin
          fuselector_BMEMORY_CTRLN_198_i0_STORE = 1'b1;
          selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0 = 1'b1;
          _next_state = S_68;
          done_port = 1'b1;
        end
      S_68 :
        begin
          _next_state = S_1;
        end
      default :
        begin
          _next_state = S_1;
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

// Top component for forward_kernel
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module _forward_kernel(clock,
  reset,
  start_port,
  done_port,
  P0,
  P1,
  M_Rdata_ram,
  M_DataRdy,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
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
  input [31:0] P1;
  input [127:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  input [1:0] Min_oe_ram;
  input [1:0] Min_we_ram;
  input [63:0] Min_addr_ram;
  input [127:0] Min_Wdata_ram;
  input [13:0] Min_data_ram_size;
  // OUT
  output done_port;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [13:0] Mout_data_ram_size;
  // Component and signal declarations
  wire OUT_CONDITION_forward_kernel_500072_500095;
  wire OUT_CONDITION_forward_kernel_500072_500196;
  wire OUT_CONDITION_forward_kernel_500072_500584;
  wire OUT_CONDITION_forward_kernel_500072_501792;
  wire OUT_CONDITION_forward_kernel_500072_501809;
  wire OUT_CONDITION_forward_kernel_500072_502053;
  wire OUT_CONDITION_forward_kernel_500072_502070;
  wire OUT_CONDITION_forward_kernel_500072_502169;
  wire OUT_CONDITION_forward_kernel_500072_502181;
  wire OUT_CONDITION_forward_kernel_500072_502185;
  wire OUT_CONDITION_forward_kernel_500072_502189;
  wire [1:0] OUT_MULTIIF_forward_kernel_500072_503077;
  wire [1:0] OUT_MULTIIF_forward_kernel_500072_503090;
  wire [1:0] OUT_MULTIIF_forward_kernel_500072_503103;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE;
  wire fuselector_BMEMORY_CTRLN_198_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_198_i0_STORE;
  wire selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  wire selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0;
  wire selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0;
  wire selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0;
  wire selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0;
  wire selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0;
  wire selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0;
  wire selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0;
  wire selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0;
  wire selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0;
  wire selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1;
  wire selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0;
  wire selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  wire selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  wire selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0;
  wire selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0;
  wire selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1;
  wire selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0;
  wire selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0;
  wire selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1;
  wire selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0;
  wire selector_MUX_253_reg_0_0_0_0;
  wire selector_MUX_258_reg_102_0_0_0;
  wire selector_MUX_259_reg_103_0_0_0;
  wire selector_MUX_265_reg_109_0_0_0;
  wire selector_MUX_267_reg_110_0_0_0;
  wire selector_MUX_268_reg_111_0_0_0;
  wire selector_MUX_269_reg_112_0_0_0;
  wire selector_MUX_270_reg_113_0_0_0;
  wire selector_MUX_271_reg_114_0_0_0;
  wire selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0;
  wire selector_MUX_286_reg_128_0_0_0;
  wire selector_MUX_287_reg_129_0_0_0;
  wire selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0;
  wire selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1;
  wire selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0;
  wire selector_MUX_296_reg_137_0_0_0;
  wire selector_MUX_297_reg_138_0_0_0;
  wire selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0;
  wire selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  wire selector_MUX_303_reg_143_0_0_0;
  wire selector_MUX_304_reg_144_0_0_0;
  wire selector_MUX_319_reg_23_0_0_0;
  wire selector_MUX_320_reg_24_0_0_0;
  wire selector_MUX_329_reg_32_0_0_0;
  wire selector_MUX_331_reg_34_0_0_0;
  wire selector_MUX_332_reg_35_0_0_0;
  wire selector_MUX_333_reg_36_0_0_0;
  wire selector_MUX_334_reg_37_0_0_0;
  wire selector_MUX_335_reg_38_0_0_0;
  wire selector_MUX_336_reg_39_0_0_0;
  wire selector_MUX_338_reg_40_0_0_0;
  wire selector_MUX_339_reg_41_0_0_0;
  wire selector_MUX_340_reg_42_0_0_0;
  wire selector_MUX_341_reg_43_0_0_0;
  wire selector_MUX_360_reg_60_0_0_0;
  wire selector_MUX_361_reg_61_0_0_0;
  wire selector_MUX_362_reg_62_0_0_0;
  wire selector_MUX_385_reg_83_0_0_0;
  wire selector_MUX_386_reg_84_0_0_0;
  wire selector_MUX_387_reg_85_0_0_0;
  wire selector_MUX_388_reg_86_0_0_0;
  wire selector_MUX_389_reg_87_0_0_0;
  wire selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0;
  wire selector_MUX_390_reg_88_0_0_0;
  wire selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  wire selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0;
  wire selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0;
  wire selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0;
  wire selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1;
  wire selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0;
  wire selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0;
  wire selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0;
  wire selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0;
  wire selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0;
  wire selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0;
  wire selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0;
  wire selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_100;
  wire wrenable_reg_101;
  wire wrenable_reg_102;
  wire wrenable_reg_103;
  wire wrenable_reg_104;
  wire wrenable_reg_105;
  wire wrenable_reg_106;
  wire wrenable_reg_107;
  wire wrenable_reg_108;
  wire wrenable_reg_109;
  wire wrenable_reg_11;
  wire wrenable_reg_110;
  wire wrenable_reg_111;
  wire wrenable_reg_112;
  wire wrenable_reg_113;
  wire wrenable_reg_114;
  wire wrenable_reg_115;
  wire wrenable_reg_116;
  wire wrenable_reg_117;
  wire wrenable_reg_118;
  wire wrenable_reg_119;
  wire wrenable_reg_12;
  wire wrenable_reg_120;
  wire wrenable_reg_121;
  wire wrenable_reg_122;
  wire wrenable_reg_123;
  wire wrenable_reg_124;
  wire wrenable_reg_125;
  wire wrenable_reg_126;
  wire wrenable_reg_127;
  wire wrenable_reg_128;
  wire wrenable_reg_129;
  wire wrenable_reg_13;
  wire wrenable_reg_130;
  wire wrenable_reg_131;
  wire wrenable_reg_132;
  wire wrenable_reg_133;
  wire wrenable_reg_134;
  wire wrenable_reg_135;
  wire wrenable_reg_136;
  wire wrenable_reg_137;
  wire wrenable_reg_138;
  wire wrenable_reg_139;
  wire wrenable_reg_14;
  wire wrenable_reg_140;
  wire wrenable_reg_141;
  wire wrenable_reg_142;
  wire wrenable_reg_143;
  wire wrenable_reg_144;
  wire wrenable_reg_145;
  wire wrenable_reg_146;
  wire wrenable_reg_147;
  wire wrenable_reg_148;
  wire wrenable_reg_149;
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
  wire wrenable_reg_92;
  wire wrenable_reg_93;
  wire wrenable_reg_94;
  wire wrenable_reg_95;
  wire wrenable_reg_96;
  wire wrenable_reg_97;
  wire wrenable_reg_98;
  wire wrenable_reg_99;
  
  controller_forward_kernel Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE),
    .fuselector_BMEMORY_CTRLN_198_i0_LOAD(fuselector_BMEMORY_CTRLN_198_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_198_i0_STORE(fuselector_BMEMORY_CTRLN_198_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0(selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0),
    .selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0(selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0),
    .selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0(selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0),
    .selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0(selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0),
    .selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0(selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0),
    .selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0(selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0),
    .selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0(selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0),
    .selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0),
    .selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1),
    .selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0(selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0(selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0),
    .selector_MUX_253_reg_0_0_0_0(selector_MUX_253_reg_0_0_0_0),
    .selector_MUX_258_reg_102_0_0_0(selector_MUX_258_reg_102_0_0_0),
    .selector_MUX_259_reg_103_0_0_0(selector_MUX_259_reg_103_0_0_0),
    .selector_MUX_265_reg_109_0_0_0(selector_MUX_265_reg_109_0_0_0),
    .selector_MUX_267_reg_110_0_0_0(selector_MUX_267_reg_110_0_0_0),
    .selector_MUX_268_reg_111_0_0_0(selector_MUX_268_reg_111_0_0_0),
    .selector_MUX_269_reg_112_0_0_0(selector_MUX_269_reg_112_0_0_0),
    .selector_MUX_270_reg_113_0_0_0(selector_MUX_270_reg_113_0_0_0),
    .selector_MUX_271_reg_114_0_0_0(selector_MUX_271_reg_114_0_0_0),
    .selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0(selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0),
    .selector_MUX_286_reg_128_0_0_0(selector_MUX_286_reg_128_0_0_0),
    .selector_MUX_287_reg_129_0_0_0(selector_MUX_287_reg_129_0_0_0),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0),
    .selector_MUX_296_reg_137_0_0_0(selector_MUX_296_reg_137_0_0_0),
    .selector_MUX_297_reg_138_0_0_0(selector_MUX_297_reg_138_0_0_0),
    .selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0(selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0),
    .selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .selector_MUX_303_reg_143_0_0_0(selector_MUX_303_reg_143_0_0_0),
    .selector_MUX_304_reg_144_0_0_0(selector_MUX_304_reg_144_0_0_0),
    .selector_MUX_319_reg_23_0_0_0(selector_MUX_319_reg_23_0_0_0),
    .selector_MUX_320_reg_24_0_0_0(selector_MUX_320_reg_24_0_0_0),
    .selector_MUX_329_reg_32_0_0_0(selector_MUX_329_reg_32_0_0_0),
    .selector_MUX_331_reg_34_0_0_0(selector_MUX_331_reg_34_0_0_0),
    .selector_MUX_332_reg_35_0_0_0(selector_MUX_332_reg_35_0_0_0),
    .selector_MUX_333_reg_36_0_0_0(selector_MUX_333_reg_36_0_0_0),
    .selector_MUX_334_reg_37_0_0_0(selector_MUX_334_reg_37_0_0_0),
    .selector_MUX_335_reg_38_0_0_0(selector_MUX_335_reg_38_0_0_0),
    .selector_MUX_336_reg_39_0_0_0(selector_MUX_336_reg_39_0_0_0),
    .selector_MUX_338_reg_40_0_0_0(selector_MUX_338_reg_40_0_0_0),
    .selector_MUX_339_reg_41_0_0_0(selector_MUX_339_reg_41_0_0_0),
    .selector_MUX_340_reg_42_0_0_0(selector_MUX_340_reg_42_0_0_0),
    .selector_MUX_341_reg_43_0_0_0(selector_MUX_341_reg_43_0_0_0),
    .selector_MUX_360_reg_60_0_0_0(selector_MUX_360_reg_60_0_0_0),
    .selector_MUX_361_reg_61_0_0_0(selector_MUX_361_reg_61_0_0_0),
    .selector_MUX_362_reg_62_0_0_0(selector_MUX_362_reg_62_0_0_0),
    .selector_MUX_385_reg_83_0_0_0(selector_MUX_385_reg_83_0_0_0),
    .selector_MUX_386_reg_84_0_0_0(selector_MUX_386_reg_84_0_0_0),
    .selector_MUX_387_reg_85_0_0_0(selector_MUX_387_reg_85_0_0_0),
    .selector_MUX_388_reg_86_0_0_0(selector_MUX_388_reg_86_0_0_0),
    .selector_MUX_389_reg_87_0_0_0(selector_MUX_389_reg_87_0_0_0),
    .selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0(selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0),
    .selector_MUX_390_reg_88_0_0_0(selector_MUX_390_reg_88_0_0_0),
    .selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0(selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0(selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0),
    .selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0),
    .selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0),
    .selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0(selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0),
    .selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0(selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0),
    .selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0(selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0),
    .selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0(selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0),
    .selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0),
    .selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_100(wrenable_reg_100),
    .wrenable_reg_101(wrenable_reg_101),
    .wrenable_reg_102(wrenable_reg_102),
    .wrenable_reg_103(wrenable_reg_103),
    .wrenable_reg_104(wrenable_reg_104),
    .wrenable_reg_105(wrenable_reg_105),
    .wrenable_reg_106(wrenable_reg_106),
    .wrenable_reg_107(wrenable_reg_107),
    .wrenable_reg_108(wrenable_reg_108),
    .wrenable_reg_109(wrenable_reg_109),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_110(wrenable_reg_110),
    .wrenable_reg_111(wrenable_reg_111),
    .wrenable_reg_112(wrenable_reg_112),
    .wrenable_reg_113(wrenable_reg_113),
    .wrenable_reg_114(wrenable_reg_114),
    .wrenable_reg_115(wrenable_reg_115),
    .wrenable_reg_116(wrenable_reg_116),
    .wrenable_reg_117(wrenable_reg_117),
    .wrenable_reg_118(wrenable_reg_118),
    .wrenable_reg_119(wrenable_reg_119),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_120(wrenable_reg_120),
    .wrenable_reg_121(wrenable_reg_121),
    .wrenable_reg_122(wrenable_reg_122),
    .wrenable_reg_123(wrenable_reg_123),
    .wrenable_reg_124(wrenable_reg_124),
    .wrenable_reg_125(wrenable_reg_125),
    .wrenable_reg_126(wrenable_reg_126),
    .wrenable_reg_127(wrenable_reg_127),
    .wrenable_reg_128(wrenable_reg_128),
    .wrenable_reg_129(wrenable_reg_129),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_130(wrenable_reg_130),
    .wrenable_reg_131(wrenable_reg_131),
    .wrenable_reg_132(wrenable_reg_132),
    .wrenable_reg_133(wrenable_reg_133),
    .wrenable_reg_134(wrenable_reg_134),
    .wrenable_reg_135(wrenable_reg_135),
    .wrenable_reg_136(wrenable_reg_136),
    .wrenable_reg_137(wrenable_reg_137),
    .wrenable_reg_138(wrenable_reg_138),
    .wrenable_reg_139(wrenable_reg_139),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_140(wrenable_reg_140),
    .wrenable_reg_141(wrenable_reg_141),
    .wrenable_reg_142(wrenable_reg_142),
    .wrenable_reg_143(wrenable_reg_143),
    .wrenable_reg_144(wrenable_reg_144),
    .wrenable_reg_145(wrenable_reg_145),
    .wrenable_reg_146(wrenable_reg_146),
    .wrenable_reg_147(wrenable_reg_147),
    .wrenable_reg_148(wrenable_reg_148),
    .wrenable_reg_149(wrenable_reg_149),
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
    .wrenable_reg_92(wrenable_reg_92),
    .wrenable_reg_93(wrenable_reg_93),
    .wrenable_reg_94(wrenable_reg_94),
    .wrenable_reg_95(wrenable_reg_95),
    .wrenable_reg_96(wrenable_reg_96),
    .wrenable_reg_97(wrenable_reg_97),
    .wrenable_reg_98(wrenable_reg_98),
    .wrenable_reg_99(wrenable_reg_99),
    .OUT_CONDITION_forward_kernel_500072_500095(OUT_CONDITION_forward_kernel_500072_500095),
    .OUT_CONDITION_forward_kernel_500072_500196(OUT_CONDITION_forward_kernel_500072_500196),
    .OUT_CONDITION_forward_kernel_500072_500584(OUT_CONDITION_forward_kernel_500072_500584),
    .OUT_CONDITION_forward_kernel_500072_501792(OUT_CONDITION_forward_kernel_500072_501792),
    .OUT_CONDITION_forward_kernel_500072_501809(OUT_CONDITION_forward_kernel_500072_501809),
    .OUT_CONDITION_forward_kernel_500072_502053(OUT_CONDITION_forward_kernel_500072_502053),
    .OUT_CONDITION_forward_kernel_500072_502070(OUT_CONDITION_forward_kernel_500072_502070),
    .OUT_CONDITION_forward_kernel_500072_502169(OUT_CONDITION_forward_kernel_500072_502169),
    .OUT_CONDITION_forward_kernel_500072_502181(OUT_CONDITION_forward_kernel_500072_502181),
    .OUT_CONDITION_forward_kernel_500072_502185(OUT_CONDITION_forward_kernel_500072_502185),
    .OUT_CONDITION_forward_kernel_500072_502189(OUT_CONDITION_forward_kernel_500072_502189),
    .OUT_MULTIIF_forward_kernel_500072_503077(OUT_MULTIIF_forward_kernel_500072_503077),
    .OUT_MULTIIF_forward_kernel_500072_503090(OUT_MULTIIF_forward_kernel_500072_503090),
    .OUT_MULTIIF_forward_kernel_500072_503103(OUT_MULTIIF_forward_kernel_500072_503103),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_forward_kernel #(.MEM_var_500110_500072(8192),
    .MEM_var_500205_500072(8192),
    .MEM_var_500245_500072(8192),
    .MEM_var_500282_500072(8192),
    .MEM_var_500333_500072(8192),
    .MEM_var_500438_500072(8192),
    .MEM_var_500593_500072(8192),
    .MEM_var_500629_500072(8192),
    .MEM_var_500649_500072(8192),
    .MEM_var_500689_500072(8192),
    .MEM_var_501706_500072(8192),
    .MEM_var_501736_500072(8192),
    .MEM_var_501818_500072(8192),
    .MEM_var_501851_500072(8192),
    .MEM_var_501870_500072(8192),
    .MEM_var_501910_500072(8192),
    .MEM_var_501970_500072(8192),
    .MEM_var_502000_500072(8192),
    .MEM_var_502079_500072(8192),
    .MEM_var_502123_500072(8192),
    .MEM_var_502208_500072(8192)) Datapath_i (.Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION_forward_kernel_500072_500095(OUT_CONDITION_forward_kernel_500072_500095),
    .OUT_CONDITION_forward_kernel_500072_500196(OUT_CONDITION_forward_kernel_500072_500196),
    .OUT_CONDITION_forward_kernel_500072_500584(OUT_CONDITION_forward_kernel_500072_500584),
    .OUT_CONDITION_forward_kernel_500072_501792(OUT_CONDITION_forward_kernel_500072_501792),
    .OUT_CONDITION_forward_kernel_500072_501809(OUT_CONDITION_forward_kernel_500072_501809),
    .OUT_CONDITION_forward_kernel_500072_502053(OUT_CONDITION_forward_kernel_500072_502053),
    .OUT_CONDITION_forward_kernel_500072_502070(OUT_CONDITION_forward_kernel_500072_502070),
    .OUT_CONDITION_forward_kernel_500072_502169(OUT_CONDITION_forward_kernel_500072_502169),
    .OUT_CONDITION_forward_kernel_500072_502181(OUT_CONDITION_forward_kernel_500072_502181),
    .OUT_CONDITION_forward_kernel_500072_502185(OUT_CONDITION_forward_kernel_500072_502185),
    .OUT_CONDITION_forward_kernel_500072_502189(OUT_CONDITION_forward_kernel_500072_502189),
    .OUT_MULTIIF_forward_kernel_500072_503077(OUT_MULTIIF_forward_kernel_500072_503077),
    .OUT_MULTIIF_forward_kernel_500072_503090(OUT_MULTIIF_forward_kernel_500072_503090),
    .OUT_MULTIIF_forward_kernel_500072_503103(OUT_MULTIIF_forward_kernel_500072_503103),
    .clock(clock),
    .reset(reset),
    .in_port_P0(P0),
    .in_port_P1(P1),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_12_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_18_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_18_i1_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_1_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_20_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_20_i1_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_6_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_5_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_9_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_10_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_11_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_13_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_15_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_16_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_17_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_19_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_7_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_STORE),
    .fuselector_BMEMORY_CTRLN_198_i0_LOAD(fuselector_BMEMORY_CTRLN_198_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_198_i0_STORE(fuselector_BMEMORY_CTRLN_198_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0(selector_MUX_105_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_0_0_0),
    .selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0(selector_MUX_106_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_1_0_0),
    .selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0(selector_MUX_107_ARRAY_1D_STD_DISTRAM_NN_SDS_8_i0_2_0_0),
    .selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0(selector_MUX_10_ARRAY_1D_STD_BRAM_NN_18_i0_2_0_0),
    .selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0(selector_MUX_115_BMEMORY_CTRLN_198_i0_1_0_0),
    .selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0(selector_MUX_116_BMEMORY_CTRLN_198_i0_2_0_0),
    .selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0(selector_MUX_12_ARRAY_1D_STD_BRAM_NN_18_i1_1_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_1_i0_0_0_0),
    .selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_0),
    .selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1(selector_MUX_16_ARRAY_1D_STD_BRAM_NN_1_i0_1_0_1),
    .selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0(selector_MUX_17_ARRAY_1D_STD_BRAM_NN_1_i0_2_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0(selector_MUX_21_ARRAY_1D_STD_BRAM_NN_20_i0_2_0_0),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_0),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_0_1),
    .selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0(selector_MUX_228_mult_expr_FU_32_32_32_0_202_i0_0_1_0),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_0),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_0_1),
    .selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0(selector_MUX_229_mult_expr_FU_32_32_32_0_202_i0_1_1_0),
    .selector_MUX_253_reg_0_0_0_0(selector_MUX_253_reg_0_0_0_0),
    .selector_MUX_258_reg_102_0_0_0(selector_MUX_258_reg_102_0_0_0),
    .selector_MUX_259_reg_103_0_0_0(selector_MUX_259_reg_103_0_0_0),
    .selector_MUX_265_reg_109_0_0_0(selector_MUX_265_reg_109_0_0_0),
    .selector_MUX_267_reg_110_0_0_0(selector_MUX_267_reg_110_0_0_0),
    .selector_MUX_268_reg_111_0_0_0(selector_MUX_268_reg_111_0_0_0),
    .selector_MUX_269_reg_112_0_0_0(selector_MUX_269_reg_112_0_0_0),
    .selector_MUX_270_reg_113_0_0_0(selector_MUX_270_reg_113_0_0_0),
    .selector_MUX_271_reg_114_0_0_0(selector_MUX_271_reg_114_0_0_0),
    .selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0(selector_MUX_27_ARRAY_1D_STD_BRAM_NN_6_i0_0_0_0),
    .selector_MUX_286_reg_128_0_0_0(selector_MUX_286_reg_128_0_0_0),
    .selector_MUX_287_reg_129_0_0_0(selector_MUX_287_reg_129_0_0_0),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_0),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_0_1),
    .selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0(selector_MUX_28_ARRAY_1D_STD_BRAM_NN_6_i0_1_1_0),
    .selector_MUX_296_reg_137_0_0_0(selector_MUX_296_reg_137_0_0_0),
    .selector_MUX_297_reg_138_0_0_0(selector_MUX_297_reg_138_0_0_0),
    .selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0(selector_MUX_29_ARRAY_1D_STD_BRAM_NN_6_i0_2_0_0),
    .selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .selector_MUX_303_reg_143_0_0_0(selector_MUX_303_reg_143_0_0_0),
    .selector_MUX_304_reg_144_0_0_0(selector_MUX_304_reg_144_0_0_0),
    .selector_MUX_319_reg_23_0_0_0(selector_MUX_319_reg_23_0_0_0),
    .selector_MUX_320_reg_24_0_0_0(selector_MUX_320_reg_24_0_0_0),
    .selector_MUX_329_reg_32_0_0_0(selector_MUX_329_reg_32_0_0_0),
    .selector_MUX_331_reg_34_0_0_0(selector_MUX_331_reg_34_0_0_0),
    .selector_MUX_332_reg_35_0_0_0(selector_MUX_332_reg_35_0_0_0),
    .selector_MUX_333_reg_36_0_0_0(selector_MUX_333_reg_36_0_0_0),
    .selector_MUX_334_reg_37_0_0_0(selector_MUX_334_reg_37_0_0_0),
    .selector_MUX_335_reg_38_0_0_0(selector_MUX_335_reg_38_0_0_0),
    .selector_MUX_336_reg_39_0_0_0(selector_MUX_336_reg_39_0_0_0),
    .selector_MUX_338_reg_40_0_0_0(selector_MUX_338_reg_40_0_0_0),
    .selector_MUX_339_reg_41_0_0_0(selector_MUX_339_reg_41_0_0_0),
    .selector_MUX_340_reg_42_0_0_0(selector_MUX_340_reg_42_0_0_0),
    .selector_MUX_341_reg_43_0_0_0(selector_MUX_341_reg_43_0_0_0),
    .selector_MUX_360_reg_60_0_0_0(selector_MUX_360_reg_60_0_0_0),
    .selector_MUX_361_reg_61_0_0_0(selector_MUX_361_reg_61_0_0_0),
    .selector_MUX_362_reg_62_0_0_0(selector_MUX_362_reg_62_0_0_0),
    .selector_MUX_385_reg_83_0_0_0(selector_MUX_385_reg_83_0_0_0),
    .selector_MUX_386_reg_84_0_0_0(selector_MUX_386_reg_84_0_0_0),
    .selector_MUX_387_reg_85_0_0_0(selector_MUX_387_reg_85_0_0_0),
    .selector_MUX_388_reg_86_0_0_0(selector_MUX_388_reg_86_0_0_0),
    .selector_MUX_389_reg_87_0_0_0(selector_MUX_389_reg_87_0_0_0),
    .selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0(selector_MUX_38_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_0_0_0),
    .selector_MUX_390_reg_88_0_0_0(selector_MUX_390_reg_88_0_0_0),
    .selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0(selector_MUX_39_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0(selector_MUX_40_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_2_0_0),
    .selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_12_i0_0_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_0_1),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_12_i0_1_1_0),
    .selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_12_i0_2_0_0),
    .selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0(selector_MUX_72_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_0_0_0),
    .selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0(selector_MUX_73_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_1_0_0),
    .selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0(selector_MUX_74_ARRAY_1D_STD_DISTRAM_NN_SDS_14_i0_2_0_0),
    .selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0(selector_MUX_8_ARRAY_1D_STD_BRAM_NN_18_i0_0_0_0),
    .selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_0),
    .selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1(selector_MUX_9_ARRAY_1D_STD_BRAM_NN_18_i0_1_0_1),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_100(wrenable_reg_100),
    .wrenable_reg_101(wrenable_reg_101),
    .wrenable_reg_102(wrenable_reg_102),
    .wrenable_reg_103(wrenable_reg_103),
    .wrenable_reg_104(wrenable_reg_104),
    .wrenable_reg_105(wrenable_reg_105),
    .wrenable_reg_106(wrenable_reg_106),
    .wrenable_reg_107(wrenable_reg_107),
    .wrenable_reg_108(wrenable_reg_108),
    .wrenable_reg_109(wrenable_reg_109),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_110(wrenable_reg_110),
    .wrenable_reg_111(wrenable_reg_111),
    .wrenable_reg_112(wrenable_reg_112),
    .wrenable_reg_113(wrenable_reg_113),
    .wrenable_reg_114(wrenable_reg_114),
    .wrenable_reg_115(wrenable_reg_115),
    .wrenable_reg_116(wrenable_reg_116),
    .wrenable_reg_117(wrenable_reg_117),
    .wrenable_reg_118(wrenable_reg_118),
    .wrenable_reg_119(wrenable_reg_119),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_120(wrenable_reg_120),
    .wrenable_reg_121(wrenable_reg_121),
    .wrenable_reg_122(wrenable_reg_122),
    .wrenable_reg_123(wrenable_reg_123),
    .wrenable_reg_124(wrenable_reg_124),
    .wrenable_reg_125(wrenable_reg_125),
    .wrenable_reg_126(wrenable_reg_126),
    .wrenable_reg_127(wrenable_reg_127),
    .wrenable_reg_128(wrenable_reg_128),
    .wrenable_reg_129(wrenable_reg_129),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_130(wrenable_reg_130),
    .wrenable_reg_131(wrenable_reg_131),
    .wrenable_reg_132(wrenable_reg_132),
    .wrenable_reg_133(wrenable_reg_133),
    .wrenable_reg_134(wrenable_reg_134),
    .wrenable_reg_135(wrenable_reg_135),
    .wrenable_reg_136(wrenable_reg_136),
    .wrenable_reg_137(wrenable_reg_137),
    .wrenable_reg_138(wrenable_reg_138),
    .wrenable_reg_139(wrenable_reg_139),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_140(wrenable_reg_140),
    .wrenable_reg_141(wrenable_reg_141),
    .wrenable_reg_142(wrenable_reg_142),
    .wrenable_reg_143(wrenable_reg_143),
    .wrenable_reg_144(wrenable_reg_144),
    .wrenable_reg_145(wrenable_reg_145),
    .wrenable_reg_146(wrenable_reg_146),
    .wrenable_reg_147(wrenable_reg_147),
    .wrenable_reg_148(wrenable_reg_148),
    .wrenable_reg_149(wrenable_reg_149),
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
    .wrenable_reg_92(wrenable_reg_92),
    .wrenable_reg_93(wrenable_reg_93),
    .wrenable_reg_94(wrenable_reg_94),
    .wrenable_reg_95(wrenable_reg_95),
    .wrenable_reg_96(wrenable_reg_96),
    .wrenable_reg_97(wrenable_reg_97),
    .wrenable_reg_98(wrenable_reg_98),
    .wrenable_reg_99(wrenable_reg_99));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  // io-signal post fix
  assign done_port = done_delayed_REG_signal_out;

endmodule

// Minimal interface for function: forward_kernel
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module forward_kernel(clock,
  reset,
  start_port,
  P0,
  P1,
  M_Rdata_ram,
  M_DataRdy,
  done_port,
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
  input [31:0] P1;
  input [127:0] M_Rdata_ram;
  input [1:0] M_DataRdy;
  // OUT
  output done_port;
  output [1:0] Mout_oe_ram;
  output [1:0] Mout_we_ram;
  output [63:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [13:0] Mout_data_ram_size;
  // Component and signal declarations
  
  _forward_kernel _forward_kernel_i0 (.done_port(done_port),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .P0(P0),
    .P1(P1),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .Min_oe_ram({1'b0,
      1'b0}),
    .Min_we_ram({1'b0,
      1'b0}),
    .Min_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Min_Wdata_ram({64'b0000000000000000000000000000000000000000000000000000000000000000,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .Min_data_ram_size({7'b0000000,
      7'b0000000}));

endmodule


