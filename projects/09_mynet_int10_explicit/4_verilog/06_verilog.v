// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63 - Date 2026-12-10T15:10:01
// Bambu executed with: bambu -v3 -lm --soft-float --compiler=I386_CLANG16 --device=nangate45 --clock-period=5 --experimental-setup=BAMBU-BALANCED-MP --channels-number=2 --memory-allocation-policy=ALL_BRAM --generate-tb=/workspaces/soda-benchmarks/tutorials/pytorch/output/conv_n10g/forward_kernel_testbench.c --simulate --simulator=VERILATOR --top-fname=forward_kernel /workspaces/soda-benchmarks/tutorials/pytorch/output/conv_n10g/var_i32/05.ll 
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
module ui_cond_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != 0 ? in2 : in3;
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
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_min_expr_FU(in1,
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
  assign out1 = in1 < in2 ? in1 : in2;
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
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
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
  
  generate
    if(PIPE_PARAMETER==1)
    begin
      reg [BITSIZE_out1-1:0] out1_reg;
      assign out1 = out1_reg;
      always @(posedge clock)
      begin
        out1_reg <= in1 * in2;
      end
    end
    else if(PIPE_PARAMETER>1)
    begin
      reg [BITSIZE_in1-1:0] in1_in;
      reg [BITSIZE_in2-1:0] in2_in;
      wire [BITSIZE_out1-1:0] mult_res;
      reg [BITSIZE_out1-1:0] mul [PIPE_PARAMETER-2:0];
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
module ui_negate_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = -in1;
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
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_ternary_plus_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 + in2 + in3;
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
  fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE,
  fuselector_BMEMORY_CTRLN_109_i0_LOAD,
  fuselector_BMEMORY_CTRLN_109_i0_STORE,
  fuselector_BMEMORY_CTRLN_109_i1_LOAD,
  fuselector_BMEMORY_CTRLN_109_i1_STORE,
  selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0,
  selector_MUX_170_reg_0_0_0_0,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1,
  selector_MUX_248_reg_29_0_0_0,
  selector_MUX_250_reg_30_0_0_0,
  selector_MUX_285_reg_62_0_0_0,
  selector_MUX_286_reg_63_0_0_0,
  selector_MUX_287_reg_64_0_0_0,
  selector_MUX_288_reg_65_0_0_0,
  selector_MUX_289_reg_66_0_0_0,
  selector_MUX_290_reg_67_0_0_0,
  selector_MUX_291_reg_68_0_0_0,
  selector_MUX_292_reg_69_0_0_0,
  selector_MUX_293_reg_7_0_0_0,
  selector_MUX_294_reg_70_0_0_0,
  selector_MUX_295_reg_71_0_0_0,
  selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0,
  selector_MUX_304_reg_8_0_0_0,
  selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0,
  selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0,
  selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1,
  selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0,
  selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1,
  selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0,
  selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0,
  selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0,
  selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0,
  selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0,
  selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1,
  selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0,
  selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1,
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
  wrenable_reg_150,
  wrenable_reg_151,
  wrenable_reg_152,
  wrenable_reg_153,
  wrenable_reg_154,
  wrenable_reg_155,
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
  OUT_CONDITION_forward_kernel_500072_500096,
  OUT_CONDITION_forward_kernel_500072_500559,
  OUT_CONDITION_forward_kernel_500072_501520,
  OUT_MULTIIF_forward_kernel_500072_503384);
  parameter MEM_var_500111_500072=8192,
    MEM_var_500247_500072=8192,
    MEM_var_500605_500072=8192,
    MEM_var_500626_500072=8192,
    MEM_var_501949_500072=8192;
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
  input fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD;
  input fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE;
  input fuselector_BMEMORY_CTRLN_109_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_109_i0_STORE;
  input fuselector_BMEMORY_CTRLN_109_i1_LOAD;
  input fuselector_BMEMORY_CTRLN_109_i1_STORE;
  input selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  input selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  input selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1;
  input selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0;
  input selector_MUX_170_reg_0_0_0_0;
  input selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0;
  input selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1;
  input selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0;
  input selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  input selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  input selector_MUX_248_reg_29_0_0_0;
  input selector_MUX_250_reg_30_0_0_0;
  input selector_MUX_285_reg_62_0_0_0;
  input selector_MUX_286_reg_63_0_0_0;
  input selector_MUX_287_reg_64_0_0_0;
  input selector_MUX_288_reg_65_0_0_0;
  input selector_MUX_289_reg_66_0_0_0;
  input selector_MUX_290_reg_67_0_0_0;
  input selector_MUX_291_reg_68_0_0_0;
  input selector_MUX_292_reg_69_0_0_0;
  input selector_MUX_293_reg_7_0_0_0;
  input selector_MUX_294_reg_70_0_0_0;
  input selector_MUX_295_reg_71_0_0_0;
  input selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  input selector_MUX_304_reg_8_0_0_0;
  input selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0;
  input selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0;
  input selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0;
  input selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1;
  input selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0;
  input selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1;
  input selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0;
  input selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0;
  input selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0;
  input selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0;
  input selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0;
  input selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1;
  input selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2;
  input selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0;
  input selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0;
  input selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1;
  input selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2;
  input selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0;
  input selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0;
  input selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1;
  input selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0;
  input selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1;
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
  input wrenable_reg_150;
  input wrenable_reg_151;
  input wrenable_reg_152;
  input wrenable_reg_153;
  input wrenable_reg_154;
  input wrenable_reg_155;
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
  output OUT_CONDITION_forward_kernel_500072_500096;
  output OUT_CONDITION_forward_kernel_500072_500559;
  output OUT_CONDITION_forward_kernel_500072_501520;
  output [1:0] OUT_MULTIIF_forward_kernel_500072_503384;
  // Component and signal declarations
  wire null_out_signal_array_500111_0_Sout_DataRdy_0;
  wire null_out_signal_array_500111_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500111_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500111_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500111_0_out1_1;
  wire [63:0] null_out_signal_array_500111_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500111_0_proxy_out1_1;
  wire null_out_signal_array_500247_0_Sout_DataRdy_0;
  wire null_out_signal_array_500247_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500247_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500247_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_500247_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500247_0_proxy_out1_1;
  wire null_out_signal_array_500247_1_Sout_DataRdy_0;
  wire null_out_signal_array_500247_1_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500247_1_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500247_1_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_500247_1_proxy_out1_0;
  wire [63:0] null_out_signal_array_500247_1_proxy_out1_1;
  wire null_out_signal_array_500247_2_Sout_DataRdy_0;
  wire null_out_signal_array_500247_2_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500247_2_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500247_2_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500247_2_out1_1;
  wire [63:0] null_out_signal_array_500247_2_proxy_out1_0;
  wire [63:0] null_out_signal_array_500247_2_proxy_out1_1;
  wire null_out_signal_array_500605_0_Sout_DataRdy_0;
  wire null_out_signal_array_500605_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500605_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500605_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_500605_0_out1_1;
  wire [63:0] null_out_signal_array_500605_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500605_0_proxy_out1_1;
  wire null_out_signal_array_500626_0_Sout_DataRdy_0;
  wire null_out_signal_array_500626_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_500626_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_500626_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_500626_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_500626_0_proxy_out1_1;
  wire null_out_signal_array_501949_0_Sout_DataRdy_0;
  wire null_out_signal_array_501949_0_Sout_DataRdy_1;
  wire [63:0] null_out_signal_array_501949_0_Sout_Rdata_ram_0;
  wire [63:0] null_out_signal_array_501949_0_Sout_Rdata_ram_1;
  wire [63:0] null_out_signal_array_501949_0_out1_1;
  wire [63:0] null_out_signal_array_501949_0_proxy_out1_0;
  wire [63:0] null_out_signal_array_501949_0_proxy_out1_1;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500111_0;
  wire [63:0] out_ARRAY_1D_STD_BRAM_NN_4_i0_array_501949_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0;
  wire [31:0] out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_500247_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_array_500247_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_array_500247_1;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_array_500247_1;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_array_500247_2;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_100_i0_fu_forward_kernel_500072_503445;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_105_i0_fu_forward_kernel_500072_503447;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_37_i0_fu_forward_kernel_500072_503411;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_38_i0_fu_forward_kernel_500072_503409;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_39_i0_fu_forward_kernel_500072_503407;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_40_i0_fu_forward_kernel_500072_503405;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_41_i0_fu_forward_kernel_500072_503403;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_42_i0_fu_forward_kernel_500072_503401;
  wire [31:0] out_ASSIGN_UNSIGNED_FU_43_i0_fu_forward_kernel_500072_503399;
  wire [29:0] out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_68_i0_fu_forward_kernel_500072_503415;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_69_i0_fu_forward_kernel_500072_503413;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_72_i0_fu_forward_kernel_500072_503419;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_73_i0_fu_forward_kernel_500072_503417;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_76_i0_fu_forward_kernel_500072_503425;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_77_i0_fu_forward_kernel_500072_503423;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_78_i0_fu_forward_kernel_500072_503421;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_81_i0_fu_forward_kernel_500072_503429;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_82_i0_fu_forward_kernel_500072_503427;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_92_i0_fu_forward_kernel_500072_503439;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_93_i0_fu_forward_kernel_500072_503437;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_96_i0_fu_forward_kernel_500072_503443;
  wire [8:0] out_ASSIGN_UNSIGNED_FU_97_i0_fu_forward_kernel_500072_503441;
  wire [15:0] out_BMEMORY_CTRLN_109_i0_BMEMORY_CTRLN_109_i0;
  wire [15:0] out_BMEMORY_CTRLN_109_i1_BMEMORY_CTRLN_109_i0;
  wire signed [15:0] out_IIdata_converter_FU_50_i0_fu_forward_kernel_500072_500442;
  wire signed [15:0] out_IIdata_converter_FU_52_i0_fu_forward_kernel_500072_500363;
  wire signed [15:0] out_IIdata_converter_FU_54_i0_fu_forward_kernel_500072_500401;
  wire signed [15:0] out_IIdata_converter_FU_56_i0_fu_forward_kernel_500072_500208;
  wire signed [15:0] out_IIdata_converter_FU_58_i0_fu_forward_kernel_500072_500322;
  wire [30:0] out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502411;
  wire [30:0] out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502417;
  wire [30:0] out_IUdata_converter_FU_107_i0_fu_forward_kernel_500072_502423;
  wire [30:0] out_IUdata_converter_FU_36_i0_fu_forward_kernel_500072_502055;
  wire [31:0] out_IUdata_converter_FU_59_i0_fu_forward_kernel_500072_502256;
  wire [31:0] out_IUdata_converter_FU_60_i0_fu_forward_kernel_500072_502259;
  wire [31:0] out_IUdata_converter_FU_61_i0_fu_forward_kernel_500072_502262;
  wire [31:0] out_IUdata_converter_FU_62_i0_fu_forward_kernel_500072_502265;
  wire [31:0] out_IUdata_converter_FU_63_i0_fu_forward_kernel_500072_502268;
  wire [30:0] out_IUdata_converter_FU_67_i0_fu_forward_kernel_500072_502309;
  wire [30:0] out_IUdata_converter_FU_71_i0_fu_forward_kernel_500072_502315;
  wire [30:0] out_IUdata_converter_FU_75_i0_fu_forward_kernel_500072_502321;
  wire [30:0] out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502327;
  wire [30:0] out_IUdata_converter_FU_84_i0_fu_forward_kernel_500072_502333;
  wire [30:0] out_IUdata_converter_FU_86_i0_fu_forward_kernel_500072_502339;
  wire [30:0] out_IUdata_converter_FU_91_i0_fu_forward_kernel_500072_502345;
  wire [30:0] out_IUdata_converter_FU_95_i0_fu_forward_kernel_500072_502351;
  wire [30:0] out_IUdata_converter_FU_99_i0_fu_forward_kernel_500072_502405;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  wire [31:0] out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  wire [31:0] out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1;
  wire [31:0] out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0;
  wire [31:0] out_MUX_170_reg_0_0_0_0;
  wire [31:0] out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0;
  wire [31:0] out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1;
  wire [31:0] out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0;
  wire [31:0] out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  wire [31:0] out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  wire [31:0] out_MUX_248_reg_29_0_0_0;
  wire [31:0] out_MUX_250_reg_30_0_0_0;
  wire [31:0] out_MUX_285_reg_62_0_0_0;
  wire [31:0] out_MUX_286_reg_63_0_0_0;
  wire [31:0] out_MUX_287_reg_64_0_0_0;
  wire [31:0] out_MUX_288_reg_65_0_0_0;
  wire [31:0] out_MUX_289_reg_66_0_0_0;
  wire [31:0] out_MUX_290_reg_67_0_0_0;
  wire [31:0] out_MUX_291_reg_68_0_0_0;
  wire [31:0] out_MUX_292_reg_69_0_0_0;
  wire [31:0] out_MUX_293_reg_7_0_0_0;
  wire [31:0] out_MUX_294_reg_70_0_0_0;
  wire [31:0] out_MUX_295_reg_71_0_0_0;
  wire [6:0] out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  wire [31:0] out_MUX_304_reg_8_0_0_0;
  wire [31:0] out_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0;
  wire [31:0] out_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0;
  wire [31:0] out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0;
  wire [31:0] out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1;
  wire [31:0] out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0;
  wire [31:0] out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1;
  wire [7:0] out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0;
  wire [7:0] out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0;
  wire [31:0] out_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0;
  wire [31:0] out_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0;
  wire [31:0] out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0;
  wire [31:0] out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1;
  wire [31:0] out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2;
  wire [31:0] out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0;
  wire [31:0] out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0;
  wire [31:0] out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1;
  wire [31:0] out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2;
  wire [31:0] out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0;
  wire [31:0] out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0;
  wire [31:0] out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1;
  wire [31:0] out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0;
  wire [31:0] out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1;
  wire signed [31:0] out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502408;
  wire signed [31:0] out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502414;
  wire signed [31:0] out_UIdata_converter_FU_106_i0_fu_forward_kernel_500072_502420;
  wire signed [31:0] out_UIdata_converter_FU_35_i0_fu_forward_kernel_500072_502050;
  wire signed [15:0] out_UIdata_converter_FU_49_i0_fu_forward_kernel_500072_502177;
  wire signed [15:0] out_UIdata_converter_FU_51_i0_fu_forward_kernel_500072_502196;
  wire signed [15:0] out_UIdata_converter_FU_53_i0_fu_forward_kernel_500072_502215;
  wire signed [15:0] out_UIdata_converter_FU_55_i0_fu_forward_kernel_500072_502231;
  wire signed [15:0] out_UIdata_converter_FU_57_i0_fu_forward_kernel_500072_502250;
  wire signed [31:0] out_UIdata_converter_FU_66_i0_fu_forward_kernel_500072_502306;
  wire signed [31:0] out_UIdata_converter_FU_70_i0_fu_forward_kernel_500072_502312;
  wire signed [31:0] out_UIdata_converter_FU_74_i0_fu_forward_kernel_500072_502318;
  wire signed [31:0] out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502324;
  wire signed [31:0] out_UIdata_converter_FU_83_i0_fu_forward_kernel_500072_502330;
  wire signed [31:0] out_UIdata_converter_FU_85_i0_fu_forward_kernel_500072_502336;
  wire signed [31:0] out_UIdata_converter_FU_90_i0_fu_forward_kernel_500072_502342;
  wire signed [31:0] out_UIdata_converter_FU_94_i0_fu_forward_kernel_500072_502348;
  wire signed [31:0] out_UIdata_converter_FU_98_i0_fu_forward_kernel_500072_502402;
  wire out_UUdata_converter_FU_10_i0_fu_forward_kernel_500072_500095;
  wire out_UUdata_converter_FU_19_i0_fu_forward_kernel_500072_500490;
  wire out_UUdata_converter_FU_22_i0_fu_forward_kernel_500072_500485;
  wire out_UUdata_converter_FU_44_i0_fu_forward_kernel_500072_500558;
  wire out_UUdata_converter_FU_64_i0_fu_forward_kernel_500072_501519;
  wire [31:0] out_addr_expr_FU_13_i0_fu_forward_kernel_500072_502275;
  wire [31:0] out_addr_expr_FU_14_i0_fu_forward_kernel_500072_502152;
  wire [31:0] out_addr_expr_FU_15_i0_fu_forward_kernel_500072_502112;
  wire [31:0] out_addr_expr_FU_16_i0_fu_forward_kernel_500072_502427;
  wire [31:0] out_addr_expr_FU_7_i0_fu_forward_kernel_500072_502034;
  wire signed [15:0] out_cond_expr_FU_16_16_16_16_110_i0_fu_forward_kernel_500072_500172;
  wire signed [15:0] out_cond_expr_FU_16_16_16_16_110_i1_fu_forward_kernel_500072_500312;
  wire signed [15:0] out_cond_expr_FU_16_16_16_16_110_i2_fu_forward_kernel_500072_500353;
  wire signed [15:0] out_cond_expr_FU_16_16_16_16_110_i3_fu_forward_kernel_500072_500398;
  wire signed [15:0] out_cond_expr_FU_16_16_16_16_110_i4_fu_forward_kernel_500072_500432;
  wire out_const_0;
  wire [7:0] out_const_1;
  wire [5:0] out_const_10;
  wire [8:0] out_const_11;
  wire [10:0] out_const_12;
  wire [8:0] out_const_13;
  wire [8:0] out_const_14;
  wire [3:0] out_const_15;
  wire [7:0] out_const_16;
  wire [8:0] out_const_17;
  wire [4:0] out_const_18;
  wire [2:0] out_const_19;
  wire [4:0] out_const_2;
  wire [3:0] out_const_20;
  wire [6:0] out_const_21;
  wire [7:0] out_const_22;
  wire [7:0] out_const_23;
  wire [8:0] out_const_24;
  wire [1:0] out_const_25;
  wire [2:0] out_const_26;
  wire [4:0] out_const_27;
  wire [5:0] out_const_28;
  wire [3:0] out_const_29;
  wire [5:0] out_const_3;
  wire [2:0] out_const_30;
  wire [7:0] out_const_31;
  wire [7:0] out_const_32;
  wire [3:0] out_const_33;
  wire [6:0] out_const_34;
  wire [4:0] out_const_35;
  wire [5:0] out_const_36;
  wire [6:0] out_const_37;
  wire [8:0] out_const_38;
  wire [26:0] out_const_39;
  wire [6:0] out_const_4;
  wire [27:0] out_const_40;
  wire [31:0] out_const_41;
  wire [31:0] out_const_42;
  wire [31:0] out_const_43;
  wire [31:0] out_const_44;
  wire [26:0] out_const_45;
  wire [29:0] out_const_46;
  wire [30:0] out_const_47;
  wire [30:0] out_const_48;
  wire [31:0] out_const_49;
  wire [7:0] out_const_5;
  wire [31:0] out_const_50;
  wire [31:0] out_const_51;
  wire [31:0] out_const_52;
  wire [25:0] out_const_53;
  wire [30:0] out_const_54;
  wire [29:0] out_const_55;
  wire [30:0] out_const_56;
  wire [26:0] out_const_57;
  wire [31:0] out_const_58;
  wire [31:0] out_const_59;
  wire out_const_6;
  wire [30:0] out_const_60;
  wire [13:0] out_const_61;
  wire [13:0] out_const_62;
  wire [13:0] out_const_63;
  wire [13:0] out_const_64;
  wire [13:0] out_const_65;
  wire [1:0] out_const_7;
  wire [2:0] out_const_8;
  wire [4:0] out_const_9;
  wire [31:0] out_conv_out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435_9_32;
  wire [31:0] out_conv_out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433_9_32;
  wire [31:0] out_conv_out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431_9_32;
  wire [6:0] out_conv_out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0_8_7;
  wire [6:0] out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0_8_7;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [6:0] out_conv_out_const_2_5_7;
  wire [6:0] out_conv_out_const_3_6_7;
  wire [7:0] out_conv_out_const_3_6_8;
  wire [7:0] out_conv_out_const_4_7_8;
  wire [31:0] out_conv_out_const_55_30_32;
  wire [31:0] out_conv_out_const_56_31_32;
  wire [31:0] out_conv_out_const_61_14_32;
  wire [31:0] out_conv_out_const_62_14_32;
  wire [31:0] out_conv_out_const_63_14_32;
  wire [31:0] out_conv_out_const_64_14_32;
  wire [31:0] out_conv_out_const_65_14_32;
  wire [31:0] out_conv_out_reg_81_reg_81_9_32;
  wire [31:0] out_conv_out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628_9_32;
  wire [30:0] out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15_32_31;
  wire [29:0] out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22_32_30;
  wire [31:0] out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i0_fu_forward_kernel_500072_500508;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i10_fu_forward_kernel_500072_501626;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i11_fu_forward_kernel_500072_501630;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i12_fu_forward_kernel_500072_501634;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i1_fu_forward_kernel_500072_501532;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i2_fu_forward_kernel_500072_501536;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i3_fu_forward_kernel_500072_501540;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i4_fu_forward_kernel_500072_501544;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i5_fu_forward_kernel_500072_501548;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i6_fu_forward_kernel_500072_501551;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i7_fu_forward_kernel_500072_501555;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i8_fu_forward_kernel_500072_501559;
  wire signed [31:0] out_max_expr_FU_32_0_32_111_i9_fu_forward_kernel_500072_501622;
  wire [1:0] out_multi_read_cond_FU_23_i0_fu_forward_kernel_500072_503384;
  wire out_read_cond_FU_11_i0_fu_forward_kernel_500072_500096;
  wire out_read_cond_FU_45_i0_fu_forward_kernel_500072_500559;
  wire out_read_cond_FU_65_i0_fu_forward_kernel_500072_501520;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_100_reg_100;
  wire [16:0] out_reg_101_reg_101;
  wire [31:0] out_reg_102_reg_102;
  wire [15:0] out_reg_103_reg_103;
  wire [17:0] out_reg_104_reg_104;
  wire [11:0] out_reg_105_reg_105;
  wire [14:0] out_reg_106_reg_106;
  wire [29:0] out_reg_107_reg_107;
  wire [1:0] out_reg_108_reg_108;
  wire [29:0] out_reg_109_reg_109;
  wire [25:0] out_reg_10_reg_10;
  wire [29:0] out_reg_110_reg_110;
  wire [1:0] out_reg_111_reg_111;
  wire [29:0] out_reg_112_reg_112;
  wire [29:0] out_reg_113_reg_113;
  wire [30:0] out_reg_114_reg_114;
  wire [14:0] out_reg_115_reg_115;
  wire [1:0] out_reg_116_reg_116;
  wire [30:0] out_reg_117_reg_117;
  wire [16:0] out_reg_118_reg_118;
  wire out_reg_119_reg_119;
  wire [30:0] out_reg_11_reg_11;
  wire [8:0] out_reg_120_reg_120;
  wire [8:0] out_reg_121_reg_121;
  wire [29:0] out_reg_122_reg_122;
  wire [30:0] out_reg_123_reg_123;
  wire [13:0] out_reg_124_reg_124;
  wire [30:0] out_reg_125_reg_125;
  wire [10:0] out_reg_126_reg_126;
  wire [16:0] out_reg_127_reg_127;
  wire [31:0] out_reg_128_reg_128;
  wire [31:0] out_reg_129_reg_129;
  wire [31:0] out_reg_12_reg_12;
  wire [30:0] out_reg_130_reg_130;
  wire out_reg_131_reg_131;
  wire [30:0] out_reg_132_reg_132;
  wire [31:0] out_reg_133_reg_133;
  wire [29:0] out_reg_134_reg_134;
  wire [1:0] out_reg_135_reg_135;
  wire [30:0] out_reg_136_reg_136;
  wire out_reg_137_reg_137;
  wire [30:0] out_reg_138_reg_138;
  wire out_reg_139_reg_139;
  wire [31:0] out_reg_13_reg_13;
  wire [8:0] out_reg_140_reg_140;
  wire [8:0] out_reg_141_reg_141;
  wire [30:0] out_reg_142_reg_142;
  wire out_reg_143_reg_143;
  wire [10:0] out_reg_144_reg_144;
  wire [8:0] out_reg_145_reg_145;
  wire [8:0] out_reg_146_reg_146;
  wire [8:0] out_reg_147_reg_147;
  wire [13:0] out_reg_148_reg_148;
  wire [15:0] out_reg_149_reg_149;
  wire [31:0] out_reg_14_reg_14;
  wire [8:0] out_reg_150_reg_150;
  wire [3:0] out_reg_151_reg_151;
  wire [28:0] out_reg_152_reg_152;
  wire [2:0] out_reg_153_reg_153;
  wire [31:0] out_reg_154_reg_154;
  wire [63:0] out_reg_155_reg_155;
  wire [31:0] out_reg_15_reg_15;
  wire [31:0] out_reg_16_reg_16;
  wire [25:0] out_reg_17_reg_17;
  wire [4:0] out_reg_18_reg_18;
  wire [25:0] out_reg_19_reg_19;
  wire [31:0] out_reg_1_reg_1;
  wire [4:0] out_reg_20_reg_20;
  wire [25:0] out_reg_21_reg_21;
  wire [4:0] out_reg_22_reg_22;
  wire [25:0] out_reg_23_reg_23;
  wire [4:0] out_reg_24_reg_24;
  wire [25:0] out_reg_25_reg_25;
  wire [4:0] out_reg_26_reg_26;
  wire out_reg_27_reg_27;
  wire out_reg_28_reg_28;
  wire [31:0] out_reg_29_reg_29;
  wire [31:0] out_reg_2_reg_2;
  wire [31:0] out_reg_30_reg_30;
  wire [31:0] out_reg_31_reg_31;
  wire [31:0] out_reg_32_reg_32;
  wire [31:0] out_reg_33_reg_33;
  wire [31:0] out_reg_34_reg_34;
  wire [31:0] out_reg_35_reg_35;
  wire out_reg_36_reg_36;
  wire out_reg_37_reg_37;
  wire out_reg_38_reg_38;
  wire out_reg_39_reg_39;
  wire [31:0] out_reg_3_reg_3;
  wire out_reg_40_reg_40;
  wire out_reg_41_reg_41;
  wire out_reg_42_reg_42;
  wire out_reg_43_reg_43;
  wire out_reg_44_reg_44;
  wire out_reg_45_reg_45;
  wire out_reg_46_reg_46;
  wire [25:0] out_reg_47_reg_47;
  wire [31:0] out_reg_48_reg_48;
  wire [31:0] out_reg_49_reg_49;
  wire [31:0] out_reg_4_reg_4;
  wire [31:0] out_reg_50_reg_50;
  wire [31:0] out_reg_51_reg_51;
  wire [31:0] out_reg_52_reg_52;
  wire [31:0] out_reg_53_reg_53;
  wire [31:0] out_reg_54_reg_54;
  wire [31:0] out_reg_55_reg_55;
  wire [31:0] out_reg_56_reg_56;
  wire [31:0] out_reg_57_reg_57;
  wire [31:0] out_reg_58_reg_58;
  wire [31:0] out_reg_59_reg_59;
  wire [31:0] out_reg_5_reg_5;
  wire [31:0] out_reg_60_reg_60;
  wire [31:0] out_reg_61_reg_61;
  wire [31:0] out_reg_62_reg_62;
  wire [31:0] out_reg_63_reg_63;
  wire [31:0] out_reg_64_reg_64;
  wire [31:0] out_reg_65_reg_65;
  wire [31:0] out_reg_66_reg_66;
  wire [31:0] out_reg_67_reg_67;
  wire [31:0] out_reg_68_reg_68;
  wire [31:0] out_reg_69_reg_69;
  wire [31:0] out_reg_6_reg_6;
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
  wire out_reg_80_reg_80;
  wire [8:0] out_reg_81_reg_81;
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
  wire [16:0] out_reg_95_reg_95;
  wire [31:0] out_reg_96_reg_96;
  wire [17:0] out_reg_97_reg_97;
  wire [31:0] out_reg_98_reg_98;
  wire [31:0] out_reg_99_reg_99;
  wire out_reg_9_reg_9;
  wire out_truth_and_expr_FU_1_0_1_112_i0_fu_forward_kernel_500072_502172;
  wire out_truth_and_expr_FU_1_0_1_112_i10_fu_forward_kernel_500072_502595;
  wire out_truth_and_expr_FU_1_0_1_112_i11_fu_forward_kernel_500072_502606;
  wire out_truth_and_expr_FU_1_0_1_112_i12_fu_forward_kernel_500072_502625;
  wire out_truth_and_expr_FU_1_0_1_112_i13_fu_forward_kernel_500072_502629;
  wire out_truth_and_expr_FU_1_0_1_112_i14_fu_forward_kernel_500072_502661;
  wire out_truth_and_expr_FU_1_0_1_112_i15_fu_forward_kernel_500072_502672;
  wire out_truth_and_expr_FU_1_0_1_112_i16_fu_forward_kernel_500072_502691;
  wire out_truth_and_expr_FU_1_0_1_112_i17_fu_forward_kernel_500072_502695;
  wire out_truth_and_expr_FU_1_0_1_112_i18_fu_forward_kernel_500072_502726;
  wire out_truth_and_expr_FU_1_0_1_112_i19_fu_forward_kernel_500072_502737;
  wire out_truth_and_expr_FU_1_0_1_112_i1_fu_forward_kernel_500072_502180;
  wire out_truth_and_expr_FU_1_0_1_112_i2_fu_forward_kernel_500072_502191;
  wire out_truth_and_expr_FU_1_0_1_112_i3_fu_forward_kernel_500072_502199;
  wire out_truth_and_expr_FU_1_0_1_112_i4_fu_forward_kernel_500072_502210;
  wire out_truth_and_expr_FU_1_0_1_112_i5_fu_forward_kernel_500072_502218;
  wire out_truth_and_expr_FU_1_0_1_112_i6_fu_forward_kernel_500072_502226;
  wire out_truth_and_expr_FU_1_0_1_112_i7_fu_forward_kernel_500072_502234;
  wire out_truth_and_expr_FU_1_0_1_112_i8_fu_forward_kernel_500072_502245;
  wire out_truth_and_expr_FU_1_0_1_112_i9_fu_forward_kernel_500072_502253;
  wire out_truth_and_expr_FU_1_1_1_113_i0_fu_forward_kernel_500072_503390;
  wire out_truth_not_expr_FU_1_1_114_i0_fu_forward_kernel_500072_503387;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i0_fu_forward_kernel_500072_502557;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i10_fu_forward_kernel_500072_503161;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i11_fu_forward_kernel_500072_503183;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i12_fu_forward_kernel_500072_503248;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i1_fu_forward_kernel_500072_502569;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i2_fu_forward_kernel_500072_502642;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i3_fu_forward_kernel_500072_502921;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i4_fu_forward_kernel_500072_502943;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i5_fu_forward_kernel_500072_502965;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i6_fu_forward_kernel_500072_502980;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i7_fu_forward_kernel_500072_503069;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i8_fu_forward_kernel_500072_503129;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_115_i9_fu_forward_kernel_500072_503146;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i0_fu_forward_kernel_500072_502484;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i10_fu_forward_kernel_500072_503319;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i1_fu_forward_kernel_500072_502584;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i2_fu_forward_kernel_500072_502657;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i3_fu_forward_kernel_500072_502722;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i4_fu_forward_kernel_500072_502775;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i5_fu_forward_kernel_500072_502788;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i6_fu_forward_kernel_500072_503010;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i7_fu_forward_kernel_500072_503233;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i8_fu_forward_kernel_500072_503278;
  wire [3:0] out_ui_bit_and_expr_FU_8_0_8_116_i9_fu_forward_kernel_500072_503306;
  wire [6:0] out_ui_bit_and_expr_FU_8_0_8_117_i0_fu_forward_kernel_500072_502526;
  wire [6:0] out_ui_bit_and_expr_FU_8_0_8_117_i1_fu_forward_kernel_500072_503195;
  wire [6:0] out_ui_bit_and_expr_FU_8_0_8_117_i2_fu_forward_kernel_500072_503263;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i0_fu_forward_kernel_500072_502542;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i1_fu_forward_kernel_500072_502707;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i2_fu_forward_kernel_500072_502848;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i3_fu_forward_kernel_500072_502870;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i4_fu_forward_kernel_500072_503047;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_118_i5_fu_forward_kernel_500072_503085;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i0_fu_forward_kernel_500072_502621;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i1_fu_forward_kernel_500072_502687;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i2_fu_forward_kernel_500072_502750;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i3_fu_forward_kernel_500072_502762;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i4_fu_forward_kernel_500072_502800;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i5_fu_forward_kernel_500072_502813;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i6_fu_forward_kernel_500072_502995;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i7_fu_forward_kernel_500072_503025;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i8_fu_forward_kernel_500072_503207;
  wire [4:0] out_ui_bit_and_expr_FU_8_0_8_119_i9_fu_forward_kernel_500072_503220;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_120_i0_fu_forward_kernel_500072_502826;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_121_i0_fu_forward_kernel_500072_502888;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_121_i1_fu_forward_kernel_500072_503107;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_121_i2_fu_forward_kernel_500072_503293;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_122_i0_fu_forward_kernel_500072_500132;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i1_fu_forward_kernel_500072_501539;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i2_fu_forward_kernel_500072_501543;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i3_fu_forward_kernel_500072_501595;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i4_fu_forward_kernel_500072_501633;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i5_fu_forward_kernel_500072_501649;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i6_fu_forward_kernel_500072_501652;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_122_i7_fu_forward_kernel_500072_501654;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i0_fu_forward_kernel_500072_500138;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i10_fu_forward_kernel_500072_501620;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i2_fu_forward_kernel_500072_500193;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_123_i3_fu_forward_kernel_500072_500425;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i4_fu_forward_kernel_500072_501579;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i5_fu_forward_kernel_500072_501583;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i6_fu_forward_kernel_500072_501589;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i7_fu_forward_kernel_500072_501604;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i8_fu_forward_kernel_500072_501614;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_123_i9_fu_forward_kernel_500072_501616;
  wire [30:0] out_ui_bit_ior_concat_expr_FU_124_i0_fu_forward_kernel_500072_500232;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i10_fu_forward_kernel_500072_501596;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i11_fu_forward_kernel_500072_501625;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i12_fu_forward_kernel_500072_501629;
  wire [30:0] out_ui_bit_ior_concat_expr_FU_124_i1_fu_forward_kernel_500072_500336;
  wire [30:0] out_ui_bit_ior_concat_expr_FU_124_i2_fu_forward_kernel_500072_500377;
  wire [30:0] out_ui_bit_ior_concat_expr_FU_124_i3_fu_forward_kernel_500072_500415;
  wire [30:0] out_ui_bit_ior_concat_expr_FU_124_i4_fu_forward_kernel_500072_500456;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i5_fu_forward_kernel_500072_501531;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i6_fu_forward_kernel_500072_501535;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i7_fu_forward_kernel_500072_501547;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i8_fu_forward_kernel_500072_501554;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_124_i9_fu_forward_kernel_500072_501593;
  wire [29:0] out_ui_bit_ior_concat_expr_FU_125_i0_fu_forward_kernel_500072_500346;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_125_i1_fu_forward_kernel_500072_501567;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_125_i2_fu_forward_kernel_500072_501569;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_125_i3_fu_forward_kernel_500072_501581;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_125_i4_fu_forward_kernel_500072_501602;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_125_i5_fu_forward_kernel_500072_502159;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_126_i0_fu_forward_kernel_500072_500507;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_126_i1_fu_forward_kernel_500072_501621;
  wire [18:0] out_ui_bit_ior_concat_expr_FU_126_i2_fu_forward_kernel_500072_501641;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_127_i0_fu_forward_kernel_500072_501558;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_128_i0_fu_forward_kernel_500072_501612;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_128_i1_fu_forward_kernel_500072_501651;
  wire [12:0] out_ui_bit_ior_concat_expr_FU_129_i0_fu_forward_kernel_500072_502367;
  wire [11:0] out_ui_bit_ior_concat_expr_FU_130_i0_fu_forward_kernel_500072_502388;
  wire [10:0] out_ui_bit_ior_concat_expr_FU_131_i0_fu_forward_kernel_500072_502394;
  wire [10:0] out_ui_bit_ior_concat_expr_FU_131_i1_fu_forward_kernel_500072_502434;
  wire [30:0] out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_forward_kernel_500072_500139;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_132_i1_fu_forward_kernel_500072_500522;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_forward_kernel_500072_500527;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_134_i0_fu_forward_kernel_500072_500532;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_135_i0_fu_forward_kernel_500072_500537;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_136_i0_fu_forward_kernel_500072_500542;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_137_i0_fu_forward_kernel_500072_500547;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_138_i0_fu_forward_kernel_500072_500552;
  wire [31:0] out_ui_bit_ior_expr_FU_32_32_32_139_i0_fu_forward_kernel_500072_500185;
  wire [31:0] out_ui_bit_ior_expr_FU_32_32_32_139_i1_fu_forward_kernel_500072_500319;
  wire [31:0] out_ui_bit_ior_expr_FU_32_32_32_139_i2_fu_forward_kernel_500072_500360;
  wire [31:0] out_ui_bit_ior_expr_FU_32_32_32_139_i3_fu_forward_kernel_500072_500439;
  wire [30:0] out_ui_cond_expr_FU_32_32_32_32_140_i0_fu_forward_kernel_500072_500229;
  wire [29:0] out_ui_cond_expr_FU_32_32_32_32_140_i1_fu_forward_kernel_500072_500333;
  wire [30:0] out_ui_cond_expr_FU_32_32_32_32_140_i2_fu_forward_kernel_500072_500374;
  wire [29:0] out_ui_cond_expr_FU_32_32_32_32_140_i3_fu_forward_kernel_500072_500412;
  wire [29:0] out_ui_cond_expr_FU_32_32_32_32_140_i4_fu_forward_kernel_500072_500453;
  wire out_ui_eq_expr_FU_32_0_32_141_i0_fu_forward_kernel_500072_502041;
  wire out_ui_eq_expr_FU_32_0_32_141_i1_fu_forward_kernel_500072_502044;
  wire out_ui_eq_expr_FU_32_0_32_142_i0_fu_forward_kernel_500072_502104;
  wire out_ui_eq_expr_FU_32_0_32_143_i0_fu_forward_kernel_500072_502270;
  wire [13:0] out_ui_lshift_expr_FU_16_0_16_144_i0_fu_forward_kernel_500072_501592;
  wire [12:0] out_ui_lshift_expr_FU_16_0_16_145_i0_fu_forward_kernel_500072_501594;
  wire [12:0] out_ui_lshift_expr_FU_16_0_16_145_i1_fu_forward_kernel_500072_501648;
  wire [11:0] out_ui_lshift_expr_FU_16_0_16_146_i0_fu_forward_kernel_500072_502355;
  wire [11:0] out_ui_lshift_expr_FU_16_0_16_146_i1_fu_forward_kernel_500072_502364;
  wire [11:0] out_ui_lshift_expr_FU_16_0_16_146_i2_fu_forward_kernel_500072_502376;
  wire [12:0] out_ui_lshift_expr_FU_16_0_16_146_i3_fu_forward_kernel_500072_502885;
  wire [14:0] out_ui_lshift_expr_FU_16_0_16_147_i0_fu_forward_kernel_500072_502370;
  wire [10:0] out_ui_lshift_expr_FU_16_0_16_147_i1_fu_forward_kernel_500072_502385;
  wire [11:0] out_ui_lshift_expr_FU_16_0_16_147_i2_fu_forward_kernel_500072_503082;
  wire [9:0] out_ui_lshift_expr_FU_16_0_16_148_i0_fu_forward_kernel_500072_502391;
  wire [11:0] out_ui_lshift_expr_FU_16_0_16_148_i1_fu_forward_kernel_500072_502397;
  wire [9:0] out_ui_lshift_expr_FU_16_0_16_148_i2_fu_forward_kernel_500072_502431;
  wire [10:0] out_ui_lshift_expr_FU_16_0_16_148_i3_fu_forward_kernel_500072_503142;
  wire [10:0] out_ui_lshift_expr_FU_16_0_16_148_i4_fu_forward_kernel_500072_503245;
  wire [13:0] out_ui_lshift_expr_FU_16_0_16_149_i0_fu_forward_kernel_500072_502442;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_150_i1_fu_forward_kernel_500072_500201;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_151_i0_fu_forward_kernel_500072_500236;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_152_i0_fu_forward_kernel_500072_500474;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i0_fu_forward_kernel_500072_502037;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i10_fu_forward_kernel_500072_502102;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i11_fu_forward_kernel_500072_502156;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i12_fu_forward_kernel_500072_502164;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i13_fu_forward_kernel_500072_502185;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i14_fu_forward_kernel_500072_502204;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i15_fu_forward_kernel_500072_502223;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i16_fu_forward_kernel_500072_502239;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i17_fu_forward_kernel_500072_502361;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i18_fu_forward_kernel_500072_502539;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_154_i19_fu_forward_kernel_500072_502704;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i1_fu_forward_kernel_500072_502047;
  wire [16:0] out_ui_lshift_expr_FU_32_0_32_154_i20_fu_forward_kernel_500072_502834;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i21_fu_forward_kernel_500072_502845;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i22_fu_forward_kernel_500072_502856;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i23_fu_forward_kernel_500072_502867;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i24_fu_forward_kernel_500072_502900;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i25_fu_forward_kernel_500072_502940;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i26_fu_forward_kernel_500072_503033;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i27_fu_forward_kernel_500072_503044;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i2_fu_forward_kernel_500072_502062;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i3_fu_forward_kernel_500072_502067;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i4_fu_forward_kernel_500072_502072;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i5_fu_forward_kernel_500072_502077;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i6_fu_forward_kernel_500072_502082;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i7_fu_forward_kernel_500072_502087;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i8_fu_forward_kernel_500072_502092;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_154_i9_fu_forward_kernel_500072_502097;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i0_fu_forward_kernel_500072_502174;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_155_i10_fu_forward_kernel_500072_502639;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_155_i11_fu_forward_kernel_500072_502669;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_155_i12_fu_forward_kernel_500072_502734;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i13_fu_forward_kernel_500072_502907;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i14_fu_forward_kernel_500072_502918;
  wire [16:0] out_ui_lshift_expr_FU_32_0_32_155_i15_fu_forward_kernel_500072_502929;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i16_fu_forward_kernel_500072_502951;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i17_fu_forward_kernel_500072_502962;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i18_fu_forward_kernel_500072_502977;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i19_fu_forward_kernel_500072_503055;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i1_fu_forward_kernel_500072_502193;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i20_fu_forward_kernel_500072_503066;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i21_fu_forward_kernel_500072_503115;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i22_fu_forward_kernel_500072_503126;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i23_fu_forward_kernel_500072_503158;
  wire [17:0] out_ui_lshift_expr_FU_32_0_32_155_i24_fu_forward_kernel_500072_503169;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i25_fu_forward_kernel_500072_503180;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i2_fu_forward_kernel_500072_502212;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i3_fu_forward_kernel_500072_502228;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i4_fu_forward_kernel_500072_502247;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i6_fu_forward_kernel_500072_502503;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i7_fu_forward_kernel_500072_502554;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_155_i8_fu_forward_kernel_500072_502566;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_155_i9_fu_forward_kernel_500072_502603;
  wire [17:0] out_ui_lshift_expr_FU_32_0_32_156_i0_fu_forward_kernel_500072_502438;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_156_i1_fu_forward_kernel_500072_502522;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_156_i2_fu_forward_kernel_500072_503192;
  wire [18:0] out_ui_lshift_expr_FU_32_0_32_156_i3_fu_forward_kernel_500072_503260;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_157_i0_fu_forward_kernel_500072_502448;
  wire [16:0] out_ui_lshift_expr_FU_32_0_32_157_i1_fu_forward_kernel_500072_503093;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_157_i2_fu_forward_kernel_500072_503104;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_157_i3_fu_forward_kernel_500072_503290;
  wire [29:0] out_ui_lshift_expr_FU_32_0_32_158_i0_fu_forward_kernel_500072_502479;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i1_fu_forward_kernel_500072_502772;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i2_fu_forward_kernel_500072_502785;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i3_fu_forward_kernel_500072_503007;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i4_fu_forward_kernel_500072_503230;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i5_fu_forward_kernel_500072_503275;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i6_fu_forward_kernel_500072_503303;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_158_i7_fu_forward_kernel_500072_503316;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_159_i0_fu_forward_kernel_500072_502581;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i10_fu_forward_kernel_500072_503022;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i11_fu_forward_kernel_500072_503204;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i12_fu_forward_kernel_500072_503217;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_159_i1_fu_forward_kernel_500072_502618;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_159_i2_fu_forward_kernel_500072_502654;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_159_i3_fu_forward_kernel_500072_502684;
  wire [30:0] out_ui_lshift_expr_FU_32_0_32_159_i4_fu_forward_kernel_500072_502719;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i5_fu_forward_kernel_500072_502747;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i6_fu_forward_kernel_500072_502759;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i7_fu_forward_kernel_500072_502797;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i8_fu_forward_kernel_500072_502810;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_159_i9_fu_forward_kernel_500072_502992;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_160_i0_fu_forward_kernel_500072_502823;
  wire [4:0] out_ui_lshift_expr_FU_8_0_8_161_i0_fu_forward_kernel_500072_503327;
  wire [4:0] out_ui_lshift_expr_FU_8_0_8_161_i1_fu_forward_kernel_500072_503338;
  wire [4:0] out_ui_lshift_expr_FU_8_0_8_161_i2_fu_forward_kernel_500072_503349;
  wire [1:0] out_ui_lshift_expr_FU_8_0_8_161_i3_fu_forward_kernel_500072_503362;
  wire out_ui_lt_expr_FU_32_0_32_162_i0_fu_forward_kernel_500072_502166;
  wire out_ui_lt_expr_FU_32_0_32_162_i1_fu_forward_kernel_500072_502187;
  wire out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206;
  wire out_ui_lt_expr_FU_32_0_32_162_i3_fu_forward_kernel_500072_502241;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i0_fu_forward_kernel_500072_500510;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i11_fu_forward_kernel_500072_501632;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i12_fu_forward_kernel_500072_501636;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i5_fu_forward_kernel_500072_501550;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561;
  wire [8:0] out_ui_min_expr_FU_32_0_32_163_i9_fu_forward_kernel_500072_501624;
  wire [29:0] out_ui_minus_expr_FU_16_16_16_164_i0_fu_forward_kernel_500072_502358;
  wire [31:0] out_ui_minus_expr_FU_16_16_16_164_i1_fu_forward_kernel_500072_502379;
  wire [28:0] out_ui_minus_expr_FU_16_16_16_164_i2_fu_forward_kernel_500072_502445;
  wire [27:0] out_ui_minus_expr_FU_16_16_16_164_i3_fu_forward_kernel_500072_503272;
  wire [26:0] out_ui_minus_expr_FU_32_32_32_165_i0_fu_forward_kernel_500072_502989;
  wire [27:0] out_ui_minus_expr_FU_32_32_32_165_i1_fu_forward_kernel_500072_503004;
  wire [14:0] out_ui_mult_expr_FU_16_16_16_0_166_i0_fu_forward_kernel_500072_501566;
  wire [17:0] out_ui_mult_expr_FU_16_16_16_0_166_i10_fu_forward_kernel_500072_501638;
  wire [17:0] out_ui_mult_expr_FU_16_16_16_0_166_i11_fu_forward_kernel_500072_501644;
  wire [16:0] out_ui_mult_expr_FU_16_16_16_0_166_i1_fu_forward_kernel_500072_501570;
  wire [17:0] out_ui_mult_expr_FU_16_16_16_0_166_i2_fu_forward_kernel_500072_501576;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_166_i3_fu_forward_kernel_500072_501580;
  wire [17:0] out_ui_mult_expr_FU_16_16_16_0_166_i4_fu_forward_kernel_500072_501588;
  wire [16:0] out_ui_mult_expr_FU_16_16_16_0_166_i5_fu_forward_kernel_500072_501597;
  wire [15:0] out_ui_mult_expr_FU_16_16_16_0_166_i6_fu_forward_kernel_500072_501607;
  wire [13:0] out_ui_mult_expr_FU_16_16_16_0_166_i7_fu_forward_kernel_500072_501611;
  wire [17:0] out_ui_mult_expr_FU_16_16_16_0_166_i8_fu_forward_kernel_500072_501617;
  wire [16:0] out_ui_mult_expr_FU_16_16_16_0_166_i9_fu_forward_kernel_500072_501619;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i0_fu_forward_kernel_500072_500348;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i10_fu_forward_kernel_500072_501590;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i11_fu_forward_kernel_500072_501605;
  wire [30:0] out_ui_mult_expr_FU_32_32_32_0_167_i12_fu_forward_kernel_500072_501613;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i13_fu_forward_kernel_500072_501639;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i14_fu_forward_kernel_500072_501646;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i16_fu_forward_kernel_500072_500535;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i17_fu_forward_kernel_500072_500540;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i18_fu_forward_kernel_500072_500545;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i19_fu_forward_kernel_500072_500550;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i1_fu_forward_kernel_500072_500427;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i20_fu_forward_kernel_500072_500555;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i21_ui_mult_expr_FU_32_32_32_0_167_i21;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i2_fu_forward_kernel_500072_501562;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i3_fu_forward_kernel_500072_501563;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i4_fu_forward_kernel_500072_501564;
  wire [29:0] out_ui_mult_expr_FU_32_32_32_0_167_i5_fu_forward_kernel_500072_501568;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i6_fu_forward_kernel_500072_501574;
  wire [30:0] out_ui_mult_expr_FU_32_32_32_0_167_i7_fu_forward_kernel_500072_501578;
  wire [30:0] out_ui_mult_expr_FU_32_32_32_0_167_i8_fu_forward_kernel_500072_501582;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_167_i9_fu_forward_kernel_500072_501584;
  wire out_ui_ne_expr_FU_32_0_32_168_i0_fu_forward_kernel_500072_502029;
  wire [31:0] out_ui_negate_expr_FU_16_16_169_i0_fu_forward_kernel_500072_501572;
  wire [31:0] out_ui_negate_expr_FU_32_32_170_i0_fu_forward_kernel_500072_501586;
  wire [30:0] out_ui_plus_expr_FU_0_32_32_171_i0_fu_forward_kernel_500072_502563;
  wire [9:0] out_ui_plus_expr_FU_16_16_16_172_i0_fu_forward_kernel_500072_502881;
  wire [9:0] out_ui_plus_expr_FU_16_16_16_172_i1_fu_forward_kernel_500072_503079;
  wire [9:0] out_ui_plus_expr_FU_16_16_16_172_i2_fu_forward_kernel_500072_503139;
  wire [9:0] out_ui_plus_expr_FU_16_16_16_172_i3_fu_forward_kernel_500072_503242;
  wire [11:0] out_ui_plus_expr_FU_16_16_16_172_i4_fu_forward_kernel_500072_503257;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i0_fu_forward_kernel_500072_500094;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i1_fu_forward_kernel_500072_500199;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i2_fu_forward_kernel_500072_500206;
  wire [29:0] out_ui_plus_expr_FU_32_0_32_173_i3_fu_forward_kernel_500072_500387;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i4_fu_forward_kernel_500072_500469;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i5_fu_forward_kernel_500072_500513;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_173_i6_fu_forward_kernel_500072_500557;
  wire [29:0] out_ui_plus_expr_FU_32_0_32_174_i0_fu_forward_kernel_500072_500301;
  wire [30:0] out_ui_plus_expr_FU_32_0_32_175_i0_fu_forward_kernel_500072_502492;
  wire [30:0] out_ui_plus_expr_FU_32_0_32_176_i0_fu_forward_kernel_500072_502500;
  wire [28:0] out_ui_plus_expr_FU_32_0_32_176_i1_fu_forward_kernel_500072_502636;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_176_i2_fu_forward_kernel_500072_502701;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_176_i3_fu_forward_kernel_500072_502756;
  wire [24:0] out_ui_plus_expr_FU_32_0_32_177_i0_fu_forward_kernel_500072_502519;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_178_i0_fu_forward_kernel_500072_502744;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_179_i0_fu_forward_kernel_500072_502769;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_180_i0_fu_forward_kernel_500072_502782;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_181_i0_fu_forward_kernel_500072_502794;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_181_i1_fu_forward_kernel_500072_503201;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_182_i0_fu_forward_kernel_500072_502807;
  wire [25:0] out_ui_plus_expr_FU_32_0_32_183_i0_fu_forward_kernel_500072_502820;
  wire [24:0] out_ui_plus_expr_FU_32_0_32_184_i0_fu_forward_kernel_500072_503189;
  wire [26:0] out_ui_plus_expr_FU_32_0_32_185_i0_fu_forward_kernel_500072_503214;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_186_i0_fu_forward_kernel_500072_503227;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_187_i0_fu_forward_kernel_500072_503300;
  wire [27:0] out_ui_plus_expr_FU_32_0_32_188_i0_fu_forward_kernel_500072_503313;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i0_fu_forward_kernel_500072_500150;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i10_fu_forward_kernel_500072_501575;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i11_fu_forward_kernel_500072_501587;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i12_fu_forward_kernel_500072_501606;
  wire [19:0] out_ui_plus_expr_FU_32_32_32_189_i13_fu_forward_kernel_500072_501645;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i14_fu_forward_kernel_500072_502475;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i15_fu_forward_kernel_500072_502536;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i16_fu_forward_kernel_500072_502551;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i17_fu_forward_kernel_500072_502578;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i18_fu_forward_kernel_500072_502615;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i19_fu_forward_kernel_500072_502651;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i1_fu_forward_kernel_500072_500521;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i20_fu_forward_kernel_500072_502681;
  wire [25:0] out_ui_plus_expr_FU_32_32_32_189_i21_fu_forward_kernel_500072_502716;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i22_fu_forward_kernel_500072_502842;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i23_fu_forward_kernel_500072_502864;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i24_fu_forward_kernel_500072_502897;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i25_fu_forward_kernel_500072_502915;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i26_fu_forward_kernel_500072_502937;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i27_fu_forward_kernel_500072_502959;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i28_fu_forward_kernel_500072_502974;
  wire [26:0] out_ui_plus_expr_FU_32_32_32_189_i29_fu_forward_kernel_500072_503019;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i2_fu_forward_kernel_500072_500526;
  wire [29:0] out_ui_plus_expr_FU_32_32_32_189_i30_fu_forward_kernel_500072_503041;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i31_fu_forward_kernel_500072_503063;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_189_i32_fu_forward_kernel_500072_503101;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i33_fu_forward_kernel_500072_503123;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i34_fu_forward_kernel_500072_503155;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_189_i35_fu_forward_kernel_500072_503177;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_189_i36_fu_forward_kernel_500072_503287;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i3_fu_forward_kernel_500072_500531;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i4_fu_forward_kernel_500072_500536;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i5_fu_forward_kernel_500072_500541;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i6_fu_forward_kernel_500072_500546;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i7_fu_forward_kernel_500072_500551;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i8_fu_forward_kernel_500072_500556;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_189_i9_fu_forward_kernel_500072_501571;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_0_32_190_i0_fu_forward_kernel_500072_501655;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i0_fu_forward_kernel_500072_500092;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i10_fu_forward_kernel_500072_500449;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i11_fu_forward_kernel_500072_500461;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i12_fu_forward_kernel_500072_500505;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i13_fu_forward_kernel_500072_500511;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i14_fu_forward_kernel_500072_500515;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i15_fu_forward_kernel_500072_500518;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i16_fu_forward_kernel_500072_500523;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i17_fu_forward_kernel_500072_500528;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i18_fu_forward_kernel_500072_500533;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i19_fu_forward_kernel_500072_500538;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i1_fu_forward_kernel_500072_500133;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i20_fu_forward_kernel_500072_500543;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i21_fu_forward_kernel_500072_500548;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i22_fu_forward_kernel_500072_500553;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i2_fu_forward_kernel_500072_500222;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i3_fu_forward_kernel_500072_500243;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i4_fu_forward_kernel_500072_500329;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i5_fu_forward_kernel_500072_500341;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i6_fu_forward_kernel_500072_500370;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i7_fu_forward_kernel_500072_500382;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i8_fu_forward_kernel_500072_500408;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_191_i9_fu_forward_kernel_500072_500420;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_192_i0_fu_forward_kernel_500072_502874;
  wire [5:0] out_ui_rshift_expr_FU_16_0_16_192_i1_fu_forward_kernel_500072_502878;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_193_i0_fu_forward_kernel_500072_502987;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_194_i0_fu_forward_kernel_500072_503002;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_194_i1_fu_forward_kernel_500072_503270;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_195_i0_fu_forward_kernel_500072_503073;
  wire [6:0] out_ui_rshift_expr_FU_16_0_16_195_i1_fu_forward_kernel_500072_503076;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_196_i0_fu_forward_kernel_500072_503133;
  wire [7:0] out_ui_rshift_expr_FU_16_0_16_196_i1_fu_forward_kernel_500072_503136;
  wire [10:0] out_ui_rshift_expr_FU_16_0_16_196_i2_fu_forward_kernel_500072_503150;
  wire [8:0] out_ui_rshift_expr_FU_16_0_16_196_i3_fu_forward_kernel_500072_503237;
  wire [7:0] out_ui_rshift_expr_FU_16_0_16_196_i4_fu_forward_kernel_500072_503240;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i0_fu_forward_kernel_500072_500509;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i10_fu_forward_kernel_500072_501627;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i11_fu_forward_kernel_500072_501631;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i12_fu_forward_kernel_500072_501635;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i1_fu_forward_kernel_500072_501533;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i2_fu_forward_kernel_500072_501537;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i3_fu_forward_kernel_500072_501541;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i4_fu_forward_kernel_500072_501545;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i5_fu_forward_kernel_500072_501549;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i6_fu_forward_kernel_500072_501552;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i7_fu_forward_kernel_500072_501556;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i8_fu_forward_kernel_500072_501560;
  wire [21:0] out_ui_rshift_expr_FU_32_0_32_197_i9_fu_forward_kernel_500072_501623;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_198_i0_fu_forward_kernel_500072_502468;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_198_i1_fu_forward_kernel_500072_502472;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i2_fu_forward_kernel_500072_502766;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i3_fu_forward_kernel_500072_502779;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i4_fu_forward_kernel_500072_502999;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i5_fu_forward_kernel_500072_503224;
  wire [15:0] out_ui_rshift_expr_FU_32_0_32_198_i6_fu_forward_kernel_500072_503267;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i7_fu_forward_kernel_500072_503297;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_198_i8_fu_forward_kernel_500072_503310;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i0_fu_forward_kernel_500072_502489;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i10_fu_forward_kernel_500072_502954;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i11_fu_forward_kernel_500072_502957;
  wire [16:0] out_ui_rshift_expr_FU_32_0_32_199_i12_fu_forward_kernel_500072_502969;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i13_fu_forward_kernel_500072_502972;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i14_fu_forward_kernel_500072_503058;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i15_fu_forward_kernel_500072_503061;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i16_fu_forward_kernel_500072_503118;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i17_fu_forward_kernel_500072_503121;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i18_fu_forward_kernel_500072_503153;
  wire [16:0] out_ui_rshift_expr_FU_32_0_32_199_i19_fu_forward_kernel_500072_503172;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i1_fu_forward_kernel_500072_502546;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i20_fu_forward_kernel_500072_503175;
  wire [3:0] out_ui_rshift_expr_FU_32_0_32_199_i21_fu_forward_kernel_500072_503323;
  wire [3:0] out_ui_rshift_expr_FU_32_0_32_199_i22_fu_forward_kernel_500072_503334;
  wire [3:0] out_ui_rshift_expr_FU_32_0_32_199_i23_fu_forward_kernel_500072_503345;
  wire [0:0] out_ui_rshift_expr_FU_32_0_32_199_i24_fu_forward_kernel_500072_503358;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i2_fu_forward_kernel_500072_502549;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i3_fu_forward_kernel_500072_502561;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_199_i4_fu_forward_kernel_500072_502599;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_199_i5_fu_forward_kernel_500072_502633;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_199_i6_fu_forward_kernel_500072_502665;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_199_i7_fu_forward_kernel_500072_502730;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i8_fu_forward_kernel_500072_502910;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_199_i9_fu_forward_kernel_500072_502913;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502515;
  wire [24:0] out_ui_rshift_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_503187;
  wire [10:0] out_ui_rshift_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_503252;
  wire [10:0] out_ui_rshift_expr_FU_32_0_32_200_i3_fu_forward_kernel_500072_503255;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_502531;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i10_fu_forward_kernel_500072_502935;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i11_fu_forward_kernel_500072_503036;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i12_fu_forward_kernel_500072_503039;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_502534;
  wire [27:0] out_ui_rshift_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_502699;
  wire [14:0] out_ui_rshift_expr_FU_32_0_32_201_i3_fu_forward_kernel_500072_502837;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i4_fu_forward_kernel_500072_502840;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i5_fu_forward_kernel_500072_502859;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i6_fu_forward_kernel_500072_502862;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i7_fu_forward_kernel_500072_502892;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_201_i8_fu_forward_kernel_500072_502895;
  wire [14:0] out_ui_rshift_expr_FU_32_0_32_201_i9_fu_forward_kernel_500072_502932;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i0_fu_forward_kernel_500072_502573;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i10_fu_forward_kernel_500072_502984;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i11_fu_forward_kernel_500072_503017;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i12_fu_forward_kernel_500072_503199;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i13_fu_forward_kernel_500072_503211;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i1_fu_forward_kernel_500072_502576;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i2_fu_forward_kernel_500072_502610;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i3_fu_forward_kernel_500072_502646;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i4_fu_forward_kernel_500072_502676;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_202_i5_fu_forward_kernel_500072_502711;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i6_fu_forward_kernel_500072_502741;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i7_fu_forward_kernel_500072_502754;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i8_fu_forward_kernel_500072_502792;
  wire [26:0] out_ui_rshift_expr_FU_32_0_32_202_i9_fu_forward_kernel_500072_502804;
  wire [25:0] out_ui_rshift_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502818;
  wire [13:0] out_ui_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_503096;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_503099;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_503282;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_204_i3_fu_forward_kernel_500072_503285;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i0_fu_forward_kernel_500072_500154;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i1_fu_forward_kernel_500072_500158;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i2_fu_forward_kernel_500072_501585;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i3_fu_forward_kernel_500072_501598;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i4_fu_forward_kernel_500072_501608;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i5_fu_forward_kernel_500072_501618;
  wire [31:0] out_ui_ternary_plus_expr_FU_32_32_32_32_205_i6_fu_forward_kernel_500072_501647;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [7:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  wire [63:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6;
  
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
    .BITSIZE_M_Rdata_ram(64),
    .PORTSIZE_M_Rdata_ram(2),
    .BITSIZE_Min_Wdata_ram(64),
    .PORTSIZE_Min_Wdata_ram(2),
    .BITSIZE_Mout_Wdata_ram(64),
    .PORTSIZE_Mout_Wdata_ram(2),
    .BITSIZE_Min_data_ram_size(7),
    .PORTSIZE_Min_data_ram_size(2),
    .BITSIZE_Mout_data_ram_size(7),
    .PORTSIZE_Mout_data_ram_size(2)) BMEMORY_CTRLN_109_i0 (.out1({out_BMEMORY_CTRLN_109_i1_BMEMORY_CTRLN_109_i0,
      out_BMEMORY_CTRLN_109_i0_BMEMORY_CTRLN_109_i0}),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .in1({out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6,
      64'b0000000000000000000000000000000000000000000000000000000000000000}),
    .in2({out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1,
      out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1}),
    .in3({out_conv_out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0_8_7,
      out_conv_out_const_3_6_7}),
    .in4({out_const_6,
      out_const_6}),
    .sel_LOAD({fuselector_BMEMORY_CTRLN_109_i1_LOAD,
      fuselector_BMEMORY_CTRLN_109_i0_LOAD}),
    .sel_STORE({fuselector_BMEMORY_CTRLN_109_i1_STORE,
      fuselector_BMEMORY_CTRLN_109_i0_STORE}),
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
    .in2(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 (.out1(out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .sel(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .in1(out_reg_78_reg_78),
    .in2(out_reg_76_reg_76));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1 (.out1(out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1),
    .sel(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1),
    .in1(out_reg_74_reg_74),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_191_i15_fu_forward_kernel_500072_500518));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0 (.out1(out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0),
    .sel(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0),
    .in1(out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .in2(out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_170_reg_0_0_0_0 (.out1(out_MUX_170_reg_0_0_0_0),
    .sel(selector_MUX_170_reg_0_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i0_fu_forward_kernel_500072_500094),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0 (.out1(out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0),
    .sel(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0),
    .in1(out_reg_79_reg_79),
    .in2(out_reg_77_reg_77));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1 (.out1(out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1),
    .sel(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1),
    .in1(out_reg_75_reg_75),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_191_i16_fu_forward_kernel_500072_500523));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0 (.out1(out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0),
    .sel(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0),
    .in1(out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0),
    .in2(out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 (.out1(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .sel(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .in1(out_reg_12_reg_12),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_191_i0_fu_forward_kernel_500072_500092));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 (.out1(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .sel(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i12_fu_forward_kernel_500072_500505),
    .in2(out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_248_reg_29_0_0_0 (.out1(out_MUX_248_reg_29_0_0_0),
    .sel(selector_MUX_248_reg_29_0_0_0),
    .in1(out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500111_0),
    .in2(out_ui_plus_expr_FU_32_32_32_189_i0_fu_forward_kernel_500072_500150));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_250_reg_30_0_0_0 (.out1(out_MUX_250_reg_30_0_0_0),
    .sel(selector_MUX_250_reg_30_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i1_fu_forward_kernel_500072_500199),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_285_reg_62_0_0_0 (.out1(out_MUX_285_reg_62_0_0_0),
    .sel(selector_MUX_285_reg_62_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i5_fu_forward_kernel_500072_500513),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_286_reg_63_0_0_0 (.out1(out_MUX_286_reg_63_0_0_0),
    .sel(selector_MUX_286_reg_63_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i8_fu_forward_kernel_500072_500556),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_287_reg_64_0_0_0 (.out1(out_MUX_287_reg_64_0_0_0),
    .sel(selector_MUX_287_reg_64_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i7_fu_forward_kernel_500072_500551),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_288_reg_65_0_0_0 (.out1(out_MUX_288_reg_65_0_0_0),
    .sel(selector_MUX_288_reg_65_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i6_fu_forward_kernel_500072_500546),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_289_reg_66_0_0_0 (.out1(out_MUX_289_reg_66_0_0_0),
    .sel(selector_MUX_289_reg_66_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i5_fu_forward_kernel_500072_500541),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_290_reg_67_0_0_0 (.out1(out_MUX_290_reg_67_0_0_0),
    .sel(selector_MUX_290_reg_67_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i4_fu_forward_kernel_500072_500536),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_291_reg_68_0_0_0 (.out1(out_MUX_291_reg_68_0_0_0),
    .sel(selector_MUX_291_reg_68_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i3_fu_forward_kernel_500072_500531),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_292_reg_69_0_0_0 (.out1(out_MUX_292_reg_69_0_0_0),
    .sel(selector_MUX_292_reg_69_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i2_fu_forward_kernel_500072_500526),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_293_reg_7_0_0_0 (.out1(out_MUX_293_reg_7_0_0_0),
    .sel(selector_MUX_293_reg_7_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i2_fu_forward_kernel_500072_500206),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_294_reg_70_0_0_0 (.out1(out_MUX_294_reg_70_0_0_0),
    .sel(selector_MUX_294_reg_70_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i1_fu_forward_kernel_500072_500521),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_295_reg_71_0_0_0 (.out1(out_MUX_295_reg_71_0_0_0),
    .sel(selector_MUX_295_reg_71_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i6_fu_forward_kernel_500072_500557),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(7),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 (.out1(out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .sel(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .in1(out_conv_out_const_2_5_7),
    .in2(out_const_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_304_reg_8_0_0_0 (.out1(out_MUX_304_reg_8_0_0_0),
    .sel(selector_MUX_304_reg_8_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i4_fu_forward_kernel_500072_500469),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0 (.out1(out_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0),
    .sel(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in2(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0 (.out1(out_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0),
    .sel(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0),
    .in1(out_reg_6_reg_6),
    .in2(out_reg_1_reg_1));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_62_BMEMORY_CTRLN_109_i0_1_0_0 (.out1(out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0),
    .sel(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0),
    .in1(out_reg_57_reg_57),
    .in2(out_reg_53_reg_53));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_62_BMEMORY_CTRLN_109_i0_1_0_1 (.out1(out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1),
    .sel(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1),
    .in1(out_reg_49_reg_49),
    .in2(out_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_66_BMEMORY_CTRLN_109_i1_1_0_0 (.out1(out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0),
    .sel(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0),
    .in1(out_reg_55_reg_55),
    .in2(out_reg_51_reg_51));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_66_BMEMORY_CTRLN_109_i1_1_0_1 (.out1(out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1),
    .sel(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1),
    .in1(in_port_P1),
    .in2(out_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_67_BMEMORY_CTRLN_109_i1_2_0_0 (.out1(out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0),
    .sel(selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0),
    .in1(out_conv_out_const_3_6_8),
    .in2(out_const_5));
  MUX_GATE #(.BITSIZE_in1(8),
    .BITSIZE_in2(8),
    .BITSIZE_out1(8)) MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0 (.out1(out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0),
    .sel(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0),
    .in1(out_conv_out_const_4_7_8),
    .in2(out_const_5));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0 (.out1(out_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0),
    .sel(selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0),
    .in1(out_reg_84_reg_84),
    .in2(out_conv_out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435_9_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0 (.out1(out_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0),
    .sel(selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0),
    .in1(out_ASSIGN_UNSIGNED_FU_42_i0_fu_forward_kernel_500072_503401),
    .in2(out_conv_out_const_56_31_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0 (.out1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0),
    .sel(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0),
    .in1(out_reg_82_reg_82),
    .in2(out_conv_out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431_9_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1 (.out1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1),
    .sel(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1),
    .in1(out_IUdata_converter_FU_59_i0_fu_forward_kernel_500072_502256),
    .in2(out_IUdata_converter_FU_62_i0_fu_forward_kernel_500072_502265));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2 (.out1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2),
    .sel(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2),
    .in1(out_conv_out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628_9_32),
    .in2(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0 (.out1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0),
    .sel(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0),
    .in1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1),
    .in2(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0 (.out1(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0),
    .sel(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0),
    .in1(out_reg_54_reg_54),
    .in2(out_reg_48_reg_48));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1 (.out1(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1),
    .sel(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0),
    .in2(out_const_41));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2 (.out1(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2),
    .sel(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2),
    .in1(out_const_59),
    .in2(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0 (.out1(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0),
    .sel(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0),
    .in1(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1),
    .in2(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0 (.out1(out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0),
    .sel(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0),
    .in1(out_reg_83_reg_83),
    .in2(out_conv_out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433_9_32));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1 (.out1(out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1),
    .sel(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1),
    .in1(out_IUdata_converter_FU_60_i0_fu_forward_kernel_500072_502259),
    .in2(out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0 (.out1(out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0),
    .sel(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0),
    .in1(out_reg_50_reg_50),
    .in2(out_ASSIGN_UNSIGNED_FU_43_i0_fu_forward_kernel_500072_503399));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1 (.out1(out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1),
    .sel(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1),
    .in1(out_conv_out_const_55_30_32),
    .in2(out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_32));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(8)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_29_reg_29));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_conv_out_reg_81_reg_81_9_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i6_fu_forward_kernel_500072_501652));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_154_reg_154));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6),
    .in1(out_reg_155_reg_155));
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
    .MEMORY_INIT_file_a("array_ref_500111.mem"),
    .MEMORY_INIT_file_b("0_array_ref_500111.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_500111_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500111_0 (.out1({null_out_signal_array_500111_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500111_0}),
    .Sout_Rdata_ram({null_out_signal_array_500111_0_Sout_Rdata_ram_1,
      null_out_signal_array_500111_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500111_0_Sout_DataRdy_1,
      null_out_signal_array_500111_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500111_0_proxy_out1_1,
      null_out_signal_array_500111_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1}),
    .in3({7'b0000000,
      out_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0}),
    .in4({1'b0,
      out_const_6}),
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
    .MEMORY_INIT_file("array_ref_500247.mem"),
    .n_elements(25),
    .data_size(32),
    .address_space_begin(MEM_var_500247_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500247_0 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_array_500247_0,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_500247_0}),
    .Sout_Rdata_ram({null_out_signal_array_500247_0_Sout_Rdata_ram_1,
      null_out_signal_array_500247_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500247_0_Sout_DataRdy_1,
      null_out_signal_array_500247_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500247_0_proxy_out1_1,
      null_out_signal_array_500247_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({out_reg_32_reg_32,
      out_reg_31_reg_31}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_const_4,
      out_const_4}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({out_const_6,
      out_const_6}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE}),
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
    .MEMORY_INIT_file("array_ref_500247.mem"),
    .n_elements(25),
    .data_size(32),
    .address_space_begin(MEM_var_500247_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500247_1 (.out1({out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_array_500247_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_array_500247_1}),
    .Sout_Rdata_ram({null_out_signal_array_500247_1_Sout_Rdata_ram_1,
      null_out_signal_array_500247_1_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500247_1_Sout_DataRdy_1,
      null_out_signal_array_500247_1_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500247_1_proxy_out1_1,
      null_out_signal_array_500247_1_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({out_reg_34_reg_34,
      out_reg_33_reg_33}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_const_4,
      out_const_4}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({out_const_6,
      out_const_6}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE}),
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
    .MEMORY_INIT_file("array_ref_500247.mem"),
    .n_elements(25),
    .data_size(32),
    .address_space_begin(MEM_var_500247_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500247_2 (.out1({null_out_signal_array_500247_2_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_array_500247_2}),
    .Sout_Rdata_ram({null_out_signal_array_500247_2_Sout_Rdata_ram_1,
      null_out_signal_array_500247_2_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500247_2_Sout_DataRdy_1,
      null_out_signal_array_500247_2_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500247_2_proxy_out1_1,
      null_out_signal_array_500247_2_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_35_reg_35}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({7'b0000000,
      out_const_4}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({1'b0,
      out_const_6}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE}),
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
    .MEMORY_INIT_file("array_ref_500605.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_500605_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500605_0 (.out1({null_out_signal_array_500605_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0}),
    .Sout_Rdata_ram({null_out_signal_array_500605_0_Sout_Rdata_ram_1,
      null_out_signal_array_500605_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500605_0_Sout_DataRdy_1,
      null_out_signal_array_500605_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500605_0_proxy_out1_1,
      null_out_signal_array_500605_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3}),
    .in2r({32'b00000000000000000000000000000000,
      out_reg_73_reg_73}),
    .in2w({32'b00000000000000000000000000000000,
      out_reg_72_reg_72}),
    .in3r({7'b0000000,
      out_const_4}),
    .in3w({7'b0000000,
      out_const_4}),
    .in4r({1'b0,
      out_const_6}),
    .in4w({1'b0,
      out_const_6}),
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
    .MEMORY_INIT_file("array_ref_500626.mem"),
    .n_elements(2048),
    .data_size(32),
    .address_space_begin(MEM_var_500626_500072),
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
    .PORTSIZE_proxy_out1(2)) array_500626_0 (.out1({out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0,
      out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0}),
    .Sout_Rdata_ram({null_out_signal_array_500626_0_Sout_Rdata_ram_1,
      null_out_signal_array_500626_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_500626_0_Sout_DataRdy_1,
      null_out_signal_array_500626_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_500626_0_proxy_out1_1,
      null_out_signal_array_500626_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({out_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0,
      out_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0}),
    .in2w({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in3r({out_const_4,
      out_const_4}),
    .in3w({7'b0000000,
      7'b0000000}),
    .in4r({out_const_6,
      out_const_6}),
    .in4w({1'b0,
      1'b0}),
    .sel_LOAD({fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD,
      fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD}),
    .sel_STORE({fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE,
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
    .MEMORY_INIT_file_a("array_ref_501949.mem"),
    .MEMORY_INIT_file_b("0_array_ref_501949.mem"),
    .n_elements(2),
    .data_size(32),
    .address_space_begin(MEM_var_501949_500072),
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
    .PORTSIZE_proxy_out1(2)) array_501949_0 (.out1({null_out_signal_array_501949_0_out1_1,
      out_ARRAY_1D_STD_BRAM_NN_4_i0_array_501949_0}),
    .Sout_Rdata_ram({null_out_signal_array_501949_0_Sout_Rdata_ram_1,
      null_out_signal_array_501949_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_501949_0_Sout_DataRdy_1,
      null_out_signal_array_501949_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_501949_0_proxy_out1_1,
      null_out_signal_array_501949_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      out_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0}),
    .in2({32'b00000000000000000000000000000000,
      out_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0}),
    .in3({7'b0000000,
      out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0_8_7}),
    .in4({1'b0,
      out_const_6}),
    .sel_LOAD({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD}),
    .sel_STORE({1'b0,
      fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE}),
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
  constant_value #(.BITSIZE_out1(6),
    .value(6'b100000)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b100000000)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b10000000000)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b100000101)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b100010101)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b10010001)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b100101101)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10011)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b01000)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1011001)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b10110011)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b10111101)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b101111011)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11001)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110011)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1101)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b010000)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11100001)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11100011)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1111011)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_35 (.out1(out_const_35));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b111111)) const_36 (.out1(out_const_36));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1111111)) const_37 (.out1(out_const_37));
  constant_value #(.BITSIZE_out1(9),
    .value(9'b111111111)) const_38 (.out1(out_const_38));
  constant_value #(.BITSIZE_out1(27),
    .value(27'b111111111111111111111000101)) const_39 (.out1(out_const_39));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(28),
    .value(28'b1111111111111111111111001001)) const_40 (.out1(out_const_40));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111001100101)) const_41 (.out1(out_const_41));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111010001111)) const_42 (.out1(out_const_42));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111010010001)) const_43 (.out1(out_const_43));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111010010101)) const_44 (.out1(out_const_44));
  constant_value #(.BITSIZE_out1(27),
    .value(27'b111111111111111111111110111)) const_45 (.out1(out_const_45));
  constant_value #(.BITSIZE_out1(30),
    .value(30'b111111111111111111111110111011)) const_46 (.out1(out_const_46));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111110010101)) const_47 (.out1(out_const_47));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111110100011)) const_48 (.out1(out_const_48));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111101101111)) const_49 (.out1(out_const_49));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b01000000)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111101110101)) const_50 (.out1(out_const_50));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111101111011)) const_51 (.out1(out_const_51));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111110100001)) const_52 (.out1(out_const_52));
  constant_value #(.BITSIZE_out1(26),
    .value(26'b11111111111111111111111111)) const_53 (.out1(out_const_53));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111111100111)) const_54 (.out1(out_const_54));
  constant_value #(.BITSIZE_out1(30),
    .value(30'b111111111111111111111111110101)) const_55 (.out1(out_const_55));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111111101011)) const_56 (.out1(out_const_56));
  constant_value #(.BITSIZE_out1(27),
    .value(27'b111111111111111111111111111)) const_57 (.out1(out_const_57));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111100011)) const_58 (.out1(out_const_58));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111101011)) const_59 (.out1(out_const_59));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111111111111)) const_60 (.out1(out_const_60));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500111_500072)) const_61 (.out1(out_const_61));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500247_500072)) const_62 (.out1(out_const_62));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500605_500072)) const_63 (.out1(out_const_63));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_500626_500072)) const_64 (.out1(out_const_64));
  constant_value #(.BITSIZE_out1(14),
    .value(MEM_var_501949_500072)) const_65 (.out1(out_const_65));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(32)) conv_out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435_9_32 (.out1(out_conv_out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435_9_32),
    .in1(out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435));
  UUdata_converter_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(32)) conv_out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433_9_32 (.out1(out_conv_out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433_9_32),
    .in1(out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433));
  UUdata_converter_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(32)) conv_out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431_9_32 (.out1(out_conv_out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431_9_32),
    .in1(out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0_8_7 (.out1(out_conv_out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0_8_7),
    .in1(out_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(7)) conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0_8_7 (.out1(out_conv_out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0_8_7),
    .in1(out_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(5),
    .BITSIZE_out1(7)) conv_out_const_2_5_7 (.out1(out_conv_out_const_2_5_7),
    .in1(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(7)) conv_out_const_3_6_7 (.out1(out_conv_out_const_3_6_7),
    .in1(out_const_3));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(8)) conv_out_const_3_6_8 (.out1(out_conv_out_const_3_6_8),
    .in1(out_const_3));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(8)) conv_out_const_4_7_8 (.out1(out_conv_out_const_4_7_8),
    .in1(out_const_4));
  UUdata_converter_FU #(.BITSIZE_in1(30),
    .BITSIZE_out1(32)) conv_out_const_55_30_32 (.out1(out_conv_out_const_55_30_32),
    .in1(out_const_55));
  UUdata_converter_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(32)) conv_out_const_56_31_32 (.out1(out_conv_out_const_56_31_32),
    .in1(out_const_56));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_61_14_32 (.out1(out_conv_out_const_61_14_32),
    .in1(out_const_61));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_62_14_32 (.out1(out_conv_out_const_62_14_32),
    .in1(out_const_62));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_63_14_32 (.out1(out_conv_out_const_63_14_32),
    .in1(out_const_63));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_64_14_32 (.out1(out_conv_out_const_64_14_32),
    .in1(out_const_64));
  UUdata_converter_FU #(.BITSIZE_in1(14),
    .BITSIZE_out1(32)) conv_out_const_65_14_32 (.out1(out_conv_out_const_65_14_32),
    .in1(out_const_65));
  UUdata_converter_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(32)) conv_out_reg_81_reg_81_9_32 (.out1(out_conv_out_reg_81_reg_81_9_32),
    .in1(out_reg_81_reg_81));
  UUdata_converter_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(32)) conv_out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628_9_32 (.out1(out_conv_out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628_9_32),
    .in1(out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) conv_out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15_32_31 (.out1(out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15_32_31),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(30)) conv_out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22_32_30 (.out1(out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22_32_30),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22));
  UUdata_converter_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(32)) conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32 (.out1(out_conv_out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1_8_32),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500092 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i0_fu_forward_kernel_500072_500092),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_0_reg_0));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500094 (.out1(out_ui_plus_expr_FU_32_0_32_173_i0_fu_forward_kernel_500072_500094),
    .in1(out_reg_0_reg_0),
    .in2(out_const_6));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500095 (.out1(out_UUdata_converter_FU_10_i0_fu_forward_kernel_500072_500095),
    .in1(out_ui_ne_expr_FU_32_0_32_168_i0_fu_forward_kernel_500072_502029));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_500096 (.out1(out_read_cond_FU_11_i0_fu_forward_kernel_500072_500096),
    .in1(out_UUdata_converter_FU_10_i0_fu_forward_kernel_500072_500095));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_500132 (.out1(out_ui_bit_ior_concat_expr_FU_122_i0_fu_forward_kernel_500072_500132),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i0_fu_forward_kernel_500072_502479),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i0_fu_forward_kernel_500072_502484),
    .in3(out_const_8));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500133 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i1_fu_forward_kernel_500072_500133),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i0_fu_forward_kernel_500072_502037));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_500134 (.out1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .in1(out_reg_8_reg_8),
    .in2(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500138 (.out1(out_ui_bit_ior_concat_expr_FU_123_i0_fu_forward_kernel_500072_500138),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495),
    .in2(out_const_6),
    .in3(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_500139 (.out1(out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_forward_kernel_500072_500139),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500150 (.out1(out_ui_plus_expr_FU_32_32_32_189_i0_fu_forward_kernel_500072_500150),
    .in1(out_reg_61_reg_61),
    .in2(out_reg_29_reg_29));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500154 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i0_fu_forward_kernel_500072_500154),
    .in1(out_reg_60_reg_60),
    .in2(out_reg_58_reg_58),
    .in3(out_ui_mult_expr_FU_32_32_32_0_167_i1_fu_forward_kernel_500072_500427));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500158 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i1_fu_forward_kernel_500072_500158),
    .in1(out_reg_58_reg_58),
    .in2(out_reg_59_reg_59),
    .in3(out_ui_mult_expr_FU_32_32_32_0_167_i0_fu_forward_kernel_500072_500348));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(16),
    .BITSIZE_in3(1),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500172 (.out1(out_cond_expr_FU_16_16_16_16_110_i0_fu_forward_kernel_500072_500172),
    .in1(out_reg_44_reg_44),
    .in2(out_IIdata_converter_FU_56_i0_fu_forward_kernel_500072_500208),
    .in3(out_const_0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500185 (.out1(out_ui_bit_ior_expr_FU_32_32_32_139_i0_fu_forward_kernel_500072_500185),
    .in1(out_reg_13_reg_13),
    .in2(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500190 (.out1(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i8_fu_forward_kernel_500072_502566),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i1_fu_forward_kernel_500072_502569),
    .in3(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500193 (.out1(out_ui_bit_ior_concat_expr_FU_123_i2_fu_forward_kernel_500072_500193),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i7_fu_forward_kernel_500072_502554),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i0_fu_forward_kernel_500072_502557),
    .in3(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500199 (.out1(out_ui_plus_expr_FU_32_0_32_173_i1_fu_forward_kernel_500072_500199),
    .in1(out_reg_30_reg_30),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_500201 (.out1(out_ui_lshift_expr_FU_32_0_32_150_i1_fu_forward_kernel_500072_500201),
    .in1(out_reg_7_reg_7),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500206 (.out1(out_ui_plus_expr_FU_32_0_32_173_i2_fu_forward_kernel_500072_500206),
    .in1(out_reg_7_reg_7),
    .in2(out_const_6));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500208 (.out1(out_IIdata_converter_FU_56_i0_fu_forward_kernel_500072_500208),
    .in1(out_UIdata_converter_FU_55_i0_fu_forward_kernel_500072_502231));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500222 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i2_fu_forward_kernel_500072_500222),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_155_i3_fu_forward_kernel_500072_502228));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(31),
    .BITSIZE_in3(1),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_500229 (.out1(out_ui_cond_expr_FU_32_32_32_32_140_i0_fu_forward_kernel_500072_500229),
    .in1(out_reg_43_reg_43),
    .in2(out_ui_bit_ior_concat_expr_FU_124_i0_fu_forward_kernel_500072_500232),
    .in3(out_const_0));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(31),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_500232 (.out1(out_ui_bit_ior_concat_expr_FU_124_i0_fu_forward_kernel_500072_500232),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i3_fu_forward_kernel_500072_502684),
    .in2(out_reg_24_reg_24),
    .in3(out_const_19));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_500236 (.out1(out_ui_lshift_expr_FU_32_0_32_151_i0_fu_forward_kernel_500072_500236),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190),
    .in2(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500243 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i3_fu_forward_kernel_500072_500243),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i15_fu_forward_kernel_500072_502223));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500301 (.out1(out_ui_plus_expr_FU_32_0_32_174_i0_fu_forward_kernel_500072_500301),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_25));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500305 (.out1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in1(out_ui_bit_ior_concat_expr_FU_125_i5_fu_forward_kernel_500072_502159));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(16),
    .BITSIZE_in3(1),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500312 (.out1(out_cond_expr_FU_16_16_16_16_110_i1_fu_forward_kernel_500072_500312),
    .in1(out_reg_46_reg_46),
    .in2(out_IIdata_converter_FU_58_i0_fu_forward_kernel_500072_500322),
    .in3(out_const_0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500319 (.out1(out_ui_bit_ior_expr_FU_32_32_32_139_i1_fu_forward_kernel_500072_500319),
    .in1(out_reg_16_reg_16),
    .in2(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500322 (.out1(out_IIdata_converter_FU_58_i0_fu_forward_kernel_500072_500322),
    .in1(out_UIdata_converter_FU_57_i0_fu_forward_kernel_500072_502250));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500329 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i4_fu_forward_kernel_500072_500329),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_155_i4_fu_forward_kernel_500072_502247));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(30),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500333 (.out1(out_ui_cond_expr_FU_32_32_32_32_140_i1_fu_forward_kernel_500072_500333),
    .in1(out_reg_45_reg_45),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i7_fu_forward_kernel_500072_502730),
    .in3(out_const_0));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(31),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_500336 (.out1(out_ui_bit_ior_concat_expr_FU_124_i1_fu_forward_kernel_500072_500336),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i4_fu_forward_kernel_500072_502719),
    .in2(out_reg_26_reg_26),
    .in3(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500341 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i5_fu_forward_kernel_500072_500341),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i16_fu_forward_kernel_500072_502239));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_500346 (.out1(out_ui_bit_ior_concat_expr_FU_125_i0_fu_forward_kernel_500072_500346),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i19_fu_forward_kernel_500072_502704),
    .in2(out_ui_bit_and_expr_FU_8_0_8_118_i1_fu_forward_kernel_500072_502707),
    .in3(out_const_7));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500348 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i0_fu_forward_kernel_500072_500348),
    .clock(clock),
    .in1(out_IUdata_converter_FU_61_i0_fu_forward_kernel_500072_502262),
    .in2(out_reg_52_reg_52));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(16),
    .BITSIZE_in3(1),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500353 (.out1(out_cond_expr_FU_16_16_16_16_110_i2_fu_forward_kernel_500072_500353),
    .in1(out_reg_40_reg_40),
    .in2(out_IIdata_converter_FU_52_i0_fu_forward_kernel_500072_500363),
    .in3(out_const_0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500360 (.out1(out_ui_bit_ior_expr_FU_32_32_32_139_i2_fu_forward_kernel_500072_500360),
    .in1(out_reg_14_reg_14),
    .in2(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500363 (.out1(out_IIdata_converter_FU_52_i0_fu_forward_kernel_500072_500363),
    .in1(out_UIdata_converter_FU_51_i0_fu_forward_kernel_500072_502196));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500370 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i6_fu_forward_kernel_500072_500370),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_155_i1_fu_forward_kernel_500072_502193));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(31),
    .BITSIZE_in3(1),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_500374 (.out1(out_ui_cond_expr_FU_32_32_32_32_140_i2_fu_forward_kernel_500072_500374),
    .in1(out_reg_39_reg_39),
    .in2(out_ui_bit_ior_concat_expr_FU_124_i2_fu_forward_kernel_500072_500377),
    .in3(out_const_0));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(31),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_500377 (.out1(out_ui_bit_ior_concat_expr_FU_124_i2_fu_forward_kernel_500072_500377),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i1_fu_forward_kernel_500072_502618),
    .in2(out_reg_20_reg_20),
    .in3(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500382 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i7_fu_forward_kernel_500072_500382),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i13_fu_forward_kernel_500072_502185));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500387 (.out1(out_ui_plus_expr_FU_32_0_32_173_i3_fu_forward_kernel_500072_500387),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_6));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(16),
    .BITSIZE_in3(1),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500398 (.out1(out_cond_expr_FU_16_16_16_16_110_i3_fu_forward_kernel_500072_500398),
    .in1(out_reg_42_reg_42),
    .in2(out_IIdata_converter_FU_54_i0_fu_forward_kernel_500072_500401),
    .in3(out_const_0));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500401 (.out1(out_IIdata_converter_FU_54_i0_fu_forward_kernel_500072_500401),
    .in1(out_UIdata_converter_FU_53_i0_fu_forward_kernel_500072_502215));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500408 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i8_fu_forward_kernel_500072_500408),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_155_i2_fu_forward_kernel_500072_502212));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(30),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500412 (.out1(out_ui_cond_expr_FU_32_32_32_32_140_i3_fu_forward_kernel_500072_500412),
    .in1(out_reg_41_reg_41),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i6_fu_forward_kernel_500072_502665),
    .in3(out_const_0));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(31),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_500415 (.out1(out_ui_bit_ior_concat_expr_FU_124_i3_fu_forward_kernel_500072_500415),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i2_fu_forward_kernel_500072_502654),
    .in2(out_reg_22_reg_22),
    .in3(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500420 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i9_fu_forward_kernel_500072_500420),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i14_fu_forward_kernel_500072_502204));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_500425 (.out1(out_ui_bit_ior_concat_expr_FU_123_i3_fu_forward_kernel_500072_500425),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i10_fu_forward_kernel_500072_502639),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i2_fu_forward_kernel_500072_502642),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500427 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i1_fu_forward_kernel_500072_500427),
    .clock(clock),
    .in1(out_IUdata_converter_FU_63_i0_fu_forward_kernel_500072_502268),
    .in2(out_reg_56_reg_56));
  cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(16),
    .BITSIZE_in3(1),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500432 (.out1(out_cond_expr_FU_16_16_16_16_110_i4_fu_forward_kernel_500072_500432),
    .in1(out_reg_38_reg_38),
    .in2(out_IIdata_converter_FU_50_i0_fu_forward_kernel_500072_500442),
    .in3(out_const_0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500439 (.out1(out_ui_bit_ior_expr_FU_32_32_32_139_i3_fu_forward_kernel_500072_500439),
    .in1(out_reg_15_reg_15),
    .in2(out_ui_bit_ior_concat_expr_FU_123_i1_fu_forward_kernel_500072_500190));
  IIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_500442 (.out1(out_IIdata_converter_FU_50_i0_fu_forward_kernel_500072_500442),
    .in1(out_UIdata_converter_FU_49_i0_fu_forward_kernel_500072_502177));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500449 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i10_fu_forward_kernel_500072_500449),
    .in1(in_port_P0),
    .in2(out_ui_lshift_expr_FU_32_0_32_155_i0_fu_forward_kernel_500072_502174));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(30),
    .BITSIZE_in3(1),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500453 (.out1(out_ui_cond_expr_FU_32_32_32_32_140_i4_fu_forward_kernel_500072_500453),
    .in1(out_reg_37_reg_37),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i4_fu_forward_kernel_500072_502599),
    .in3(out_const_0));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(31),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_500456 (.out1(out_ui_bit_ior_concat_expr_FU_124_i4_fu_forward_kernel_500072_500456),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i0_fu_forward_kernel_500072_502581),
    .in2(out_reg_18_reg_18),
    .in3(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500461 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i11_fu_forward_kernel_500072_500461),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i12_fu_forward_kernel_500072_502164));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500469 (.out1(out_ui_plus_expr_FU_32_0_32_173_i4_fu_forward_kernel_500072_500469),
    .in1(out_reg_8_reg_8),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_500474 (.out1(out_ui_lshift_expr_FU_32_0_32_152_i0_fu_forward_kernel_500072_500474),
    .in1(out_reg_7_reg_7),
    .in2(out_const_8));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500485 (.out1(out_UUdata_converter_FU_22_i0_fu_forward_kernel_500072_500485),
    .in1(out_ui_eq_expr_FU_32_0_32_141_i0_fu_forward_kernel_500072_502041));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500490 (.out1(out_UUdata_converter_FU_19_i0_fu_forward_kernel_500072_500490),
    .in1(out_ui_eq_expr_FU_32_0_32_141_i1_fu_forward_kernel_500072_502044));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_500505 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i12_fu_forward_kernel_500072_500505),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i1_fu_forward_kernel_500072_502047));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(7)) fu_forward_kernel_500072_500507 (.out1(out_ui_bit_ior_concat_expr_FU_126_i0_fu_forward_kernel_500072_500507),
    .in1(out_ui_lshift_expr_FU_32_0_32_156_i1_fu_forward_kernel_500072_502522),
    .in2(out_ui_bit_and_expr_FU_8_0_8_117_i0_fu_forward_kernel_500072_502526),
    .in3(out_const_30));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500508 (.out1(out_max_expr_FU_32_0_32_111_i0_fu_forward_kernel_500072_500508),
    .in1(out_UIdata_converter_FU_35_i0_fu_forward_kernel_500072_502050),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_500509 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i0_fu_forward_kernel_500072_500509),
    .in1(out_IUdata_converter_FU_36_i0_fu_forward_kernel_500072_502055),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_500510 (.out1(out_ui_min_expr_FU_32_0_32_163_i0_fu_forward_kernel_500072_500510),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i0_fu_forward_kernel_500072_500509),
    .in2(out_const_38));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500511 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i13_fu_forward_kernel_500072_500511),
    .in1(out_reg_4_reg_4),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i1_fu_forward_kernel_500072_502047));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500513 (.out1(out_ui_plus_expr_FU_32_0_32_173_i5_fu_forward_kernel_500072_500513),
    .in1(out_reg_62_reg_62),
    .in2(out_const_6));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500515 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i14_fu_forward_kernel_500072_500515),
    .in1(out_reg_4_reg_4),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i2_fu_forward_kernel_500072_502062));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_500517 (.out1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in1(out_reg_71_reg_71),
    .in2(out_const_25));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500518 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i15_fu_forward_kernel_500072_500518),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i3_fu_forward_kernel_500072_502067));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500521 (.out1(out_ui_plus_expr_FU_32_32_32_189_i1_fu_forward_kernel_500072_500521),
    .in1(out_reg_70_reg_70),
    .in2(out_reg_58_reg_58));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500522 (.out1(out_ui_bit_ior_expr_FU_32_0_32_132_i1_fu_forward_kernel_500072_500522),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_6));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500523 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i16_fu_forward_kernel_500072_500523),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i4_fu_forward_kernel_500072_502072));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500526 (.out1(out_ui_plus_expr_FU_32_32_32_189_i2_fu_forward_kernel_500072_500526),
    .in1(out_reg_69_reg_69),
    .in2(out_reg_59_reg_59));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500527 (.out1(out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_forward_kernel_500072_500527),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_7));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500528 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i17_fu_forward_kernel_500072_500528),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i5_fu_forward_kernel_500072_502077));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500531 (.out1(out_ui_plus_expr_FU_32_32_32_189_i3_fu_forward_kernel_500072_500531),
    .in1(out_reg_68_reg_68),
    .in2(out_reg_88_reg_88));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500532 (.out1(out_ui_bit_ior_expr_FU_32_0_32_134_i0_fu_forward_kernel_500072_500532),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_25));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500533 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i18_fu_forward_kernel_500072_500533),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i6_fu_forward_kernel_500072_502082));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500535 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i16_fu_forward_kernel_500072_500535),
    .clock(clock),
    .in1(out_reg_85_reg_85),
    .in2(out_ASSIGN_UNSIGNED_FU_41_i0_fu_forward_kernel_500072_503403));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500536 (.out1(out_ui_plus_expr_FU_32_32_32_189_i4_fu_forward_kernel_500072_500536),
    .in1(out_reg_67_reg_67),
    .in2(out_reg_89_reg_89));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500537 (.out1(out_ui_bit_ior_expr_FU_32_0_32_135_i0_fu_forward_kernel_500072_500537),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_8));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500538 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i19_fu_forward_kernel_500072_500538),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i7_fu_forward_kernel_500072_502087));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500540 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i17_fu_forward_kernel_500072_500540),
    .clock(clock),
    .in1(out_reg_86_reg_86),
    .in2(out_ASSIGN_UNSIGNED_FU_40_i0_fu_forward_kernel_500072_503405));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500541 (.out1(out_ui_plus_expr_FU_32_32_32_189_i5_fu_forward_kernel_500072_500541),
    .in1(out_reg_66_reg_66),
    .in2(out_reg_90_reg_90));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500542 (.out1(out_ui_bit_ior_expr_FU_32_0_32_136_i0_fu_forward_kernel_500072_500542),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500543 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i20_fu_forward_kernel_500072_500543),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i8_fu_forward_kernel_500072_502092));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500545 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i18_fu_forward_kernel_500072_500545),
    .clock(clock),
    .in1(out_reg_87_reg_87),
    .in2(out_ASSIGN_UNSIGNED_FU_39_i0_fu_forward_kernel_500072_503407));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500546 (.out1(out_ui_plus_expr_FU_32_32_32_189_i6_fu_forward_kernel_500072_500546),
    .in1(out_reg_65_reg_65),
    .in2(out_reg_91_reg_91));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500547 (.out1(out_ui_bit_ior_expr_FU_32_0_32_137_i0_fu_forward_kernel_500072_500547),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_26));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500548 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i21_fu_forward_kernel_500072_500548),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i9_fu_forward_kernel_500072_502097));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500550 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i19_fu_forward_kernel_500072_500550),
    .clock(clock),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0),
    .in2(out_ASSIGN_UNSIGNED_FU_38_i0_fu_forward_kernel_500072_503409));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500551 (.out1(out_ui_plus_expr_FU_32_32_32_189_i7_fu_forward_kernel_500072_500551),
    .in1(out_reg_64_reg_64),
    .in2(out_reg_92_reg_92));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_500552 (.out1(out_ui_bit_ior_expr_FU_32_0_32_138_i0_fu_forward_kernel_500072_500552),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_30));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(2)) fu_forward_kernel_500072_500553 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_191_i22_fu_forward_kernel_500072_500553),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_lshift_expr_FU_32_0_32_154_i10_fu_forward_kernel_500072_502102));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_500555 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i20_fu_forward_kernel_500072_500555),
    .clock(clock),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0),
    .in2(out_ASSIGN_UNSIGNED_FU_37_i0_fu_forward_kernel_500072_503411));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500556 (.out1(out_ui_plus_expr_FU_32_32_32_189_i8_fu_forward_kernel_500072_500556),
    .in1(out_reg_63_reg_63),
    .in2(out_reg_93_reg_93));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_500557 (.out1(out_ui_plus_expr_FU_32_0_32_173_i6_fu_forward_kernel_500072_500557),
    .in1(out_reg_71_reg_71),
    .in2(out_const_6));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_500558 (.out1(out_UUdata_converter_FU_44_i0_fu_forward_kernel_500072_500558),
    .in1(out_ui_eq_expr_FU_32_0_32_142_i0_fu_forward_kernel_500072_502104));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_500559 (.out1(out_read_cond_FU_45_i0_fu_forward_kernel_500072_500559),
    .in1(out_reg_80_reg_80));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_501519 (.out1(out_UUdata_converter_FU_64_i0_fu_forward_kernel_500072_501519),
    .in1(out_ui_eq_expr_FU_32_0_32_143_i0_fu_forward_kernel_500072_502270));
  read_cond_FU #(.BITSIZE_in1(1)) fu_forward_kernel_500072_501520 (.out1(out_read_cond_FU_65_i0_fu_forward_kernel_500072_501520),
    .in1(out_reg_36_reg_36));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501531 (.out1(out_ui_bit_ior_concat_expr_FU_124_i5_fu_forward_kernel_500072_501531),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i5_fu_forward_kernel_500072_502747),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i2_fu_forward_kernel_500072_502750),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501532 (.out1(out_max_expr_FU_32_0_32_111_i1_fu_forward_kernel_500072_501532),
    .in1(out_UIdata_converter_FU_66_i0_fu_forward_kernel_500072_502306),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501533 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i1_fu_forward_kernel_500072_501533),
    .in1(out_IUdata_converter_FU_67_i0_fu_forward_kernel_500072_502309),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501534 (.out1(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i1_fu_forward_kernel_500072_501533),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501535 (.out1(out_ui_bit_ior_concat_expr_FU_124_i6_fu_forward_kernel_500072_501535),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i6_fu_forward_kernel_500072_502759),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i3_fu_forward_kernel_500072_502762),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501536 (.out1(out_max_expr_FU_32_0_32_111_i2_fu_forward_kernel_500072_501536),
    .in1(out_UIdata_converter_FU_70_i0_fu_forward_kernel_500072_502312),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501537 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i2_fu_forward_kernel_500072_501537),
    .in1(out_IUdata_converter_FU_71_i0_fu_forward_kernel_500072_502315),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501538 (.out1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i2_fu_forward_kernel_500072_501537),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501539 (.out1(out_ui_bit_ior_concat_expr_FU_122_i1_fu_forward_kernel_500072_501539),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i1_fu_forward_kernel_500072_502772),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i4_fu_forward_kernel_500072_502775),
    .in3(out_const_8));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501540 (.out1(out_max_expr_FU_32_0_32_111_i3_fu_forward_kernel_500072_501540),
    .in1(out_UIdata_converter_FU_74_i0_fu_forward_kernel_500072_502318),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501541 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i3_fu_forward_kernel_500072_501541),
    .in1(out_IUdata_converter_FU_75_i0_fu_forward_kernel_500072_502321),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501542 (.out1(out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i3_fu_forward_kernel_500072_501541),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501543 (.out1(out_ui_bit_ior_concat_expr_FU_122_i2_fu_forward_kernel_500072_501543),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i2_fu_forward_kernel_500072_502785),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i5_fu_forward_kernel_500072_502788),
    .in3(out_const_8));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501544 (.out1(out_max_expr_FU_32_0_32_111_i4_fu_forward_kernel_500072_501544),
    .in1(out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502324),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501545 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i4_fu_forward_kernel_500072_501545),
    .in1(out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502327),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501546 (.out1(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i4_fu_forward_kernel_500072_501545),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501547 (.out1(out_ui_bit_ior_concat_expr_FU_124_i7_fu_forward_kernel_500072_501547),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i7_fu_forward_kernel_500072_502797),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i4_fu_forward_kernel_500072_502800),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501548 (.out1(out_max_expr_FU_32_0_32_111_i5_fu_forward_kernel_500072_501548),
    .in1(out_UIdata_converter_FU_83_i0_fu_forward_kernel_500072_502330),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501549 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i5_fu_forward_kernel_500072_501549),
    .in1(out_IUdata_converter_FU_84_i0_fu_forward_kernel_500072_502333),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501550 (.out1(out_ui_min_expr_FU_32_0_32_163_i5_fu_forward_kernel_500072_501550),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i5_fu_forward_kernel_500072_501549),
    .in2(out_const_38));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501551 (.out1(out_max_expr_FU_32_0_32_111_i6_fu_forward_kernel_500072_501551),
    .in1(out_UIdata_converter_FU_85_i0_fu_forward_kernel_500072_502336),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501552 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i6_fu_forward_kernel_500072_501552),
    .in1(out_IUdata_converter_FU_86_i0_fu_forward_kernel_500072_502339),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501553 (.out1(out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i6_fu_forward_kernel_500072_501552),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501554 (.out1(out_ui_bit_ior_concat_expr_FU_124_i8_fu_forward_kernel_500072_501554),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i8_fu_forward_kernel_500072_502810),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i5_fu_forward_kernel_500072_502813),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501555 (.out1(out_max_expr_FU_32_0_32_111_i7_fu_forward_kernel_500072_501555),
    .in1(out_UIdata_converter_FU_90_i0_fu_forward_kernel_500072_502342),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501556 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i7_fu_forward_kernel_500072_501556),
    .in1(out_IUdata_converter_FU_91_i0_fu_forward_kernel_500072_502345),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501557 (.out1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i7_fu_forward_kernel_500072_501556),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(6)) fu_forward_kernel_500072_501558 (.out1(out_ui_bit_ior_concat_expr_FU_127_i0_fu_forward_kernel_500072_501558),
    .in1(out_ui_lshift_expr_FU_32_0_32_160_i0_fu_forward_kernel_500072_502823),
    .in2(out_ui_bit_and_expr_FU_8_0_8_120_i0_fu_forward_kernel_500072_502826),
    .in3(out_const_26));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501559 (.out1(out_max_expr_FU_32_0_32_111_i8_fu_forward_kernel_500072_501559),
    .in1(out_UIdata_converter_FU_94_i0_fu_forward_kernel_500072_502348),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501560 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i8_fu_forward_kernel_500072_501560),
    .in1(out_IUdata_converter_FU_95_i0_fu_forward_kernel_500072_502351),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501561 (.out1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i8_fu_forward_kernel_500072_501560),
    .in2(out_const_38));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501562 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i2_fu_forward_kernel_500072_501562),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534),
    .in2(out_const_49));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501563 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i3_fu_forward_kernel_500072_501563),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_69_i0_fu_forward_kernel_500072_503413),
    .in2(out_const_51));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501564 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i4_fu_forward_kernel_500072_501564),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_68_i0_fu_forward_kernel_500072_503415),
    .in2(out_const_50));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(6),
    .BITSIZE_out1(15),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501566 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i0_fu_forward_kernel_500072_501566),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538),
    .in2(out_const_28));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_501567 (.out1(out_ui_bit_ior_concat_expr_FU_125_i1_fu_forward_kernel_500072_501567),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i21_fu_forward_kernel_500072_502845),
    .in2(out_reg_108_reg_108),
    .in3(out_const_7));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501568 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i5_fu_forward_kernel_500072_501568),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_73_i0_fu_forward_kernel_500072_503417),
    .in2(out_const_46));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_501569 (.out1(out_ui_bit_ior_concat_expr_FU_125_i2_fu_forward_kernel_500072_501569),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i23_fu_forward_kernel_500072_502867),
    .in2(out_reg_111_reg_111),
    .in3(out_const_7));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(8),
    .BITSIZE_out1(17),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501570 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i1_fu_forward_kernel_500072_501570),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_72_i0_fu_forward_kernel_500072_503419),
    .in2(out_const_32));
  ui_plus_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501571 (.out1(out_ui_plus_expr_FU_32_32_32_189_i9_fu_forward_kernel_500072_501571),
    .in1(out_reg_95_reg_95),
    .in2(out_reg_94_reg_94));
  ui_negate_expr_FU #(.BITSIZE_in1(15),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501572 (.out1(out_ui_negate_expr_FU_16_16_169_i0_fu_forward_kernel_500072_501572),
    .in1(out_ui_lshift_expr_FU_16_0_16_147_i0_fu_forward_kernel_500072_502370));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501574 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i6_fu_forward_kernel_500072_501574),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542),
    .in2(out_const_58));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501575 (.out1(out_ui_plus_expr_FU_32_32_32_189_i10_fu_forward_kernel_500072_501575),
    .in1(out_reg_96_reg_96),
    .in2(out_ui_bit_ior_concat_expr_FU_125_i1_fu_forward_kernel_500072_501567));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(9),
    .BITSIZE_out1(18),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501576 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i2_fu_forward_kernel_500072_501576),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_78_i0_fu_forward_kernel_500072_503421),
    .in2(out_const_14));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501578 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i7_fu_forward_kernel_500072_501578),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_77_i0_fu_forward_kernel_500072_503423),
    .in2(out_const_47));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501579 (.out1(out_ui_bit_ior_concat_expr_FU_123_i4_fu_forward_kernel_500072_501579),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i14_fu_forward_kernel_500072_502918),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i3_fu_forward_kernel_500072_502921),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(7),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501580 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i3_fu_forward_kernel_500072_501580),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_76_i0_fu_forward_kernel_500072_503425),
    .in2(out_const_21));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_501581 (.out1(out_ui_bit_ior_concat_expr_FU_125_i3_fu_forward_kernel_500072_501581),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i25_fu_forward_kernel_500072_502940),
    .in2(out_reg_116_reg_116),
    .in3(out_const_7));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501582 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i8_fu_forward_kernel_500072_501582),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546),
    .in2(out_const_54));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501583 (.out1(out_ui_bit_ior_concat_expr_FU_123_i5_fu_forward_kernel_500072_501583),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i17_fu_forward_kernel_500072_502962),
    .in2(out_reg_131_reg_131),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501584 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i9_fu_forward_kernel_500072_501584),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_82_i0_fu_forward_kernel_500072_503427),
    .in2(out_const_41));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(18),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501585 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i2_fu_forward_kernel_500072_501585),
    .in1(out_reg_98_reg_98),
    .in2(out_reg_97_reg_97),
    .in3(out_ui_bit_ior_concat_expr_FU_125_i2_fu_forward_kernel_500072_501569));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501586 (.out1(out_ui_negate_expr_FU_32_32_170_i0_fu_forward_kernel_500072_501586),
    .in1(out_ui_minus_expr_FU_16_16_16_164_i1_fu_forward_kernel_500072_502379));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501587 (.out1(out_ui_plus_expr_FU_32_32_32_189_i11_fu_forward_kernel_500072_501587),
    .in1(out_reg_99_reg_99),
    .in2(out_reg_128_reg_128));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(9),
    .BITSIZE_out1(18),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501588 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i4_fu_forward_kernel_500072_501588),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_81_i0_fu_forward_kernel_500072_503429),
    .in2(out_const_13));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501589 (.out1(out_ui_bit_ior_concat_expr_FU_123_i6_fu_forward_kernel_500072_501589),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i18_fu_forward_kernel_500072_502977),
    .in2(out_reg_119_reg_119),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501590 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i10_fu_forward_kernel_500072_501590),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i5_fu_forward_kernel_500072_501550),
    .in2(out_const_52));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(3),
    .BITSIZE_out1(14),
    .PRECISION(32)) fu_forward_kernel_500072_501592 (.out1(out_ui_lshift_expr_FU_16_0_16_144_i0_fu_forward_kernel_500072_501592),
    .in1(out_ui_min_expr_FU_32_0_32_163_i5_fu_forward_kernel_500072_501550),
    .in2(out_const_19));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501593 (.out1(out_ui_bit_ior_concat_expr_FU_124_i9_fu_forward_kernel_500072_501593),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i9_fu_forward_kernel_500072_502992),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i6_fu_forward_kernel_500072_502995),
    .in3(out_const_19));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(3),
    .BITSIZE_out1(13),
    .PRECISION(32)) fu_forward_kernel_500072_501594 (.out1(out_ui_lshift_expr_FU_16_0_16_145_i0_fu_forward_kernel_500072_501594),
    .in1(out_ui_min_expr_FU_32_0_32_163_i5_fu_forward_kernel_500072_501550),
    .in2(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501595 (.out1(out_ui_bit_ior_concat_expr_FU_122_i3_fu_forward_kernel_500072_501595),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i3_fu_forward_kernel_500072_503007),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i6_fu_forward_kernel_500072_503010),
    .in3(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501596 (.out1(out_ui_bit_ior_concat_expr_FU_124_i10_fu_forward_kernel_500072_501596),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i10_fu_forward_kernel_500072_503022),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i7_fu_forward_kernel_500072_503025),
    .in3(out_const_19));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(8),
    .BITSIZE_out1(17),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501597 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i5_fu_forward_kernel_500072_501597),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553),
    .in2(out_const_31));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501598 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i3_fu_forward_kernel_500072_501598),
    .in1(out_reg_101_reg_101),
    .in2(out_reg_100_reg_100),
    .in3(out_ui_bit_ior_concat_expr_FU_123_i5_fu_forward_kernel_500072_501583));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_501602 (.out1(out_ui_bit_ior_concat_expr_FU_125_i4_fu_forward_kernel_500072_501602),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i27_fu_forward_kernel_500072_503044),
    .in2(out_reg_135_reg_135),
    .in3(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501604 (.out1(out_ui_bit_ior_concat_expr_FU_123_i7_fu_forward_kernel_500072_501604),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i20_fu_forward_kernel_500072_503066),
    .in2(out_reg_137_reg_137),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501605 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i11_fu_forward_kernel_500072_501605),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557),
    .in2(out_const_42));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501606 (.out1(out_ui_plus_expr_FU_32_32_32_189_i12_fu_forward_kernel_500072_501606),
    .in1(out_reg_102_reg_102),
    .in2(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i3_fu_forward_kernel_500072_501598));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(7),
    .BITSIZE_out1(16),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501607 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i6_fu_forward_kernel_500072_501607),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_93_i0_fu_forward_kernel_500072_503437),
    .in2(out_const_34));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501608 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i4_fu_forward_kernel_500072_501608),
    .in1(out_reg_103_reg_103),
    .in2(out_reg_58_reg_58),
    .in3(out_reg_129_reg_129));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(5),
    .BITSIZE_out1(14),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501611 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i7_fu_forward_kernel_500072_501611),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_92_i0_fu_forward_kernel_500072_503439),
    .in2(out_const_27));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_501612 (.out1(out_ui_bit_ior_concat_expr_FU_128_i0_fu_forward_kernel_500072_501612),
    .in1(out_ui_lshift_expr_FU_32_0_32_157_i2_fu_forward_kernel_500072_503104),
    .in2(out_ui_bit_and_expr_FU_8_0_8_121_i1_fu_forward_kernel_500072_503107),
    .in3(out_const_25));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501613 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i12_fu_forward_kernel_500072_501613),
    .clock(clock),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561),
    .in2(out_const_48));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501614 (.out1(out_ui_bit_ior_concat_expr_FU_123_i8_fu_forward_kernel_500072_501614),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i22_fu_forward_kernel_500072_503126),
    .in2(out_reg_139_reg_139),
    .in3(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501616 (.out1(out_ui_bit_ior_concat_expr_FU_123_i9_fu_forward_kernel_500072_501616),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i23_fu_forward_kernel_500072_503158),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i10_fu_forward_kernel_500072_503161),
    .in3(out_const_6));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(9),
    .BITSIZE_out1(18),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501617 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i8_fu_forward_kernel_500072_501617),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_97_i0_fu_forward_kernel_500072_503441),
    .in2(out_const_17));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(12),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501618 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i5_fu_forward_kernel_500072_501618),
    .in1(out_reg_104_reg_104),
    .in2(out_reg_105_reg_105),
    .in3(out_ui_bit_ior_concat_expr_FU_125_i4_fu_forward_kernel_500072_501602));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(8),
    .BITSIZE_out1(17),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501619 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i9_fu_forward_kernel_500072_501619),
    .clock(clock),
    .in1(out_ASSIGN_UNSIGNED_FU_96_i0_fu_forward_kernel_500072_503443),
    .in2(out_const_16));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_501620 (.out1(out_ui_bit_ior_concat_expr_FU_123_i10_fu_forward_kernel_500072_501620),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i25_fu_forward_kernel_500072_503180),
    .in2(out_reg_143_reg_143),
    .in3(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(7)) fu_forward_kernel_500072_501621 (.out1(out_ui_bit_ior_concat_expr_FU_126_i1_fu_forward_kernel_500072_501621),
    .in1(out_ui_lshift_expr_FU_32_0_32_156_i2_fu_forward_kernel_500072_503192),
    .in2(out_ui_bit_and_expr_FU_8_0_8_117_i1_fu_forward_kernel_500072_503195),
    .in3(out_const_30));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501622 (.out1(out_max_expr_FU_32_0_32_111_i9_fu_forward_kernel_500072_501622),
    .in1(out_UIdata_converter_FU_98_i0_fu_forward_kernel_500072_502402),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501623 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i9_fu_forward_kernel_500072_501623),
    .in1(out_IUdata_converter_FU_99_i0_fu_forward_kernel_500072_502405),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501624 (.out1(out_ui_min_expr_FU_32_0_32_163_i9_fu_forward_kernel_500072_501624),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i9_fu_forward_kernel_500072_501623),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501625 (.out1(out_ui_bit_ior_concat_expr_FU_124_i11_fu_forward_kernel_500072_501625),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i11_fu_forward_kernel_500072_503204),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i8_fu_forward_kernel_500072_503207),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501626 (.out1(out_max_expr_FU_32_0_32_111_i10_fu_forward_kernel_500072_501626),
    .in1(out_reg_133_reg_133),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501627 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i10_fu_forward_kernel_500072_501627),
    .in1(out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502411),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501628 (.out1(out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i10_fu_forward_kernel_500072_501627),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(5)) fu_forward_kernel_500072_501629 (.out1(out_ui_bit_ior_concat_expr_FU_124_i12_fu_forward_kernel_500072_501629),
    .in1(out_ui_lshift_expr_FU_32_0_32_159_i12_fu_forward_kernel_500072_503217),
    .in2(out_ui_bit_and_expr_FU_8_0_8_119_i9_fu_forward_kernel_500072_503220),
    .in3(out_const_19));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501630 (.out1(out_max_expr_FU_32_0_32_111_i11_fu_forward_kernel_500072_501630),
    .in1(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502414),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501631 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i11_fu_forward_kernel_500072_501631),
    .in1(out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502417),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501632 (.out1(out_ui_min_expr_FU_32_0_32_163_i11_fu_forward_kernel_500072_501632),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i11_fu_forward_kernel_500072_501631),
    .in2(out_const_38));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501633 (.out1(out_ui_bit_ior_concat_expr_FU_122_i4_fu_forward_kernel_500072_501633),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i4_fu_forward_kernel_500072_503230),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i7_fu_forward_kernel_500072_503233),
    .in3(out_const_8));
  max_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501634 (.out1(out_max_expr_FU_32_0_32_111_i12_fu_forward_kernel_500072_501634),
    .in1(out_UIdata_converter_FU_106_i0_fu_forward_kernel_500072_502420),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(4),
    .BITSIZE_out1(22),
    .PRECISION(32)) fu_forward_kernel_500072_501635 (.out1(out_ui_rshift_expr_FU_32_0_32_197_i12_fu_forward_kernel_500072_501635),
    .in1(out_IUdata_converter_FU_107_i0_fu_forward_kernel_500072_502423),
    .in2(out_const_15));
  ui_min_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_in2(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_501636 (.out1(out_ui_min_expr_FU_32_0_32_163_i12_fu_forward_kernel_500072_501636),
    .in1(out_ui_rshift_expr_FU_32_0_32_197_i12_fu_forward_kernel_500072_501635),
    .in2(out_const_38));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(9),
    .BITSIZE_out1(18),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501638 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i10_fu_forward_kernel_500072_501638),
    .clock(clock),
    .in1(out_reg_140_reg_140),
    .in2(out_const_24));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501639 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i13_fu_forward_kernel_500072_501639),
    .clock(clock),
    .in1(out_reg_145_reg_145),
    .in2(out_const_44));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(19),
    .BITSIZE_in2(7),
    .BITSIZE_in3(3),
    .BITSIZE_out1(19),
    .OFFSET_PARAMETER(7)) fu_forward_kernel_500072_501641 (.out1(out_ui_bit_ior_concat_expr_FU_126_i2_fu_forward_kernel_500072_501641),
    .in1(out_ui_lshift_expr_FU_32_0_32_156_i3_fu_forward_kernel_500072_503260),
    .in2(out_ui_bit_and_expr_FU_8_0_8_117_i2_fu_forward_kernel_500072_503263),
    .in3(out_const_30));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(9),
    .BITSIZE_out1(18),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501644 (.out1(out_ui_mult_expr_FU_16_16_16_0_166_i11_fu_forward_kernel_500072_501644),
    .clock(clock),
    .in1(out_reg_141_reg_141),
    .in2(out_const_14));
  ui_plus_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(19),
    .BITSIZE_out1(20)) fu_forward_kernel_500072_501645 (.out1(out_ui_plus_expr_FU_32_32_32_189_i13_fu_forward_kernel_500072_501645),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i11_fu_forward_kernel_500072_501644),
    .in2(out_ui_bit_ior_concat_expr_FU_126_i2_fu_forward_kernel_500072_501641));
  ui_mult_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_forward_kernel_500072_501646 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i14_fu_forward_kernel_500072_501646),
    .clock(clock),
    .in1(out_reg_146_reg_146),
    .in2(out_const_43));
  ui_ternary_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_501647 (.out1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i6_fu_forward_kernel_500072_501647),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i14_fu_forward_kernel_500072_501646),
    .in2(out_reg_58_reg_58),
    .in3(out_ui_mult_expr_FU_32_32_32_0_167_i13_fu_forward_kernel_500072_501639));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(3),
    .BITSIZE_out1(13),
    .PRECISION(32)) fu_forward_kernel_500072_501648 (.out1(out_ui_lshift_expr_FU_16_0_16_145_i1_fu_forward_kernel_500072_501648),
    .in1(out_ui_min_expr_FU_32_0_32_163_i12_fu_forward_kernel_500072_501636),
    .in2(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501649 (.out1(out_ui_bit_ior_concat_expr_FU_122_i5_fu_forward_kernel_500072_501649),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i5_fu_forward_kernel_500072_503275),
    .in2(out_reg_151_reg_151),
    .in3(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_501651 (.out1(out_ui_bit_ior_concat_expr_FU_128_i1_fu_forward_kernel_500072_501651),
    .in1(out_ui_lshift_expr_FU_32_0_32_157_i3_fu_forward_kernel_500072_503290),
    .in2(out_reg_153_reg_153),
    .in3(out_const_25));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501652 (.out1(out_ui_bit_ior_concat_expr_FU_122_i6_fu_forward_kernel_500072_501652),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i6_fu_forward_kernel_500072_503303),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i9_fu_forward_kernel_500072_503306),
    .in3(out_const_8));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_in3(3),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(4)) fu_forward_kernel_500072_501654 (.out1(out_ui_bit_ior_concat_expr_FU_122_i7_fu_forward_kernel_500072_501654),
    .in1(out_ui_lshift_expr_FU_32_0_32_158_i7_fu_forward_kernel_500072_503316),
    .in2(out_ui_bit_and_expr_FU_8_0_8_116_i10_fu_forward_kernel_500072_503319),
    .in3(out_const_8));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_forward_kernel_500072_501655 (.out1(out_ui_pointer_plus_expr_FU_32_0_32_190_i0_fu_forward_kernel_500072_501655),
    .in1(out_addr_expr_FU_16_i0_fu_forward_kernel_500072_502427),
    .in2(out_const_8));
  ui_ne_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502029 (.out1(out_ui_ne_expr_FU_32_0_32_168_i0_fu_forward_kernel_500072_502029),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i0_fu_forward_kernel_500072_500094),
    .in2(out_const_12));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502034 (.out1(out_addr_expr_FU_7_i0_fu_forward_kernel_500072_502034),
    .in1(out_conv_out_const_61_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502037 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i0_fu_forward_kernel_500072_502037),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i0_fu_forward_kernel_500072_500132),
    .in2(out_const_7));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502041 (.out1(out_ui_eq_expr_FU_32_0_32_141_i0_fu_forward_kernel_500072_502041),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i2_fu_forward_kernel_500072_500206),
    .in2(out_const_9));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502044 (.out1(out_ui_eq_expr_FU_32_0_32_141_i1_fu_forward_kernel_500072_502044),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i4_fu_forward_kernel_500072_500469),
    .in2(out_const_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502047 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i1_fu_forward_kernel_500072_502047),
    .in1(out_reg_62_reg_62),
    .in2(out_const_7));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502050 (.out1(out_UIdata_converter_FU_35_i0_fu_forward_kernel_500072_502050),
    .in1(out_ui_bit_ior_concat_expr_FU_126_i0_fu_forward_kernel_500072_500507));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502055 (.out1(out_IUdata_converter_FU_36_i0_fu_forward_kernel_500072_502055),
    .in1(out_max_expr_FU_32_0_32_111_i0_fu_forward_kernel_500072_500508));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502062 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i2_fu_forward_kernel_500072_502062),
    .in1(out_reg_71_reg_71),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502067 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i3_fu_forward_kernel_500072_502067),
    .in1(out_ui_lshift_expr_FU_32_0_32_153_i0_fu_forward_kernel_500072_500517),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502072 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i4_fu_forward_kernel_500072_502072),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_132_i1_fu_forward_kernel_500072_500522),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502077 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i5_fu_forward_kernel_500072_502077),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_forward_kernel_500072_500527),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502082 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i6_fu_forward_kernel_500072_502082),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_134_i0_fu_forward_kernel_500072_500532),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502087 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i7_fu_forward_kernel_500072_502087),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_135_i0_fu_forward_kernel_500072_500537),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502092 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i8_fu_forward_kernel_500072_502092),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_136_i0_fu_forward_kernel_500072_500542),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502097 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i9_fu_forward_kernel_500072_502097),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_137_i0_fu_forward_kernel_500072_500547),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502102 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i10_fu_forward_kernel_500072_502102),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_138_i0_fu_forward_kernel_500072_500552),
    .in2(out_const_7));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(9),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502104 (.out1(out_ui_eq_expr_FU_32_0_32_142_i0_fu_forward_kernel_500072_502104),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i6_fu_forward_kernel_500072_500557),
    .in2(out_const_11));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502112 (.out1(out_addr_expr_FU_15_i0_fu_forward_kernel_500072_502112),
    .in1(out_conv_out_const_64_14_32));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502152 (.out1(out_addr_expr_FU_14_i0_fu_forward_kernel_500072_502152),
    .in1(out_conv_out_const_63_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502156 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i11_fu_forward_kernel_500072_502156),
    .in1(out_reg_30_reg_30),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_502159 (.out1(out_ui_bit_ior_concat_expr_FU_125_i5_fu_forward_kernel_500072_502159),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i18_fu_forward_kernel_500072_502539),
    .in2(out_ui_bit_and_expr_FU_8_0_8_118_i0_fu_forward_kernel_500072_502542),
    .in3(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502164 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i12_fu_forward_kernel_500072_502164),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_7));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502166 (.out1(out_ui_lt_expr_FU_32_0_32_162_i0_fu_forward_kernel_500072_502166),
    .in1(out_ui_bit_ior_expr_FU_32_32_32_139_i3_fu_forward_kernel_500072_500439),
    .in2(out_const_10));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502172 (.out1(out_truth_and_expr_FU_1_0_1_112_i0_fu_forward_kernel_500072_502172),
    .in1(out_truth_and_expr_FU_1_0_1_112_i10_fu_forward_kernel_500072_502595),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502174 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i0_fu_forward_kernel_500072_502174),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i9_fu_forward_kernel_500072_502603),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_502177 (.out1(out_UIdata_converter_FU_49_i0_fu_forward_kernel_500072_502177),
    .in1(out_BMEMORY_CTRLN_109_i0_BMEMORY_CTRLN_109_i0));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502180 (.out1(out_truth_and_expr_FU_1_0_1_112_i1_fu_forward_kernel_500072_502180),
    .in1(out_truth_and_expr_FU_1_0_1_112_i11_fu_forward_kernel_500072_502606),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502185 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i13_fu_forward_kernel_500072_502185),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i3_fu_forward_kernel_500072_500387),
    .in2(out_const_7));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502187 (.out1(out_ui_lt_expr_FU_32_0_32_162_i1_fu_forward_kernel_500072_502187),
    .in1(out_ui_bit_ior_expr_FU_32_32_32_139_i2_fu_forward_kernel_500072_500360),
    .in2(out_const_10));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502191 (.out1(out_truth_and_expr_FU_1_0_1_112_i2_fu_forward_kernel_500072_502191),
    .in1(out_truth_and_expr_FU_1_0_1_112_i12_fu_forward_kernel_500072_502625),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502193 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i1_fu_forward_kernel_500072_502193),
    .in1(out_ui_cond_expr_FU_32_32_32_32_140_i2_fu_forward_kernel_500072_500374),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_502196 (.out1(out_UIdata_converter_FU_51_i0_fu_forward_kernel_500072_502196),
    .in1(out_BMEMORY_CTRLN_109_i0_BMEMORY_CTRLN_109_i0));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502199 (.out1(out_truth_and_expr_FU_1_0_1_112_i3_fu_forward_kernel_500072_502199),
    .in1(out_truth_and_expr_FU_1_0_1_112_i13_fu_forward_kernel_500072_502629),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502204 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i14_fu_forward_kernel_500072_502204),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i3_fu_forward_kernel_500072_500425),
    .in2(out_const_7));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502206 (.out1(out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206),
    .in1(out_ui_bit_ior_expr_FU_32_32_32_139_i0_fu_forward_kernel_500072_500185),
    .in2(out_const_10));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502210 (.out1(out_truth_and_expr_FU_1_0_1_112_i4_fu_forward_kernel_500072_502210),
    .in1(out_truth_and_expr_FU_1_0_1_112_i14_fu_forward_kernel_500072_502661),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502212 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i2_fu_forward_kernel_500072_502212),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i11_fu_forward_kernel_500072_502669),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_502215 (.out1(out_UIdata_converter_FU_53_i0_fu_forward_kernel_500072_502215),
    .in1(out_BMEMORY_CTRLN_109_i1_BMEMORY_CTRLN_109_i0));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502218 (.out1(out_truth_and_expr_FU_1_0_1_112_i5_fu_forward_kernel_500072_502218),
    .in1(out_truth_and_expr_FU_1_0_1_112_i15_fu_forward_kernel_500072_502672),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502223 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i15_fu_forward_kernel_500072_502223),
    .in1(out_ui_plus_expr_FU_32_0_32_174_i0_fu_forward_kernel_500072_500301),
    .in2(out_const_7));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502226 (.out1(out_truth_and_expr_FU_1_0_1_112_i6_fu_forward_kernel_500072_502226),
    .in1(out_truth_and_expr_FU_1_0_1_112_i16_fu_forward_kernel_500072_502691),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502228 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i3_fu_forward_kernel_500072_502228),
    .in1(out_ui_cond_expr_FU_32_32_32_32_140_i0_fu_forward_kernel_500072_500229),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_502231 (.out1(out_UIdata_converter_FU_55_i0_fu_forward_kernel_500072_502231),
    .in1(out_BMEMORY_CTRLN_109_i0_BMEMORY_CTRLN_109_i0));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502234 (.out1(out_truth_and_expr_FU_1_0_1_112_i7_fu_forward_kernel_500072_502234),
    .in1(out_truth_and_expr_FU_1_0_1_112_i17_fu_forward_kernel_500072_502695),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502239 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i16_fu_forward_kernel_500072_502239),
    .in1(out_ui_bit_ior_concat_expr_FU_125_i0_fu_forward_kernel_500072_500346),
    .in2(out_const_7));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502241 (.out1(out_ui_lt_expr_FU_32_0_32_162_i3_fu_forward_kernel_500072_502241),
    .in1(out_ui_bit_ior_expr_FU_32_32_32_139_i1_fu_forward_kernel_500072_500319),
    .in2(out_const_10));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502245 (.out1(out_truth_and_expr_FU_1_0_1_112_i8_fu_forward_kernel_500072_502245),
    .in1(out_truth_and_expr_FU_1_0_1_112_i18_fu_forward_kernel_500072_502726),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502247 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i4_fu_forward_kernel_500072_502247),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i12_fu_forward_kernel_500072_502734),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) fu_forward_kernel_500072_502250 (.out1(out_UIdata_converter_FU_57_i0_fu_forward_kernel_500072_502250),
    .in1(out_BMEMORY_CTRLN_109_i1_BMEMORY_CTRLN_109_i0));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502253 (.out1(out_truth_and_expr_FU_1_0_1_112_i9_fu_forward_kernel_500072_502253),
    .in1(out_truth_and_expr_FU_1_0_1_112_i19_fu_forward_kernel_500072_502737),
    .in2(out_const_6));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502256 (.out1(out_IUdata_converter_FU_59_i0_fu_forward_kernel_500072_502256),
    .in1(out_cond_expr_FU_16_16_16_16_110_i0_fu_forward_kernel_500072_500172));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502259 (.out1(out_IUdata_converter_FU_60_i0_fu_forward_kernel_500072_502259),
    .in1(out_cond_expr_FU_16_16_16_16_110_i1_fu_forward_kernel_500072_500312));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502262 (.out1(out_IUdata_converter_FU_61_i0_fu_forward_kernel_500072_502262),
    .in1(out_cond_expr_FU_16_16_16_16_110_i2_fu_forward_kernel_500072_500353));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502265 (.out1(out_IUdata_converter_FU_62_i0_fu_forward_kernel_500072_502265),
    .in1(out_cond_expr_FU_16_16_16_16_110_i3_fu_forward_kernel_500072_500398));
  IUdata_converter_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502268 (.out1(out_IUdata_converter_FU_63_i0_fu_forward_kernel_500072_502268),
    .in1(out_cond_expr_FU_16_16_16_16_110_i4_fu_forward_kernel_500072_500432));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502270 (.out1(out_ui_eq_expr_FU_32_0_32_143_i0_fu_forward_kernel_500072_502270),
    .in1(out_ui_plus_expr_FU_32_0_32_173_i1_fu_forward_kernel_500072_500199),
    .in2(out_const_19));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502275 (.out1(out_addr_expr_FU_13_i0_fu_forward_kernel_500072_502275),
    .in1(out_conv_out_const_62_14_32));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502306 (.out1(out_UIdata_converter_FU_66_i0_fu_forward_kernel_500072_502306),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i5_fu_forward_kernel_500072_501531));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502309 (.out1(out_IUdata_converter_FU_67_i0_fu_forward_kernel_500072_502309),
    .in1(out_max_expr_FU_32_0_32_111_i1_fu_forward_kernel_500072_501532));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502312 (.out1(out_UIdata_converter_FU_70_i0_fu_forward_kernel_500072_502312),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i6_fu_forward_kernel_500072_501535));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502315 (.out1(out_IUdata_converter_FU_71_i0_fu_forward_kernel_500072_502315),
    .in1(out_max_expr_FU_32_0_32_111_i2_fu_forward_kernel_500072_501536));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502318 (.out1(out_UIdata_converter_FU_74_i0_fu_forward_kernel_500072_502318),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i1_fu_forward_kernel_500072_501539));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502321 (.out1(out_IUdata_converter_FU_75_i0_fu_forward_kernel_500072_502321),
    .in1(out_max_expr_FU_32_0_32_111_i3_fu_forward_kernel_500072_501540));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502324 (.out1(out_UIdata_converter_FU_79_i0_fu_forward_kernel_500072_502324),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i2_fu_forward_kernel_500072_501543));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502327 (.out1(out_IUdata_converter_FU_80_i0_fu_forward_kernel_500072_502327),
    .in1(out_max_expr_FU_32_0_32_111_i4_fu_forward_kernel_500072_501544));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502330 (.out1(out_UIdata_converter_FU_83_i0_fu_forward_kernel_500072_502330),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i7_fu_forward_kernel_500072_501547));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502333 (.out1(out_IUdata_converter_FU_84_i0_fu_forward_kernel_500072_502333),
    .in1(out_max_expr_FU_32_0_32_111_i5_fu_forward_kernel_500072_501548));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502336 (.out1(out_UIdata_converter_FU_85_i0_fu_forward_kernel_500072_502336),
    .in1(out_reg_65_reg_65));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502339 (.out1(out_IUdata_converter_FU_86_i0_fu_forward_kernel_500072_502339),
    .in1(out_max_expr_FU_32_0_32_111_i6_fu_forward_kernel_500072_501551));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502342 (.out1(out_UIdata_converter_FU_90_i0_fu_forward_kernel_500072_502342),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i8_fu_forward_kernel_500072_501554));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502345 (.out1(out_IUdata_converter_FU_91_i0_fu_forward_kernel_500072_502345),
    .in1(out_max_expr_FU_32_0_32_111_i7_fu_forward_kernel_500072_501555));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502348 (.out1(out_UIdata_converter_FU_94_i0_fu_forward_kernel_500072_502348),
    .in1(out_ui_bit_ior_concat_expr_FU_127_i0_fu_forward_kernel_500072_501558));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502351 (.out1(out_IUdata_converter_FU_95_i0_fu_forward_kernel_500072_502351),
    .in1(out_max_expr_FU_32_0_32_111_i8_fu_forward_kernel_500072_501559));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(12),
    .PRECISION(32)) fu_forward_kernel_500072_502355 (.out1(out_ui_lshift_expr_FU_16_0_16_146_i0_fu_forward_kernel_500072_502355),
    .in1(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534),
    .in2(out_const_25));
  ui_minus_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(9),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502358 (.out1(out_ui_minus_expr_FU_16_16_16_164_i0_fu_forward_kernel_500072_502358),
    .in1(out_ui_lshift_expr_FU_16_0_16_146_i0_fu_forward_kernel_500072_502355),
    .in2(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502361 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i17_fu_forward_kernel_500072_502361),
    .in1(out_ui_minus_expr_FU_16_16_16_164_i0_fu_forward_kernel_500072_502358),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(12),
    .PRECISION(32)) fu_forward_kernel_500072_502364 (.out1(out_ui_lshift_expr_FU_16_0_16_146_i1_fu_forward_kernel_500072_502364),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538),
    .in2(out_const_25));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(13),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(13),
    .OFFSET_PARAMETER(3)) fu_forward_kernel_500072_502367 (.out1(out_ui_bit_ior_concat_expr_FU_129_i0_fu_forward_kernel_500072_502367),
    .in1(out_ui_lshift_expr_FU_16_0_16_146_i3_fu_forward_kernel_500072_502885),
    .in2(out_ui_bit_and_expr_FU_8_0_8_121_i0_fu_forward_kernel_500072_502888),
    .in3(out_const_25));
  ui_lshift_expr_FU #(.BITSIZE_in1(13),
    .BITSIZE_in2(2),
    .BITSIZE_out1(15),
    .PRECISION(32)) fu_forward_kernel_500072_502370 (.out1(out_ui_lshift_expr_FU_16_0_16_147_i0_fu_forward_kernel_500072_502370),
    .in1(out_ui_bit_ior_concat_expr_FU_129_i0_fu_forward_kernel_500072_502367),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(12),
    .PRECISION(32)) fu_forward_kernel_500072_502376 (.out1(out_ui_lshift_expr_FU_16_0_16_146_i2_fu_forward_kernel_500072_502376),
    .in1(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546),
    .in2(out_const_25));
  ui_minus_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(9),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502379 (.out1(out_ui_minus_expr_FU_16_16_16_164_i1_fu_forward_kernel_500072_502379),
    .in1(out_ui_lshift_expr_FU_16_0_16_146_i2_fu_forward_kernel_500072_502376),
    .in2(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_502385 (.out1(out_ui_lshift_expr_FU_16_0_16_147_i1_fu_forward_kernel_500072_502385),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(12),
    .OFFSET_PARAMETER(2)) fu_forward_kernel_500072_502388 (.out1(out_ui_bit_ior_concat_expr_FU_130_i0_fu_forward_kernel_500072_502388),
    .in1(out_ui_lshift_expr_FU_16_0_16_147_i2_fu_forward_kernel_500072_503082),
    .in2(out_ui_bit_and_expr_FU_8_0_8_118_i5_fu_forward_kernel_500072_503085),
    .in3(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(10),
    .PRECISION(32)) fu_forward_kernel_500072_502391 (.out1(out_ui_lshift_expr_FU_16_0_16_148_i0_fu_forward_kernel_500072_502391),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561),
    .in2(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(11),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_502394 (.out1(out_ui_bit_ior_concat_expr_FU_131_i0_fu_forward_kernel_500072_502394),
    .in1(out_ui_lshift_expr_FU_16_0_16_148_i3_fu_forward_kernel_500072_503142),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i9_fu_forward_kernel_500072_503146),
    .in3(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_out1(12),
    .PRECISION(32)) fu_forward_kernel_500072_502397 (.out1(out_ui_lshift_expr_FU_16_0_16_148_i1_fu_forward_kernel_500072_502397),
    .in1(out_ui_bit_ior_concat_expr_FU_131_i0_fu_forward_kernel_500072_502394),
    .in2(out_const_6));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502402 (.out1(out_UIdata_converter_FU_98_i0_fu_forward_kernel_500072_502402),
    .in1(out_ui_bit_ior_concat_expr_FU_126_i1_fu_forward_kernel_500072_501621));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502405 (.out1(out_IUdata_converter_FU_99_i0_fu_forward_kernel_500072_502405),
    .in1(out_max_expr_FU_32_0_32_111_i9_fu_forward_kernel_500072_501622));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502408 (.out1(out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502408),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i11_fu_forward_kernel_500072_501625));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502411 (.out1(out_IUdata_converter_FU_102_i0_fu_forward_kernel_500072_502411),
    .in1(out_max_expr_FU_32_0_32_111_i10_fu_forward_kernel_500072_501626));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502414 (.out1(out_UIdata_converter_FU_103_i0_fu_forward_kernel_500072_502414),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i12_fu_forward_kernel_500072_501629));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502417 (.out1(out_IUdata_converter_FU_104_i0_fu_forward_kernel_500072_502417),
    .in1(out_max_expr_FU_32_0_32_111_i11_fu_forward_kernel_500072_501630));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502420 (.out1(out_UIdata_converter_FU_106_i0_fu_forward_kernel_500072_502420),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i4_fu_forward_kernel_500072_501633));
  IUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502423 (.out1(out_IUdata_converter_FU_107_i0_fu_forward_kernel_500072_502423),
    .in1(out_max_expr_FU_32_0_32_111_i12_fu_forward_kernel_500072_501634));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_502427 (.out1(out_addr_expr_FU_16_i0_fu_forward_kernel_500072_502427),
    .in1(out_conv_out_const_65_14_32));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(10),
    .PRECISION(32)) fu_forward_kernel_500072_502431 (.out1(out_ui_lshift_expr_FU_16_0_16_148_i2_fu_forward_kernel_500072_502431),
    .in1(out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628),
    .in2(out_const_6));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(11),
    .OFFSET_PARAMETER(1)) fu_forward_kernel_500072_502434 (.out1(out_ui_bit_ior_concat_expr_FU_131_i1_fu_forward_kernel_500072_502434),
    .in1(out_ui_lshift_expr_FU_16_0_16_148_i4_fu_forward_kernel_500072_503245),
    .in2(out_ui_bit_and_expr_FU_1_0_1_115_i12_fu_forward_kernel_500072_503248),
    .in3(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(3),
    .BITSIZE_out1(18),
    .PRECISION(32)) fu_forward_kernel_500072_502438 (.out1(out_ui_lshift_expr_FU_32_0_32_156_i0_fu_forward_kernel_500072_502438),
    .in1(out_ui_bit_ior_concat_expr_FU_131_i1_fu_forward_kernel_500072_502434),
    .in2(out_const_30));
  ui_lshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(3),
    .BITSIZE_out1(14),
    .PRECISION(32)) fu_forward_kernel_500072_502442 (.out1(out_ui_lshift_expr_FU_16_0_16_149_i0_fu_forward_kernel_500072_502442),
    .in1(out_ui_min_expr_FU_32_0_32_163_i12_fu_forward_kernel_500072_501636),
    .in2(out_const_19));
  ui_minus_expr_FU #(.BITSIZE_in1(14),
    .BITSIZE_in2(9),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_502445 (.out1(out_ui_minus_expr_FU_16_16_16_164_i2_fu_forward_kernel_500072_502445),
    .in1(out_reg_148_reg_148),
    .in2(out_reg_147_reg_147));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502448 (.out1(out_ui_lshift_expr_FU_32_0_32_157_i0_fu_forward_kernel_500072_502448),
    .in1(out_ui_minus_expr_FU_16_16_16_164_i2_fu_forward_kernel_500072_502445),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502468 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i0_fu_forward_kernel_500072_502468),
    .in1(out_reg_8_reg_8),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502472 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i1_fu_forward_kernel_500072_502472),
    .in1(out_ui_lshift_expr_FU_32_0_32_152_i0_fu_forward_kernel_500072_500474),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502475 (.out1(out_ui_plus_expr_FU_32_32_32_189_i14_fu_forward_kernel_500072_502475),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i0_fu_forward_kernel_500072_502468),
    .in2(out_reg_10_reg_10));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502479 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i0_fu_forward_kernel_500072_502479),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i14_fu_forward_kernel_500072_502475),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502484 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i0_fu_forward_kernel_500072_502484),
    .in1(out_reg_8_reg_8),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502489 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i0_fu_forward_kernel_500072_502489),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502492 (.out1(out_ui_plus_expr_FU_32_0_32_175_i0_fu_forward_kernel_500072_502492),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i0_fu_forward_kernel_500072_502489),
    .in2(out_const_60));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502495 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495),
    .in1(out_ui_plus_expr_FU_32_0_32_175_i0_fu_forward_kernel_500072_502492),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502500 (.out1(out_ui_plus_expr_FU_32_0_32_176_i0_fu_forward_kernel_500072_502500),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i0_fu_forward_kernel_500072_502489),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502503 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i6_fu_forward_kernel_500072_502503),
    .in1(out_ui_plus_expr_FU_32_0_32_176_i0_fu_forward_kernel_500072_502500),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_502515 (.out1(out_ui_rshift_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502515),
    .in1(out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500111_0),
    .in2(out_const_30));
  ui_plus_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(5),
    .BITSIZE_out1(25)) fu_forward_kernel_500072_502519 (.out1(out_ui_plus_expr_FU_32_0_32_177_i0_fu_forward_kernel_500072_502519),
    .in1(out_ui_rshift_expr_FU_32_0_32_200_i0_fu_forward_kernel_500072_502515),
    .in2(out_const_27));
  ui_lshift_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502522 (.out1(out_ui_lshift_expr_FU_32_0_32_156_i1_fu_forward_kernel_500072_502522),
    .in1(out_ui_plus_expr_FU_32_0_32_177_i0_fu_forward_kernel_500072_502519),
    .in2(out_const_30));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) fu_forward_kernel_500072_502526 (.out1(out_ui_bit_and_expr_FU_8_0_8_117_i0_fu_forward_kernel_500072_502526),
    .in1(out_ARRAY_1D_STD_BRAM_NN_0_i0_array_500111_0),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502531 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_502531),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i11_fu_forward_kernel_500072_502156),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502534 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_502534),
    .in1(out_reg_30_reg_30),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502536 (.out1(out_ui_plus_expr_FU_32_32_32_189_i15_fu_forward_kernel_500072_502536),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i0_fu_forward_kernel_500072_502531),
    .in2(out_ui_rshift_expr_FU_32_0_32_201_i1_fu_forward_kernel_500072_502534));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502539 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i18_fu_forward_kernel_500072_502539),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i15_fu_forward_kernel_500072_502536),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502542 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i0_fu_forward_kernel_500072_502542),
    .in1(out_reg_30_reg_30),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502546 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i1_fu_forward_kernel_500072_502546),
    .in1(out_reg_30_reg_30),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502549 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i2_fu_forward_kernel_500072_502549),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i1_fu_forward_kernel_500072_500201),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502551 (.out1(out_ui_plus_expr_FU_32_32_32_189_i16_fu_forward_kernel_500072_502551),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i1_fu_forward_kernel_500072_502546),
    .in2(out_reg_11_reg_11));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502554 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i7_fu_forward_kernel_500072_502554),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i16_fu_forward_kernel_500072_502551),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502557 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i0_fu_forward_kernel_500072_502557),
    .in1(out_reg_30_reg_30),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502561 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i3_fu_forward_kernel_500072_502561),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i2_fu_forward_kernel_500072_500193),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502563 (.out1(out_ui_plus_expr_FU_0_32_32_171_i0_fu_forward_kernel_500072_502563),
    .in1(out_const_60),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i3_fu_forward_kernel_500072_502561));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502566 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i8_fu_forward_kernel_500072_502566),
    .in1(out_ui_plus_expr_FU_0_32_32_171_i0_fu_forward_kernel_500072_502563),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502569 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i1_fu_forward_kernel_500072_502569),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i2_fu_forward_kernel_500072_500193),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502573 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i0_fu_forward_kernel_500072_502573),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495),
    .in2(out_const_19));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502576 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i1_fu_forward_kernel_500072_502576),
    .in1(out_ui_lshift_expr_FU_32_0_32_151_i0_fu_forward_kernel_500072_500236),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502578 (.out1(out_ui_plus_expr_FU_32_32_32_189_i17_fu_forward_kernel_500072_502578),
    .in1(out_reg_17_reg_17),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502581 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i0_fu_forward_kernel_500072_502581),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i17_fu_forward_kernel_500072_502578),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502584 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i1_fu_forward_kernel_500072_502584),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i21_fu_forward_kernel_500072_503323),
    .in2(out_const_33));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502595 (.out1(out_truth_and_expr_FU_1_0_1_112_i10_fu_forward_kernel_500072_502595),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i0_fu_forward_kernel_500072_502166),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502599 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i4_fu_forward_kernel_500072_502599),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i4_fu_forward_kernel_500072_500456),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502603 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i9_fu_forward_kernel_500072_502603),
    .in1(out_ui_cond_expr_FU_32_32_32_32_140_i4_fu_forward_kernel_500072_500453),
    .in2(out_const_6));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502606 (.out1(out_truth_and_expr_FU_1_0_1_112_i11_fu_forward_kernel_500072_502606),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i0_fu_forward_kernel_500072_502166),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502610 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i2_fu_forward_kernel_500072_502610),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i0_fu_forward_kernel_500072_500138),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502615 (.out1(out_ui_plus_expr_FU_32_32_32_189_i18_fu_forward_kernel_500072_502615),
    .in1(out_reg_19_reg_19),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502618 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i1_fu_forward_kernel_500072_502618),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i18_fu_forward_kernel_500072_502615),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502621 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i0_fu_forward_kernel_500072_502621),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i0_fu_forward_kernel_500072_500138),
    .in2(out_const_35));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502625 (.out1(out_truth_and_expr_FU_1_0_1_112_i12_fu_forward_kernel_500072_502625),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i1_fu_forward_kernel_500072_502187),
    .in2(out_const_6));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502629 (.out1(out_truth_and_expr_FU_1_0_1_112_i13_fu_forward_kernel_500072_502629),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i1_fu_forward_kernel_500072_502187),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_502633 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i5_fu_forward_kernel_500072_502633),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_502636 (.out1(out_ui_plus_expr_FU_32_0_32_176_i1_fu_forward_kernel_500072_502636),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i5_fu_forward_kernel_500072_502633),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502639 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i10_fu_forward_kernel_500072_502639),
    .in1(out_ui_plus_expr_FU_32_0_32_176_i1_fu_forward_kernel_500072_502636),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502642 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i2_fu_forward_kernel_500072_502642),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502646 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i3_fu_forward_kernel_500072_502646),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502651 (.out1(out_ui_plus_expr_FU_32_32_32_189_i19_fu_forward_kernel_500072_502651),
    .in1(out_reg_21_reg_21),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502654 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i2_fu_forward_kernel_500072_502654),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i19_fu_forward_kernel_500072_502651),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502657 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i2_fu_forward_kernel_500072_502657),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i22_fu_forward_kernel_500072_503334),
    .in2(out_const_33));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502661 (.out1(out_truth_and_expr_FU_1_0_1_112_i14_fu_forward_kernel_500072_502661),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502665 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i6_fu_forward_kernel_500072_502665),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i3_fu_forward_kernel_500072_500415),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502669 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i11_fu_forward_kernel_500072_502669),
    .in1(out_ui_cond_expr_FU_32_32_32_32_140_i3_fu_forward_kernel_500072_500412),
    .in2(out_const_6));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502672 (.out1(out_truth_and_expr_FU_1_0_1_112_i15_fu_forward_kernel_500072_502672),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502676 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i4_fu_forward_kernel_500072_502676),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_forward_kernel_500072_500139),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502681 (.out1(out_ui_plus_expr_FU_32_32_32_189_i20_fu_forward_kernel_500072_502681),
    .in1(out_reg_23_reg_23),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502684 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i3_fu_forward_kernel_500072_502684),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i20_fu_forward_kernel_500072_502681),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502687 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i1_fu_forward_kernel_500072_502687),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_forward_kernel_500072_500139),
    .in2(out_const_35));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502691 (.out1(out_truth_and_expr_FU_1_0_1_112_i16_fu_forward_kernel_500072_502691),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206),
    .in2(out_const_6));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502695 (.out1(out_truth_and_expr_FU_1_0_1_112_i17_fu_forward_kernel_500072_502695),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i2_fu_forward_kernel_500072_502206),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502699 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_502699),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(1),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_502701 (.out1(out_ui_plus_expr_FU_32_0_32_176_i2_fu_forward_kernel_500072_502701),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i2_fu_forward_kernel_500072_502699),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502704 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i19_fu_forward_kernel_500072_502704),
    .in1(out_ui_plus_expr_FU_32_0_32_176_i2_fu_forward_kernel_500072_502701),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502707 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i1_fu_forward_kernel_500072_502707),
    .in1(out_ASSIGN_UNSIGNED_FU_48_i0_fu_forward_kernel_500072_500305),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502711 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i5_fu_forward_kernel_500072_502711),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i6_fu_forward_kernel_500072_502503),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502716 (.out1(out_ui_plus_expr_FU_32_32_32_189_i21_fu_forward_kernel_500072_502716),
    .in1(out_reg_25_reg_25),
    .in2(out_reg_47_reg_47));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502719 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i4_fu_forward_kernel_500072_502719),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i21_fu_forward_kernel_500072_502716),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502722 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i3_fu_forward_kernel_500072_502722),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i23_fu_forward_kernel_500072_503345),
    .in2(out_const_33));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502726 (.out1(out_truth_and_expr_FU_1_0_1_112_i18_fu_forward_kernel_500072_502726),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i3_fu_forward_kernel_500072_502241),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502730 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i7_fu_forward_kernel_500072_502730),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i1_fu_forward_kernel_500072_500336),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502734 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i12_fu_forward_kernel_500072_502734),
    .in1(out_ui_cond_expr_FU_32_32_32_32_140_i1_fu_forward_kernel_500072_500333),
    .in2(out_const_6));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502737 (.out1(out_truth_and_expr_FU_1_0_1_112_i19_fu_forward_kernel_500072_502737),
    .in1(out_ui_lt_expr_FU_32_0_32_162_i3_fu_forward_kernel_500072_502241),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502741 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i6_fu_forward_kernel_500072_502741),
    .in1(out_reg_70_reg_70),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(4),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502744 (.out1(out_ui_plus_expr_FU_32_0_32_178_i0_fu_forward_kernel_500072_502744),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i6_fu_forward_kernel_500072_502741),
    .in2(out_const_20));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502747 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i5_fu_forward_kernel_500072_502747),
    .in1(out_ui_plus_expr_FU_32_0_32_178_i0_fu_forward_kernel_500072_502744),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502750 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i2_fu_forward_kernel_500072_502750),
    .in1(out_reg_70_reg_70),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502754 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i7_fu_forward_kernel_500072_502754),
    .in1(out_reg_69_reg_69),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(1),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502756 (.out1(out_ui_plus_expr_FU_32_0_32_176_i3_fu_forward_kernel_500072_502756),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i7_fu_forward_kernel_500072_502754),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502759 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i6_fu_forward_kernel_500072_502759),
    .in1(out_ui_plus_expr_FU_32_0_32_176_i3_fu_forward_kernel_500072_502756),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502762 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i3_fu_forward_kernel_500072_502762),
    .in1(out_reg_69_reg_69),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502766 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i2_fu_forward_kernel_500072_502766),
    .in1(out_reg_68_reg_68),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(4),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_502769 (.out1(out_ui_plus_expr_FU_32_0_32_179_i0_fu_forward_kernel_500072_502769),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i2_fu_forward_kernel_500072_502766),
    .in2(out_const_29));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502772 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i1_fu_forward_kernel_500072_502772),
    .in1(out_ui_plus_expr_FU_32_0_32_179_i0_fu_forward_kernel_500072_502769),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502775 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i4_fu_forward_kernel_500072_502775),
    .in1(out_reg_68_reg_68),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502779 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i3_fu_forward_kernel_500072_502779),
    .in1(out_reg_67_reg_67),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(5),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_502782 (.out1(out_ui_plus_expr_FU_32_0_32_180_i0_fu_forward_kernel_500072_502782),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i3_fu_forward_kernel_500072_502779),
    .in2(out_const_18));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502785 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i2_fu_forward_kernel_500072_502785),
    .in1(out_ui_plus_expr_FU_32_0_32_180_i0_fu_forward_kernel_500072_502782),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_502788 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i5_fu_forward_kernel_500072_502788),
    .in1(out_reg_67_reg_67),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502792 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i8_fu_forward_kernel_500072_502792),
    .in1(out_reg_66_reg_66),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502794 (.out1(out_ui_plus_expr_FU_32_0_32_181_i0_fu_forward_kernel_500072_502794),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i8_fu_forward_kernel_500072_502792),
    .in2(out_const_57));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502797 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i7_fu_forward_kernel_500072_502797),
    .in1(out_ui_plus_expr_FU_32_0_32_181_i0_fu_forward_kernel_500072_502794),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502800 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i4_fu_forward_kernel_500072_502800),
    .in1(out_reg_66_reg_66),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502804 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i9_fu_forward_kernel_500072_502804),
    .in1(out_reg_64_reg_64),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502807 (.out1(out_ui_plus_expr_FU_32_0_32_182_i0_fu_forward_kernel_500072_502807),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i9_fu_forward_kernel_500072_502804),
    .in2(out_const_45));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502810 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i8_fu_forward_kernel_500072_502810),
    .in1(out_ui_plus_expr_FU_32_0_32_182_i0_fu_forward_kernel_500072_502807),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502813 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i5_fu_forward_kernel_500072_502813),
    .in1(out_reg_64_reg_64),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(26),
    .PRECISION(32)) fu_forward_kernel_500072_502818 (.out1(out_ui_rshift_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502818),
    .in1(out_reg_63_reg_63),
    .in2(out_const_26));
  ui_plus_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(26),
    .BITSIZE_out1(26)) fu_forward_kernel_500072_502820 (.out1(out_ui_plus_expr_FU_32_0_32_183_i0_fu_forward_kernel_500072_502820),
    .in1(out_ui_rshift_expr_FU_32_0_32_203_i0_fu_forward_kernel_500072_502818),
    .in2(out_const_53));
  ui_lshift_expr_FU #(.BITSIZE_in1(26),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502823 (.out1(out_ui_lshift_expr_FU_32_0_32_160_i0_fu_forward_kernel_500072_502823),
    .in1(out_ui_plus_expr_FU_32_0_32_183_i0_fu_forward_kernel_500072_502820),
    .in2(out_const_26));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_forward_kernel_500072_502826 (.out1(out_ui_bit_and_expr_FU_8_0_8_120_i0_fu_forward_kernel_500072_502826),
    .in1(out_reg_63_reg_63),
    .in2(out_const_36));
  ui_lshift_expr_FU #(.BITSIZE_in1(15),
    .BITSIZE_in2(2),
    .BITSIZE_out1(17),
    .PRECISION(32)) fu_forward_kernel_500072_502834 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i20_fu_forward_kernel_500072_502834),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i0_fu_forward_kernel_500072_501566),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(2),
    .BITSIZE_out1(15),
    .PRECISION(32)) fu_forward_kernel_500072_502837 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i3_fu_forward_kernel_500072_502837),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i20_fu_forward_kernel_500072_502834),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502840 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i4_fu_forward_kernel_500072_502840),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i2_fu_forward_kernel_500072_501562),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(15),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502842 (.out1(out_ui_plus_expr_FU_32_32_32_189_i22_fu_forward_kernel_500072_502842),
    .in1(out_reg_106_reg_106),
    .in2(out_reg_107_reg_107));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502845 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i21_fu_forward_kernel_500072_502845),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i22_fu_forward_kernel_500072_502842),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502848 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i2_fu_forward_kernel_500072_502848),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i2_fu_forward_kernel_500072_501562),
    .in2(out_const_25));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502856 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i22_fu_forward_kernel_500072_502856),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i5_fu_forward_kernel_500072_501568),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502859 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i5_fu_forward_kernel_500072_502859),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i22_fu_forward_kernel_500072_502856),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502862 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i6_fu_forward_kernel_500072_502862),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i3_fu_forward_kernel_500072_501563),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502864 (.out1(out_ui_plus_expr_FU_32_32_32_189_i23_fu_forward_kernel_500072_502864),
    .in1(out_reg_109_reg_109),
    .in2(out_reg_110_reg_110));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502867 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i23_fu_forward_kernel_500072_502867),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i23_fu_forward_kernel_500072_502864),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_502870 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i3_fu_forward_kernel_500072_502870),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i3_fu_forward_kernel_500072_501563),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(2),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_502874 (.out1(out_ui_rshift_expr_FU_16_0_16_192_i0_fu_forward_kernel_500072_502874),
    .in1(out_ui_lshift_expr_FU_16_0_16_146_i1_fu_forward_kernel_500072_502364),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(6),
    .PRECISION(32)) fu_forward_kernel_500072_502878 (.out1(out_ui_rshift_expr_FU_16_0_16_192_i1_fu_forward_kernel_500072_502878),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538),
    .in2(out_const_25));
  ui_plus_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(6),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_502881 (.out1(out_ui_plus_expr_FU_16_16_16_172_i0_fu_forward_kernel_500072_502881),
    .in1(out_ui_rshift_expr_FU_16_0_16_192_i0_fu_forward_kernel_500072_502874),
    .in2(out_ui_rshift_expr_FU_16_0_16_192_i1_fu_forward_kernel_500072_502878));
  ui_lshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(2),
    .BITSIZE_out1(13),
    .PRECISION(32)) fu_forward_kernel_500072_502885 (.out1(out_ui_lshift_expr_FU_16_0_16_146_i3_fu_forward_kernel_500072_502885),
    .in1(out_ui_plus_expr_FU_16_16_16_172_i0_fu_forward_kernel_500072_502881),
    .in2(out_const_25));
  ui_bit_and_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_502888 (.out1(out_ui_bit_and_expr_FU_8_0_8_121_i0_fu_forward_kernel_500072_502888),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502892 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i7_fu_forward_kernel_500072_502892),
    .in1(out_ui_negate_expr_FU_16_16_169_i0_fu_forward_kernel_500072_501572),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502895 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i8_fu_forward_kernel_500072_502895),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i17_fu_forward_kernel_500072_502361),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502897 (.out1(out_ui_plus_expr_FU_32_32_32_189_i24_fu_forward_kernel_500072_502897),
    .in1(out_reg_112_reg_112),
    .in2(out_reg_113_reg_113));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502900 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i24_fu_forward_kernel_500072_502900),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i24_fu_forward_kernel_500072_502897),
    .in2(out_const_7));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502907 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i13_fu_forward_kernel_500072_502907),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i7_fu_forward_kernel_500072_501578),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502910 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i8_fu_forward_kernel_500072_502910),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i13_fu_forward_kernel_500072_502907),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502913 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i9_fu_forward_kernel_500072_502913),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i9_fu_forward_kernel_500072_501571),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502915 (.out1(out_ui_plus_expr_FU_32_32_32_189_i25_fu_forward_kernel_500072_502915),
    .in1(out_reg_114_reg_114),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i9_fu_forward_kernel_500072_502913));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502918 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i14_fu_forward_kernel_500072_502918),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i25_fu_forward_kernel_500072_502915),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502921 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i3_fu_forward_kernel_500072_502921),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i9_fu_forward_kernel_500072_501571),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(1),
    .BITSIZE_out1(17),
    .PRECISION(32)) fu_forward_kernel_500072_502929 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i15_fu_forward_kernel_500072_502929),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i3_fu_forward_kernel_500072_501580),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(2),
    .BITSIZE_out1(15),
    .PRECISION(32)) fu_forward_kernel_500072_502932 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i9_fu_forward_kernel_500072_502932),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i15_fu_forward_kernel_500072_502929),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_502935 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i10_fu_forward_kernel_500072_502935),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i24_fu_forward_kernel_500072_502900),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(15),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_502937 (.out1(out_ui_plus_expr_FU_32_32_32_189_i26_fu_forward_kernel_500072_502937),
    .in1(out_reg_115_reg_115),
    .in2(out_ui_rshift_expr_FU_32_0_32_201_i10_fu_forward_kernel_500072_502935));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502940 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i25_fu_forward_kernel_500072_502940),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i26_fu_forward_kernel_500072_502937),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502943 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i4_fu_forward_kernel_500072_502943),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i24_fu_forward_kernel_500072_503358),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502951 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i16_fu_forward_kernel_500072_502951),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i8_fu_forward_kernel_500072_501582),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502954 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i10_fu_forward_kernel_500072_502954),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i16_fu_forward_kernel_500072_502951),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502957 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i11_fu_forward_kernel_500072_502957),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i10_fu_forward_kernel_500072_501575),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502959 (.out1(out_ui_plus_expr_FU_32_32_32_189_i27_fu_forward_kernel_500072_502959),
    .in1(out_reg_117_reg_117),
    .in2(out_reg_130_reg_130));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502962 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i17_fu_forward_kernel_500072_502962),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i27_fu_forward_kernel_500072_502959),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502965 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i5_fu_forward_kernel_500072_502965),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i10_fu_forward_kernel_500072_501575),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(1),
    .BITSIZE_out1(17),
    .PRECISION(32)) fu_forward_kernel_500072_502969 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i12_fu_forward_kernel_500072_502969),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i4_fu_forward_kernel_500072_501588),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_502972 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i13_fu_forward_kernel_500072_502972),
    .in1(out_ui_bit_ior_concat_expr_FU_125_i3_fu_forward_kernel_500072_501581),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_502974 (.out1(out_ui_plus_expr_FU_32_32_32_189_i28_fu_forward_kernel_500072_502974),
    .in1(out_reg_118_reg_118),
    .in2(out_reg_132_reg_132));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502977 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i18_fu_forward_kernel_500072_502977),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i28_fu_forward_kernel_500072_502974),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_502980 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i6_fu_forward_kernel_500072_502980),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i4_fu_forward_kernel_500072_501588),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_502984 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i10_fu_forward_kernel_500072_502984),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i2_fu_forward_kernel_500072_501585),
    .in2(out_const_19));
  ui_rshift_expr_FU #(.BITSIZE_in1(14),
    .BITSIZE_in2(3),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_502987 (.out1(out_ui_rshift_expr_FU_16_0_16_193_i0_fu_forward_kernel_500072_502987),
    .in1(out_ui_lshift_expr_FU_16_0_16_144_i0_fu_forward_kernel_500072_501592),
    .in2(out_const_19));
  ui_minus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(9),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_502989 (.out1(out_ui_minus_expr_FU_32_32_32_165_i0_fu_forward_kernel_500072_502989),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i10_fu_forward_kernel_500072_502984),
    .in2(out_reg_120_reg_120));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_502992 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i9_fu_forward_kernel_500072_502992),
    .in1(out_ui_minus_expr_FU_32_32_32_165_i0_fu_forward_kernel_500072_502989),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_502995 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i6_fu_forward_kernel_500072_502995),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i2_fu_forward_kernel_500072_501585),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_502999 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i4_fu_forward_kernel_500072_502999),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i11_fu_forward_kernel_500072_501587),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(13),
    .BITSIZE_in2(3),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_503002 (.out1(out_ui_rshift_expr_FU_16_0_16_194_i0_fu_forward_kernel_500072_503002),
    .in1(out_ui_lshift_expr_FU_16_0_16_145_i0_fu_forward_kernel_500072_501594),
    .in2(out_const_8));
  ui_minus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(9),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503004 (.out1(out_ui_minus_expr_FU_32_32_32_165_i1_fu_forward_kernel_500072_503004),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i4_fu_forward_kernel_500072_502999),
    .in2(out_reg_121_reg_121));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503007 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i3_fu_forward_kernel_500072_503007),
    .in1(out_ui_minus_expr_FU_32_32_32_165_i1_fu_forward_kernel_500072_503004),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_503010 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i6_fu_forward_kernel_500072_503010),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i11_fu_forward_kernel_500072_501587),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_503017 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i11_fu_forward_kernel_500072_503017),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i6_fu_forward_kernel_500072_501589),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_503019 (.out1(out_ui_plus_expr_FU_32_32_32_189_i29_fu_forward_kernel_500072_503019),
    .in1(out_reg_120_reg_120),
    .in2(out_ui_rshift_expr_FU_32_0_32_202_i11_fu_forward_kernel_500072_503017));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503022 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i10_fu_forward_kernel_500072_503022),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i29_fu_forward_kernel_500072_503019),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_503025 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i7_fu_forward_kernel_500072_503025),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i6_fu_forward_kernel_500072_501589),
    .in2(out_const_35));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503033 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i26_fu_forward_kernel_500072_503033),
    .in1(out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22_32_30),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_503036 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i11_fu_forward_kernel_500072_503036),
    .in1(out_ui_lshift_expr_FU_32_0_32_154_i26_fu_forward_kernel_500072_503033),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_forward_kernel_500072_503039 (.out1(out_ui_rshift_expr_FU_32_0_32_201_i12_fu_forward_kernel_500072_503039),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i3_fu_forward_kernel_500072_501595),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_forward_kernel_500072_503041 (.out1(out_ui_plus_expr_FU_32_32_32_189_i30_fu_forward_kernel_500072_503041),
    .in1(out_reg_122_reg_122),
    .in2(out_ui_rshift_expr_FU_32_0_32_201_i12_fu_forward_kernel_500072_503039));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503044 (.out1(out_ui_lshift_expr_FU_32_0_32_154_i27_fu_forward_kernel_500072_503044),
    .in1(out_reg_134_reg_134),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503047 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i4_fu_forward_kernel_500072_503047),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i3_fu_forward_kernel_500072_501595),
    .in2(out_const_25));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503055 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i19_fu_forward_kernel_500072_503055),
    .in1(out_conv_out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15_32_31),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503058 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i14_fu_forward_kernel_500072_503058),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i19_fu_forward_kernel_500072_503055),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503061 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i15_fu_forward_kernel_500072_503061),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i10_fu_forward_kernel_500072_501596),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_503063 (.out1(out_ui_plus_expr_FU_32_32_32_189_i31_fu_forward_kernel_500072_503063),
    .in1(out_reg_123_reg_123),
    .in2(out_reg_136_reg_136));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503066 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i20_fu_forward_kernel_500072_503066),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i31_fu_forward_kernel_500072_503063),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503069 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i7_fu_forward_kernel_500072_503069),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i10_fu_forward_kernel_500072_501596),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(2),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_503073 (.out1(out_ui_rshift_expr_FU_16_0_16_195_i0_fu_forward_kernel_500072_503073),
    .in1(out_ui_lshift_expr_FU_16_0_16_147_i1_fu_forward_kernel_500072_502385),
    .in2(out_const_7));
  ui_rshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(7),
    .PRECISION(32)) fu_forward_kernel_500072_503076 (.out1(out_ui_rshift_expr_FU_16_0_16_195_i1_fu_forward_kernel_500072_503076),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557),
    .in2(out_const_7));
  ui_plus_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(7),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_503079 (.out1(out_ui_plus_expr_FU_16_16_16_172_i1_fu_forward_kernel_500072_503079),
    .in1(out_ui_rshift_expr_FU_16_0_16_195_i0_fu_forward_kernel_500072_503073),
    .in2(out_ui_rshift_expr_FU_16_0_16_195_i1_fu_forward_kernel_500072_503076));
  ui_lshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(2),
    .BITSIZE_out1(12),
    .PRECISION(32)) fu_forward_kernel_500072_503082 (.out1(out_ui_lshift_expr_FU_16_0_16_147_i2_fu_forward_kernel_500072_503082),
    .in1(out_ui_plus_expr_FU_16_16_16_172_i1_fu_forward_kernel_500072_503079),
    .in2(out_const_7));
  ui_bit_and_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503085 (.out1(out_ui_bit_and_expr_FU_8_0_8_118_i5_fu_forward_kernel_500072_503085),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557),
    .in2(out_const_25));
  ui_lshift_expr_FU #(.BITSIZE_in1(14),
    .BITSIZE_in2(2),
    .BITSIZE_out1(17),
    .PRECISION(32)) fu_forward_kernel_500072_503093 (.out1(out_ui_lshift_expr_FU_32_0_32_157_i1_fu_forward_kernel_500072_503093),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i7_fu_forward_kernel_500072_501611),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(2),
    .BITSIZE_out1(14),
    .PRECISION(32)) fu_forward_kernel_500072_503096 (.out1(out_ui_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_503096),
    .in1(out_ui_lshift_expr_FU_32_0_32_157_i1_fu_forward_kernel_500072_503093),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_503099 (.out1(out_ui_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_503099),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i7_fu_forward_kernel_500072_501604),
    .in2(out_const_25));
  ui_plus_expr_FU #(.BITSIZE_in1(14),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_503101 (.out1(out_ui_plus_expr_FU_32_32_32_189_i32_fu_forward_kernel_500072_503101),
    .in1(out_reg_124_reg_124),
    .in2(out_ui_rshift_expr_FU_32_0_32_204_i1_fu_forward_kernel_500072_503099));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503104 (.out1(out_ui_lshift_expr_FU_32_0_32_157_i2_fu_forward_kernel_500072_503104),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i32_fu_forward_kernel_500072_503101),
    .in2(out_const_25));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_503107 (.out1(out_ui_bit_and_expr_FU_8_0_8_121_i1_fu_forward_kernel_500072_503107),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i7_fu_forward_kernel_500072_501604),
    .in2(out_const_30));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503115 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i21_fu_forward_kernel_500072_503115),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i12_fu_forward_kernel_500072_501613),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503118 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i16_fu_forward_kernel_500072_503118),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i21_fu_forward_kernel_500072_503115),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503121 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i17_fu_forward_kernel_500072_503121),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i12_fu_forward_kernel_500072_501606),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_503123 (.out1(out_ui_plus_expr_FU_32_32_32_189_i33_fu_forward_kernel_500072_503123),
    .in1(out_reg_125_reg_125),
    .in2(out_reg_138_reg_138));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503126 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i22_fu_forward_kernel_500072_503126),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i33_fu_forward_kernel_500072_503123),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503129 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i8_fu_forward_kernel_500072_503129),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i12_fu_forward_kernel_500072_501606),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_503133 (.out1(out_ui_rshift_expr_FU_16_0_16_196_i0_fu_forward_kernel_500072_503133),
    .in1(out_ui_lshift_expr_FU_16_0_16_148_i0_fu_forward_kernel_500072_502391),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu_forward_kernel_500072_503136 (.out1(out_ui_rshift_expr_FU_16_0_16_196_i1_fu_forward_kernel_500072_503136),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(8),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_503139 (.out1(out_ui_plus_expr_FU_16_16_16_172_i2_fu_forward_kernel_500072_503139),
    .in1(out_ui_rshift_expr_FU_16_0_16_196_i0_fu_forward_kernel_500072_503133),
    .in2(out_ui_rshift_expr_FU_16_0_16_196_i1_fu_forward_kernel_500072_503136));
  ui_lshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_503142 (.out1(out_ui_lshift_expr_FU_16_0_16_148_i3_fu_forward_kernel_500072_503142),
    .in1(out_ui_plus_expr_FU_16_16_16_172_i2_fu_forward_kernel_500072_503139),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503146 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i9_fu_forward_kernel_500072_503146),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(1),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_503150 (.out1(out_ui_rshift_expr_FU_16_0_16_196_i2_fu_forward_kernel_500072_503150),
    .in1(out_ui_lshift_expr_FU_16_0_16_148_i1_fu_forward_kernel_500072_502397),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503153 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i18_fu_forward_kernel_500072_503153),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i4_fu_forward_kernel_500072_501608),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_503155 (.out1(out_ui_plus_expr_FU_32_32_32_189_i34_fu_forward_kernel_500072_503155),
    .in1(out_reg_126_reg_126),
    .in2(out_ui_rshift_expr_FU_32_0_32_199_i18_fu_forward_kernel_500072_503153));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503158 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i23_fu_forward_kernel_500072_503158),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i34_fu_forward_kernel_500072_503155),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503161 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i10_fu_forward_kernel_500072_503161),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i4_fu_forward_kernel_500072_501608),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(1),
    .BITSIZE_out1(18),
    .PRECISION(32)) fu_forward_kernel_500072_503169 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i24_fu_forward_kernel_500072_503169),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i9_fu_forward_kernel_500072_501619),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(1),
    .BITSIZE_out1(17),
    .PRECISION(32)) fu_forward_kernel_500072_503172 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i19_fu_forward_kernel_500072_503172),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i24_fu_forward_kernel_500072_503169),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_forward_kernel_500072_503175 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i20_fu_forward_kernel_500072_503175),
    .in1(out_ui_bit_ior_concat_expr_FU_128_i0_fu_forward_kernel_500072_501612),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_forward_kernel_500072_503177 (.out1(out_ui_plus_expr_FU_32_32_32_189_i35_fu_forward_kernel_500072_503177),
    .in1(out_reg_127_reg_127),
    .in2(out_reg_142_reg_142));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503180 (.out1(out_ui_lshift_expr_FU_32_0_32_155_i25_fu_forward_kernel_500072_503180),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i35_fu_forward_kernel_500072_503177),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503183 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i11_fu_forward_kernel_500072_503183),
    .in1(out_ui_bit_ior_concat_expr_FU_128_i0_fu_forward_kernel_500072_501612),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(25),
    .PRECISION(32)) fu_forward_kernel_500072_503187 (.out1(out_ui_rshift_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_503187),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i8_fu_forward_kernel_500072_501614),
    .in2(out_const_30));
  ui_plus_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(3),
    .BITSIZE_out1(25)) fu_forward_kernel_500072_503189 (.out1(out_ui_plus_expr_FU_32_0_32_184_i0_fu_forward_kernel_500072_503189),
    .in1(out_ui_rshift_expr_FU_32_0_32_200_i1_fu_forward_kernel_500072_503187),
    .in2(out_const_19));
  ui_lshift_expr_FU #(.BITSIZE_in1(25),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503192 (.out1(out_ui_lshift_expr_FU_32_0_32_156_i2_fu_forward_kernel_500072_503192),
    .in1(out_ui_plus_expr_FU_32_0_32_184_i0_fu_forward_kernel_500072_503189),
    .in2(out_const_30));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) fu_forward_kernel_500072_503195 (.out1(out_ui_bit_and_expr_FU_8_0_8_117_i1_fu_forward_kernel_500072_503195),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i8_fu_forward_kernel_500072_501614),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_503199 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i12_fu_forward_kernel_500072_503199),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i9_fu_forward_kernel_500072_501616),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_503201 (.out1(out_ui_plus_expr_FU_32_0_32_181_i1_fu_forward_kernel_500072_503201),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i12_fu_forward_kernel_500072_503199),
    .in2(out_const_57));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503204 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i11_fu_forward_kernel_500072_503204),
    .in1(out_ui_plus_expr_FU_32_0_32_181_i1_fu_forward_kernel_500072_503201),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_503207 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i8_fu_forward_kernel_500072_503207),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i9_fu_forward_kernel_500072_501616),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(27),
    .PRECISION(32)) fu_forward_kernel_500072_503211 (.out1(out_ui_rshift_expr_FU_32_0_32_202_i13_fu_forward_kernel_500072_503211),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i5_fu_forward_kernel_500072_501618),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(27),
    .BITSIZE_out1(27)) fu_forward_kernel_500072_503214 (.out1(out_ui_plus_expr_FU_32_0_32_185_i0_fu_forward_kernel_500072_503214),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i13_fu_forward_kernel_500072_503211),
    .in2(out_const_39));
  ui_lshift_expr_FU #(.BITSIZE_in1(27),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503217 (.out1(out_ui_lshift_expr_FU_32_0_32_159_i12_fu_forward_kernel_500072_503217),
    .in1(out_ui_plus_expr_FU_32_0_32_185_i0_fu_forward_kernel_500072_503214),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(5)) fu_forward_kernel_500072_503220 (.out1(out_ui_bit_and_expr_FU_8_0_8_119_i9_fu_forward_kernel_500072_503220),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i5_fu_forward_kernel_500072_501618),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503224 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i5_fu_forward_kernel_500072_503224),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i10_fu_forward_kernel_500072_501620),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(28),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503227 (.out1(out_ui_plus_expr_FU_32_0_32_186_i0_fu_forward_kernel_500072_503227),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i5_fu_forward_kernel_500072_503224),
    .in2(out_const_40));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503230 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i4_fu_forward_kernel_500072_503230),
    .in1(out_ui_plus_expr_FU_32_0_32_186_i0_fu_forward_kernel_500072_503227),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_503233 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i7_fu_forward_kernel_500072_503233),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i10_fu_forward_kernel_500072_501620),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_503237 (.out1(out_ui_rshift_expr_FU_16_0_16_196_i3_fu_forward_kernel_500072_503237),
    .in1(out_ui_lshift_expr_FU_16_0_16_148_i2_fu_forward_kernel_500072_502431),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu_forward_kernel_500072_503240 (.out1(out_ui_rshift_expr_FU_16_0_16_196_i4_fu_forward_kernel_500072_503240),
    .in1(out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(8),
    .BITSIZE_out1(10)) fu_forward_kernel_500072_503242 (.out1(out_ui_plus_expr_FU_16_16_16_172_i3_fu_forward_kernel_500072_503242),
    .in1(out_ui_rshift_expr_FU_16_0_16_196_i3_fu_forward_kernel_500072_503237),
    .in2(out_ui_rshift_expr_FU_16_0_16_196_i4_fu_forward_kernel_500072_503240));
  ui_lshift_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_503245 (.out1(out_ui_lshift_expr_FU_16_0_16_148_i4_fu_forward_kernel_500072_503245),
    .in1(out_ui_plus_expr_FU_16_16_16_172_i3_fu_forward_kernel_500072_503242),
    .in2(out_const_6));
  ui_bit_and_expr_FU #(.BITSIZE_in1(9),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503248 (.out1(out_ui_bit_and_expr_FU_1_0_1_115_i12_fu_forward_kernel_500072_503248),
    .in1(out_ui_min_expr_FU_32_0_32_163_i10_fu_forward_kernel_500072_501628),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(3),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_503252 (.out1(out_ui_rshift_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_503252),
    .in1(out_ui_lshift_expr_FU_32_0_32_156_i0_fu_forward_kernel_500072_502438),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(3),
    .BITSIZE_out1(11),
    .PRECISION(32)) fu_forward_kernel_500072_503255 (.out1(out_ui_rshift_expr_FU_32_0_32_200_i3_fu_forward_kernel_500072_503255),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i10_fu_forward_kernel_500072_501638),
    .in2(out_const_30));
  ui_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(12)) fu_forward_kernel_500072_503257 (.out1(out_ui_plus_expr_FU_16_16_16_172_i4_fu_forward_kernel_500072_503257),
    .in1(out_reg_144_reg_144),
    .in2(out_ui_rshift_expr_FU_32_0_32_200_i3_fu_forward_kernel_500072_503255));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(3),
    .BITSIZE_out1(19),
    .PRECISION(32)) fu_forward_kernel_500072_503260 (.out1(out_ui_lshift_expr_FU_32_0_32_156_i3_fu_forward_kernel_500072_503260),
    .in1(out_ui_plus_expr_FU_16_16_16_172_i4_fu_forward_kernel_500072_503257),
    .in2(out_const_30));
  ui_bit_and_expr_FU #(.BITSIZE_in1(18),
    .BITSIZE_in2(7),
    .BITSIZE_out1(7)) fu_forward_kernel_500072_503263 (.out1(out_ui_bit_and_expr_FU_8_0_8_117_i2_fu_forward_kernel_500072_503263),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i10_fu_forward_kernel_500072_501638),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(20),
    .BITSIZE_in2(3),
    .BITSIZE_out1(16),
    .PRECISION(32)) fu_forward_kernel_500072_503267 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i6_fu_forward_kernel_500072_503267),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i13_fu_forward_kernel_500072_501645),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(13),
    .BITSIZE_in2(3),
    .BITSIZE_out1(9),
    .PRECISION(32)) fu_forward_kernel_500072_503270 (.out1(out_ui_rshift_expr_FU_16_0_16_194_i1_fu_forward_kernel_500072_503270),
    .in1(out_ui_lshift_expr_FU_16_0_16_145_i1_fu_forward_kernel_500072_501648),
    .in2(out_const_8));
  ui_minus_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(9),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503272 (.out1(out_ui_minus_expr_FU_16_16_16_164_i3_fu_forward_kernel_500072_503272),
    .in1(out_reg_149_reg_149),
    .in2(out_reg_150_reg_150));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503275 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i5_fu_forward_kernel_500072_503275),
    .in1(out_ui_minus_expr_FU_16_16_16_164_i3_fu_forward_kernel_500072_503272),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(20),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_503278 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i8_fu_forward_kernel_500072_503278),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i13_fu_forward_kernel_500072_501645),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_503282 (.out1(out_ui_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_503282),
    .in1(out_ui_lshift_expr_FU_32_0_32_157_i0_fu_forward_kernel_500072_502448),
    .in2(out_const_25));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_forward_kernel_500072_503285 (.out1(out_ui_rshift_expr_FU_32_0_32_204_i3_fu_forward_kernel_500072_503285),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i6_fu_forward_kernel_500072_501647),
    .in2(out_const_25));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_forward_kernel_500072_503287 (.out1(out_ui_plus_expr_FU_32_32_32_189_i36_fu_forward_kernel_500072_503287),
    .in1(out_ui_rshift_expr_FU_32_0_32_204_i2_fu_forward_kernel_500072_503282),
    .in2(out_reg_152_reg_152));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503290 (.out1(out_ui_lshift_expr_FU_32_0_32_157_i3_fu_forward_kernel_500072_503290),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i36_fu_forward_kernel_500072_503287),
    .in2(out_const_25));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_forward_kernel_500072_503293 (.out1(out_ui_bit_and_expr_FU_8_0_8_121_i2_fu_forward_kernel_500072_503293),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i6_fu_forward_kernel_500072_501647),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503297 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i7_fu_forward_kernel_500072_503297),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i5_fu_forward_kernel_500072_501649),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(8),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503300 (.out1(out_ui_plus_expr_FU_32_0_32_187_i0_fu_forward_kernel_500072_503300),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i7_fu_forward_kernel_500072_503297),
    .in2(out_const_22));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503303 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i6_fu_forward_kernel_500072_503303),
    .in1(out_ui_plus_expr_FU_32_0_32_187_i0_fu_forward_kernel_500072_503300),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_503306 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i9_fu_forward_kernel_500072_503306),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i5_fu_forward_kernel_500072_501649),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(28),
    .PRECISION(32)) fu_forward_kernel_500072_503310 (.out1(out_ui_rshift_expr_FU_32_0_32_198_i8_fu_forward_kernel_500072_503310),
    .in1(out_ui_bit_ior_concat_expr_FU_128_i1_fu_forward_kernel_500072_501651),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(8),
    .BITSIZE_out1(28)) fu_forward_kernel_500072_503313 (.out1(out_ui_plus_expr_FU_32_0_32_188_i0_fu_forward_kernel_500072_503313),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i8_fu_forward_kernel_500072_503310),
    .in2(out_const_23));
  ui_lshift_expr_FU #(.BITSIZE_in1(28),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_forward_kernel_500072_503316 (.out1(out_ui_lshift_expr_FU_32_0_32_158_i7_fu_forward_kernel_500072_503316),
    .in1(out_ui_plus_expr_FU_32_0_32_188_i0_fu_forward_kernel_500072_503313),
    .in2(out_const_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(4)) fu_forward_kernel_500072_503319 (.out1(out_ui_bit_and_expr_FU_8_0_8_116_i10_fu_forward_kernel_500072_503319),
    .in1(out_ui_bit_ior_concat_expr_FU_128_i1_fu_forward_kernel_500072_501651),
    .in2(out_const_33));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(4),
    .PRECISION(32)) fu_forward_kernel_500072_503323 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i21_fu_forward_kernel_500072_503323),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(1),
    .BITSIZE_out1(5),
    .PRECISION(32)) fu_forward_kernel_500072_503327 (.out1(out_ui_lshift_expr_FU_8_0_8_161_i0_fu_forward_kernel_500072_503327),
    .in1(out_ui_bit_and_expr_FU_8_0_8_116_i1_fu_forward_kernel_500072_502584),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(4),
    .PRECISION(32)) fu_forward_kernel_500072_503334 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i22_fu_forward_kernel_500072_503334),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(1),
    .BITSIZE_out1(5),
    .PRECISION(32)) fu_forward_kernel_500072_503338 (.out1(out_ui_lshift_expr_FU_8_0_8_161_i1_fu_forward_kernel_500072_503338),
    .in1(out_ui_bit_and_expr_FU_8_0_8_116_i2_fu_forward_kernel_500072_502657),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(4),
    .PRECISION(32)) fu_forward_kernel_500072_503345 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i23_fu_forward_kernel_500072_503345),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i6_fu_forward_kernel_500072_502503),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(1),
    .BITSIZE_out1(5),
    .PRECISION(32)) fu_forward_kernel_500072_503349 (.out1(out_ui_lshift_expr_FU_8_0_8_161_i2_fu_forward_kernel_500072_503349),
    .in1(out_ui_bit_and_expr_FU_8_0_8_116_i3_fu_forward_kernel_500072_502722),
    .in2(out_const_6));
  ui_rshift_expr_FU #(.BITSIZE_in1(17),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1),
    .PRECISION(32)) fu_forward_kernel_500072_503358 (.out1(out_ui_rshift_expr_FU_32_0_32_199_i24_fu_forward_kernel_500072_503358),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i15_fu_forward_kernel_500072_502929),
    .in2(out_const_6));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(2),
    .PRECISION(32)) fu_forward_kernel_500072_503362 (.out1(out_ui_lshift_expr_FU_8_0_8_161_i3_fu_forward_kernel_500072_503362),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i4_fu_forward_kernel_500072_502943),
    .in2(out_const_6));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_forward_kernel_500072_503384 (.out1(out_multi_read_cond_FU_23_i0_fu_forward_kernel_500072_503384),
    .in1({out_reg_28_reg_28,
      out_reg_27_reg_27}));
  truth_not_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503387 (.out1(out_truth_not_expr_FU_1_1_114_i0_fu_forward_kernel_500072_503387),
    .in1(out_UUdata_converter_FU_19_i0_fu_forward_kernel_500072_500490));
  truth_and_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_forward_kernel_500072_503390 (.out1(out_truth_and_expr_FU_1_1_1_113_i0_fu_forward_kernel_500072_503390),
    .in1(out_UUdata_converter_FU_19_i0_fu_forward_kernel_500072_500490),
    .in2(out_reg_9_reg_9));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503399 (.out1(out_ASSIGN_UNSIGNED_FU_43_i0_fu_forward_kernel_500072_503399),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503401 (.out1(out_ASSIGN_UNSIGNED_FU_42_i0_fu_forward_kernel_500072_503401),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503403 (.out1(out_ASSIGN_UNSIGNED_FU_41_i0_fu_forward_kernel_500072_503403),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503405 (.out1(out_ASSIGN_UNSIGNED_FU_40_i0_fu_forward_kernel_500072_503405),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503407 (.out1(out_ASSIGN_UNSIGNED_FU_39_i0_fu_forward_kernel_500072_503407),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503409 (.out1(out_ASSIGN_UNSIGNED_FU_38_i0_fu_forward_kernel_500072_503409),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_forward_kernel_500072_503411 (.out1(out_ASSIGN_UNSIGNED_FU_37_i0_fu_forward_kernel_500072_503411),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_array_500605_0));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503413 (.out1(out_ASSIGN_UNSIGNED_FU_69_i0_fu_forward_kernel_500072_503413),
    .in1(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503415 (.out1(out_ASSIGN_UNSIGNED_FU_68_i0_fu_forward_kernel_500072_503415),
    .in1(out_ui_min_expr_FU_32_0_32_163_i1_fu_forward_kernel_500072_501534));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503417 (.out1(out_ASSIGN_UNSIGNED_FU_73_i0_fu_forward_kernel_500072_503417),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503419 (.out1(out_ASSIGN_UNSIGNED_FU_72_i0_fu_forward_kernel_500072_503419),
    .in1(out_ui_min_expr_FU_32_0_32_163_i2_fu_forward_kernel_500072_501538));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503421 (.out1(out_ASSIGN_UNSIGNED_FU_78_i0_fu_forward_kernel_500072_503421),
    .in1(out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503423 (.out1(out_ASSIGN_UNSIGNED_FU_77_i0_fu_forward_kernel_500072_503423),
    .in1(out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503425 (.out1(out_ASSIGN_UNSIGNED_FU_76_i0_fu_forward_kernel_500072_503425),
    .in1(out_ui_min_expr_FU_32_0_32_163_i3_fu_forward_kernel_500072_501542));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503427 (.out1(out_ASSIGN_UNSIGNED_FU_82_i0_fu_forward_kernel_500072_503427),
    .in1(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503429 (.out1(out_ASSIGN_UNSIGNED_FU_81_i0_fu_forward_kernel_500072_503429),
    .in1(out_ui_min_expr_FU_32_0_32_163_i4_fu_forward_kernel_500072_501546));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503431 (.out1(out_ASSIGN_UNSIGNED_FU_89_i0_fu_forward_kernel_500072_503431),
    .in1(out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503433 (.out1(out_ASSIGN_UNSIGNED_FU_88_i0_fu_forward_kernel_500072_503433),
    .in1(out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503435 (.out1(out_ASSIGN_UNSIGNED_FU_87_i0_fu_forward_kernel_500072_503435),
    .in1(out_ui_min_expr_FU_32_0_32_163_i6_fu_forward_kernel_500072_501553));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503437 (.out1(out_ASSIGN_UNSIGNED_FU_93_i0_fu_forward_kernel_500072_503437),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503439 (.out1(out_ASSIGN_UNSIGNED_FU_92_i0_fu_forward_kernel_500072_503439),
    .in1(out_ui_min_expr_FU_32_0_32_163_i7_fu_forward_kernel_500072_501557));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503441 (.out1(out_ASSIGN_UNSIGNED_FU_97_i0_fu_forward_kernel_500072_503441),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503443 (.out1(out_ASSIGN_UNSIGNED_FU_96_i0_fu_forward_kernel_500072_503443),
    .in1(out_ui_min_expr_FU_32_0_32_163_i8_fu_forward_kernel_500072_501561));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503445 (.out1(out_ASSIGN_UNSIGNED_FU_100_i0_fu_forward_kernel_500072_503445),
    .in1(out_ui_min_expr_FU_32_0_32_163_i9_fu_forward_kernel_500072_501624));
  ASSIGN_UNSIGNED_FU #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) fu_forward_kernel_500072_503447 (.out1(out_ASSIGN_UNSIGNED_FU_105_i0_fu_forward_kernel_500072_503447),
    .in1(out_ui_min_expr_FU_32_0_32_163_i11_fu_forward_kernel_500072_501632));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_170_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_0_32_190_i0_fu_forward_kernel_500072_501655),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i1_fu_forward_kernel_500072_502472),
    .wenable(wrenable_reg_10));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_100 (.out1(out_reg_100_reg_100),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i10_fu_forward_kernel_500072_501590),
    .wenable(wrenable_reg_100));
  register_SE #(.BITSIZE_in1(17),
    .BITSIZE_out1(17)) reg_101 (.out1(out_reg_101_reg_101),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i5_fu_forward_kernel_500072_501597),
    .wenable(wrenable_reg_101));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_102 (.out1(out_reg_102_reg_102),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i11_fu_forward_kernel_500072_501605),
    .wenable(wrenable_reg_102));
  register_SE #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_103 (.out1(out_reg_103_reg_103),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i6_fu_forward_kernel_500072_501607),
    .wenable(wrenable_reg_103));
  register_SE #(.BITSIZE_in1(18),
    .BITSIZE_out1(18)) reg_104 (.out1(out_reg_104_reg_104),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i8_fu_forward_kernel_500072_501617),
    .wenable(wrenable_reg_104));
  register_SE #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) reg_105 (.out1(out_reg_105_reg_105),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_130_i0_fu_forward_kernel_500072_502388),
    .wenable(wrenable_reg_105));
  register_STD #(.BITSIZE_in1(15),
    .BITSIZE_out1(15)) reg_106 (.out1(out_reg_106_reg_106),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i3_fu_forward_kernel_500072_502837),
    .wenable(wrenable_reg_106));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_107 (.out1(out_reg_107_reg_107),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i4_fu_forward_kernel_500072_502840),
    .wenable(wrenable_reg_107));
  register_STD #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_108 (.out1(out_reg_108_reg_108),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_118_i2_fu_forward_kernel_500072_502848),
    .wenable(wrenable_reg_108));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_109 (.out1(out_reg_109_reg_109),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i5_fu_forward_kernel_500072_502859),
    .wenable(wrenable_reg_109));
  register_SE #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i2_fu_forward_kernel_500072_502549),
    .wenable(wrenable_reg_11));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_110 (.out1(out_reg_110_reg_110),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i6_fu_forward_kernel_500072_502862),
    .wenable(wrenable_reg_110));
  register_STD #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_111 (.out1(out_reg_111_reg_111),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_118_i3_fu_forward_kernel_500072_502870),
    .wenable(wrenable_reg_111));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_112 (.out1(out_reg_112_reg_112),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i7_fu_forward_kernel_500072_502892),
    .wenable(wrenable_reg_112));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_113 (.out1(out_reg_113_reg_113),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i8_fu_forward_kernel_500072_502895),
    .wenable(wrenable_reg_113));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_114 (.out1(out_reg_114_reg_114),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i8_fu_forward_kernel_500072_502910),
    .wenable(wrenable_reg_114));
  register_STD #(.BITSIZE_in1(15),
    .BITSIZE_out1(15)) reg_115 (.out1(out_reg_115_reg_115),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i9_fu_forward_kernel_500072_502932),
    .wenable(wrenable_reg_115));
  register_STD #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_116 (.out1(out_reg_116_reg_116),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_8_0_8_161_i3_fu_forward_kernel_500072_503362),
    .wenable(wrenable_reg_116));
  register_SE #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_117 (.out1(out_reg_117_reg_117),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i10_fu_forward_kernel_500072_502954),
    .wenable(wrenable_reg_117));
  register_SE #(.BITSIZE_in1(17),
    .BITSIZE_out1(17)) reg_118 (.out1(out_reg_118_reg_118),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i12_fu_forward_kernel_500072_502969),
    .wenable(wrenable_reg_118));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_119 (.out1(out_reg_119_reg_119),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i6_fu_forward_kernel_500072_502980),
    .wenable(wrenable_reg_119));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i1_fu_forward_kernel_500072_500133),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_120 (.out1(out_reg_120_reg_120),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_193_i0_fu_forward_kernel_500072_502987),
    .wenable(wrenable_reg_120));
  register_SE #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_121 (.out1(out_reg_121_reg_121),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_194_i0_fu_forward_kernel_500072_503002),
    .wenable(wrenable_reg_121));
  register_SE #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_122 (.out1(out_reg_122_reg_122),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_201_i11_fu_forward_kernel_500072_503036),
    .wenable(wrenable_reg_122));
  register_SE #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_123 (.out1(out_reg_123_reg_123),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i14_fu_forward_kernel_500072_503058),
    .wenable(wrenable_reg_123));
  register_SE #(.BITSIZE_in1(14),
    .BITSIZE_out1(14)) reg_124 (.out1(out_reg_124_reg_124),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_204_i0_fu_forward_kernel_500072_503096),
    .wenable(wrenable_reg_124));
  register_SE #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_125 (.out1(out_reg_125_reg_125),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i16_fu_forward_kernel_500072_503118),
    .wenable(wrenable_reg_125));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_126 (.out1(out_reg_126_reg_126),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_196_i2_fu_forward_kernel_500072_503150),
    .wenable(wrenable_reg_126));
  register_SE #(.BITSIZE_in1(17),
    .BITSIZE_out1(17)) reg_127 (.out1(out_reg_127_reg_127),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i19_fu_forward_kernel_500072_503172),
    .wenable(wrenable_reg_127));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_128 (.out1(out_reg_128_reg_128),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i4_fu_forward_kernel_500072_501579),
    .wenable(wrenable_reg_128));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_129 (.out1(out_reg_129_reg_129),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_124_i9_fu_forward_kernel_500072_501593),
    .wenable(wrenable_reg_129));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_150_i0_fu_forward_kernel_500072_500134),
    .wenable(wrenable_reg_13));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_130 (.out1(out_reg_130_reg_130),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i11_fu_forward_kernel_500072_502957),
    .wenable(wrenable_reg_130));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_131 (.out1(out_reg_131_reg_131),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i5_fu_forward_kernel_500072_502965),
    .wenable(wrenable_reg_131));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_132 (.out1(out_reg_132_reg_132),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i13_fu_forward_kernel_500072_502972),
    .wenable(wrenable_reg_132));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_133 (.out1(out_reg_133_reg_133),
    .clock(clock),
    .reset(reset),
    .in1(out_UIdata_converter_FU_101_i0_fu_forward_kernel_500072_502408),
    .wenable(wrenable_reg_133));
  register_STD #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_134 (.out1(out_reg_134_reg_134),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_189_i30_fu_forward_kernel_500072_503041),
    .wenable(wrenable_reg_134));
  register_STD #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_135 (.out1(out_reg_135_reg_135),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_118_i4_fu_forward_kernel_500072_503047),
    .wenable(wrenable_reg_135));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_136 (.out1(out_reg_136_reg_136),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i15_fu_forward_kernel_500072_503061),
    .wenable(wrenable_reg_136));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_137 (.out1(out_reg_137_reg_137),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i7_fu_forward_kernel_500072_503069),
    .wenable(wrenable_reg_137));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_138 (.out1(out_reg_138_reg_138),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i17_fu_forward_kernel_500072_503121),
    .wenable(wrenable_reg_138));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_139 (.out1(out_reg_139_reg_139),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i8_fu_forward_kernel_500072_503129),
    .wenable(wrenable_reg_139));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_123_i0_fu_forward_kernel_500072_500138),
    .wenable(wrenable_reg_14));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_140 (.out1(out_reg_140_reg_140),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_min_expr_FU_32_0_32_163_i9_fu_forward_kernel_500072_501624),
    .wenable(wrenable_reg_140));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_141 (.out1(out_reg_141_reg_141),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_min_expr_FU_32_0_32_163_i11_fu_forward_kernel_500072_501632),
    .wenable(wrenable_reg_141));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_142 (.out1(out_reg_142_reg_142),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_199_i20_fu_forward_kernel_500072_503175),
    .wenable(wrenable_reg_142));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_143 (.out1(out_reg_143_reg_143),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_1_0_1_115_i11_fu_forward_kernel_500072_503183),
    .wenable(wrenable_reg_143));
  register_STD #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_144 (.out1(out_reg_144_reg_144),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_200_i2_fu_forward_kernel_500072_503252),
    .wenable(wrenable_reg_144));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_145 (.out1(out_reg_145_reg_145),
    .clock(clock),
    .reset(reset),
    .in1(out_ASSIGN_UNSIGNED_FU_100_i0_fu_forward_kernel_500072_503445),
    .wenable(wrenable_reg_145));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_146 (.out1(out_reg_146_reg_146),
    .clock(clock),
    .reset(reset),
    .in1(out_ASSIGN_UNSIGNED_FU_105_i0_fu_forward_kernel_500072_503447),
    .wenable(wrenable_reg_146));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_147 (.out1(out_reg_147_reg_147),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_min_expr_FU_32_0_32_163_i12_fu_forward_kernel_500072_501636),
    .wenable(wrenable_reg_147));
  register_STD #(.BITSIZE_in1(14),
    .BITSIZE_out1(14)) reg_148 (.out1(out_reg_148_reg_148),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_16_0_16_149_i0_fu_forward_kernel_500072_502442),
    .wenable(wrenable_reg_148));
  register_STD #(.BITSIZE_in1(16),
    .BITSIZE_out1(16)) reg_149 (.out1(out_reg_149_reg_149),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_198_i6_fu_forward_kernel_500072_503267),
    .wenable(wrenable_reg_149));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i5_fu_forward_kernel_500072_502495),
    .wenable(wrenable_reg_15));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_150 (.out1(out_reg_150_reg_150),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_16_0_16_194_i1_fu_forward_kernel_500072_503270),
    .wenable(wrenable_reg_150));
  register_STD #(.BITSIZE_in1(4),
    .BITSIZE_out1(4)) reg_151 (.out1(out_reg_151_reg_151),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_116_i8_fu_forward_kernel_500072_503278),
    .wenable(wrenable_reg_151));
  register_STD #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_152 (.out1(out_reg_152_reg_152),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_204_i3_fu_forward_kernel_500072_503285),
    .wenable(wrenable_reg_152));
  register_STD #(.BITSIZE_in1(3),
    .BITSIZE_out1(3)) reg_153 (.out1(out_reg_153_reg_153),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_121_i2_fu_forward_kernel_500072_503293),
    .wenable(wrenable_reg_153));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_154 (.out1(out_reg_154_reg_154),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_122_i7_fu_forward_kernel_500072_501654),
    .wenable(wrenable_reg_154));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_155 (.out1(out_reg_155_reg_155),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_4_i0_array_501949_0),
    .wenable(wrenable_reg_155));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_32_0_32_155_i6_fu_forward_kernel_500072_502503),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i0_fu_forward_kernel_500072_502573),
    .wenable(wrenable_reg_17));
  register_SE #(.BITSIZE_in1(5),
    .BITSIZE_out1(5)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_8_0_8_161_i0_fu_forward_kernel_500072_503327),
    .wenable(wrenable_reg_18));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i2_fu_forward_kernel_500072_502610),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_7_i0_fu_forward_kernel_500072_502034),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(5),
    .BITSIZE_out1(5)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_119_i0_fu_forward_kernel_500072_502621),
    .wenable(wrenable_reg_20));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i3_fu_forward_kernel_500072_502646),
    .wenable(wrenable_reg_21));
  register_SE #(.BITSIZE_in1(5),
    .BITSIZE_out1(5)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_8_0_8_161_i1_fu_forward_kernel_500072_503338),
    .wenable(wrenable_reg_22));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i4_fu_forward_kernel_500072_502676),
    .wenable(wrenable_reg_23));
  register_SE #(.BITSIZE_in1(5),
    .BITSIZE_out1(5)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_119_i1_fu_forward_kernel_500072_502687),
    .wenable(wrenable_reg_24));
  register_SE #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i5_fu_forward_kernel_500072_502711),
    .wenable(wrenable_reg_25));
  register_SE #(.BITSIZE_in1(5),
    .BITSIZE_out1(5)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_8_0_8_161_i2_fu_forward_kernel_500072_503349),
    .wenable(wrenable_reg_26));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_not_expr_FU_1_1_114_i0_fu_forward_kernel_500072_503387),
    .wenable(wrenable_reg_27));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_1_1_113_i0_fu_forward_kernel_500072_503390),
    .wenable(wrenable_reg_28));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_248_reg_29_0_0_0),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_15_i0_fu_forward_kernel_500072_502112),
    .wenable(wrenable_reg_3));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_250_reg_30_0_0_0),
    .wenable(wrenable_reg_30));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_31 (.out1(out_reg_31_reg_31),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i3_fu_forward_kernel_500072_500243),
    .wenable(wrenable_reg_31));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_32 (.out1(out_reg_32_reg_32),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i5_fu_forward_kernel_500072_500341),
    .wenable(wrenable_reg_32));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_33 (.out1(out_reg_33_reg_33),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i7_fu_forward_kernel_500072_500382),
    .wenable(wrenable_reg_33));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_34 (.out1(out_reg_34_reg_34),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i9_fu_forward_kernel_500072_500420),
    .wenable(wrenable_reg_34));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_35 (.out1(out_reg_35_reg_35),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i11_fu_forward_kernel_500072_500461),
    .wenable(wrenable_reg_35));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_36 (.out1(out_reg_36_reg_36),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_64_i0_fu_forward_kernel_500072_501519),
    .wenable(wrenable_reg_36));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_37 (.out1(out_reg_37_reg_37),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i0_fu_forward_kernel_500072_502172),
    .wenable(wrenable_reg_37));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_38 (.out1(out_reg_38_reg_38),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i1_fu_forward_kernel_500072_502180),
    .wenable(wrenable_reg_38));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_39 (.out1(out_reg_39_reg_39),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i2_fu_forward_kernel_500072_502191),
    .wenable(wrenable_reg_39));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_14_i0_fu_forward_kernel_500072_502152),
    .wenable(wrenable_reg_4));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_40 (.out1(out_reg_40_reg_40),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i3_fu_forward_kernel_500072_502199),
    .wenable(wrenable_reg_40));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_41 (.out1(out_reg_41_reg_41),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i4_fu_forward_kernel_500072_502210),
    .wenable(wrenable_reg_41));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_42 (.out1(out_reg_42_reg_42),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i5_fu_forward_kernel_500072_502218),
    .wenable(wrenable_reg_42));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_43 (.out1(out_reg_43_reg_43),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i6_fu_forward_kernel_500072_502226),
    .wenable(wrenable_reg_43));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_44 (.out1(out_reg_44_reg_44),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i7_fu_forward_kernel_500072_502234),
    .wenable(wrenable_reg_44));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_45 (.out1(out_reg_45_reg_45),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i8_fu_forward_kernel_500072_502245),
    .wenable(wrenable_reg_45));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_46 (.out1(out_reg_46_reg_46),
    .clock(clock),
    .reset(reset),
    .in1(out_truth_and_expr_FU_1_0_1_112_i9_fu_forward_kernel_500072_502253),
    .wenable(wrenable_reg_46));
  register_STD #(.BITSIZE_in1(26),
    .BITSIZE_out1(26)) reg_47 (.out1(out_reg_47_reg_47),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_202_i1_fu_forward_kernel_500072_502576),
    .wenable(wrenable_reg_47));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_48 (.out1(out_reg_48_reg_48),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_500247_0),
    .wenable(wrenable_reg_48));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_49 (.out1(out_reg_49_reg_49),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i2_fu_forward_kernel_500072_500222),
    .wenable(wrenable_reg_49));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_13_i0_fu_forward_kernel_500072_502275),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_50 (.out1(out_reg_50_reg_50),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_array_500247_0),
    .wenable(wrenable_reg_50));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_51 (.out1(out_reg_51_reg_51),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i4_fu_forward_kernel_500072_500329),
    .wenable(wrenable_reg_51));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_52 (.out1(out_reg_52_reg_52),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_array_500247_1),
    .wenable(wrenable_reg_52));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_53 (.out1(out_reg_53_reg_53),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i6_fu_forward_kernel_500072_500370),
    .wenable(wrenable_reg_53));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_54 (.out1(out_reg_54_reg_54),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_array_500247_1),
    .wenable(wrenable_reg_54));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_55 (.out1(out_reg_55_reg_55),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i8_fu_forward_kernel_500072_500408),
    .wenable(wrenable_reg_55));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_56 (.out1(out_reg_56_reg_56),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_array_500247_2),
    .wenable(wrenable_reg_56));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_57 (.out1(out_reg_57_reg_57),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i10_fu_forward_kernel_500072_500449),
    .wenable(wrenable_reg_57));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_58 (.out1(out_reg_58_reg_58),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i21_ui_mult_expr_FU_32_32_32_0_167_i21),
    .wenable(wrenable_reg_58));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_59 (.out1(out_reg_59_reg_59),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22),
    .wenable(wrenable_reg_59));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_16_i0_fu_forward_kernel_500072_502427),
    .wenable(wrenable_reg_6));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_60 (.out1(out_reg_60_reg_60),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i1_fu_forward_kernel_500072_500158),
    .wenable(wrenable_reg_60));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_61 (.out1(out_reg_61_reg_61),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_ternary_plus_expr_FU_32_32_32_32_205_i0_fu_forward_kernel_500072_500154),
    .wenable(wrenable_reg_61));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_62 (.out1(out_reg_62_reg_62),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_285_reg_62_0_0_0),
    .wenable(wrenable_reg_62));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_63 (.out1(out_reg_63_reg_63),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_286_reg_63_0_0_0),
    .wenable(wrenable_reg_63));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_64 (.out1(out_reg_64_reg_64),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_287_reg_64_0_0_0),
    .wenable(wrenable_reg_64));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_65 (.out1(out_reg_65_reg_65),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_288_reg_65_0_0_0),
    .wenable(wrenable_reg_65));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_66 (.out1(out_reg_66_reg_66),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_289_reg_66_0_0_0),
    .wenable(wrenable_reg_66));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_67 (.out1(out_reg_67_reg_67),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_290_reg_67_0_0_0),
    .wenable(wrenable_reg_67));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_68 (.out1(out_reg_68_reg_68),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_291_reg_68_0_0_0),
    .wenable(wrenable_reg_68));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_69 (.out1(out_reg_69_reg_69),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_292_reg_69_0_0_0),
    .wenable(wrenable_reg_69));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_293_reg_7_0_0_0),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_70 (.out1(out_reg_70_reg_70),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_294_reg_70_0_0_0),
    .wenable(wrenable_reg_70));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_71 (.out1(out_reg_71_reg_71),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_295_reg_71_0_0_0),
    .wenable(wrenable_reg_71));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_72 (.out1(out_reg_72_reg_72),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i13_fu_forward_kernel_500072_500511),
    .wenable(wrenable_reg_72));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_73 (.out1(out_reg_73_reg_73),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i14_fu_forward_kernel_500072_500515),
    .wenable(wrenable_reg_73));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_74 (.out1(out_reg_74_reg_74),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i17_fu_forward_kernel_500072_500528),
    .wenable(wrenable_reg_74));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_75 (.out1(out_reg_75_reg_75),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i18_fu_forward_kernel_500072_500533),
    .wenable(wrenable_reg_75));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_76 (.out1(out_reg_76_reg_76),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i19_fu_forward_kernel_500072_500538),
    .wenable(wrenable_reg_76));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_77 (.out1(out_reg_77_reg_77),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i20_fu_forward_kernel_500072_500543),
    .wenable(wrenable_reg_77));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_78 (.out1(out_reg_78_reg_78),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i21_fu_forward_kernel_500072_500548),
    .wenable(wrenable_reg_78));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_79 (.out1(out_reg_79_reg_79),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_191_i22_fu_forward_kernel_500072_500553),
    .wenable(wrenable_reg_79));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_304_reg_8_0_0_0),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_80 (.out1(out_reg_80_reg_80),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_44_i0_fu_forward_kernel_500072_500558),
    .wenable(wrenable_reg_80));
  register_STD #(.BITSIZE_in1(9),
    .BITSIZE_out1(9)) reg_81 (.out1(out_reg_81_reg_81),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_min_expr_FU_32_0_32_163_i0_fu_forward_kernel_500072_500510),
    .wenable(wrenable_reg_81));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_82 (.out1(out_reg_82_reg_82),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0),
    .wenable(wrenable_reg_82));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_83 (.out1(out_reg_83_reg_83),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0),
    .wenable(wrenable_reg_83));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_84 (.out1(out_reg_84_reg_84),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0),
    .wenable(wrenable_reg_84));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_85 (.out1(out_reg_85_reg_85),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0),
    .wenable(wrenable_reg_85));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_86 (.out1(out_reg_86_reg_86),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_array_500626_0),
    .wenable(wrenable_reg_86));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_87 (.out1(out_reg_87_reg_87),
    .clock(clock),
    .reset(reset),
    .in1(out_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_array_500626_0),
    .wenable(wrenable_reg_87));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_88 (.out1(out_reg_88_reg_88),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15),
    .wenable(wrenable_reg_88));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_89 (.out1(out_reg_89_reg_89),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i16_fu_forward_kernel_500072_500535),
    .wenable(wrenable_reg_89));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_22_i0_fu_forward_kernel_500072_500485),
    .wenable(wrenable_reg_9));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_90 (.out1(out_reg_90_reg_90),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i17_fu_forward_kernel_500072_500540),
    .wenable(wrenable_reg_90));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_91 (.out1(out_reg_91_reg_91),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i18_fu_forward_kernel_500072_500545),
    .wenable(wrenable_reg_91));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_92 (.out1(out_reg_92_reg_92),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i19_fu_forward_kernel_500072_500550),
    .wenable(wrenable_reg_92));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_93 (.out1(out_reg_93_reg_93),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i20_fu_forward_kernel_500072_500555),
    .wenable(wrenable_reg_93));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_94 (.out1(out_reg_94_reg_94),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i4_fu_forward_kernel_500072_501564),
    .wenable(wrenable_reg_94));
  register_STD #(.BITSIZE_in1(17),
    .BITSIZE_out1(17)) reg_95 (.out1(out_reg_95_reg_95),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i1_fu_forward_kernel_500072_501570),
    .wenable(wrenable_reg_95));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_96 (.out1(out_reg_96_reg_96),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i6_fu_forward_kernel_500072_501574),
    .wenable(wrenable_reg_96));
  register_STD #(.BITSIZE_in1(18),
    .BITSIZE_out1(18)) reg_97 (.out1(out_reg_97_reg_97),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_16_16_16_0_166_i2_fu_forward_kernel_500072_501576),
    .wenable(wrenable_reg_97));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_98 (.out1(out_reg_98_reg_98),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_mult_expr_FU_32_32_32_0_167_i9_fu_forward_kernel_500072_501584),
    .wenable(wrenable_reg_98));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_99 (.out1(out_reg_99_reg_99),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_negate_expr_FU_32_32_170_i0_fu_forward_kernel_500072_501586),
    .wenable(wrenable_reg_99));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) ui_mult_expr_FU_32_32_32_0_167_i15 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i15_ui_mult_expr_FU_32_32_32_0_167_i15),
    .clock(clock),
    .in1(out_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0),
    .in2(out_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) ui_mult_expr_FU_32_32_32_0_167_i21 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i21_ui_mult_expr_FU_32_32_32_0_167_i21),
    .clock(clock),
    .in1(out_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0),
    .in2(out_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) ui_mult_expr_FU_32_32_32_0_167_i22 (.out1(out_ui_mult_expr_FU_32_32_32_0_167_i22_ui_mult_expr_FU_32_32_32_0_167_i22),
    .clock(clock),
    .in1(out_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1),
    .in2(out_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1));
  // io-signal post fix
  assign OUT_CONDITION_forward_kernel_500072_500096 = out_read_cond_FU_11_i0_fu_forward_kernel_500072_500096;
  assign OUT_CONDITION_forward_kernel_500072_500559 = out_read_cond_FU_45_i0_fu_forward_kernel_500072_500559;
  assign OUT_CONDITION_forward_kernel_500072_501520 = out_read_cond_FU_65_i0_fu_forward_kernel_500072_501520;
  assign OUT_MULTIIF_forward_kernel_500072_503384 = out_multi_read_cond_FU_23_i0_fu_forward_kernel_500072_503384;

endmodule

// FSM based controller description for forward_kernel
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_forward_kernel(done_port,
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD,
  fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE,
  fuselector_BMEMORY_CTRLN_109_i0_LOAD,
  fuselector_BMEMORY_CTRLN_109_i0_STORE,
  fuselector_BMEMORY_CTRLN_109_i1_LOAD,
  fuselector_BMEMORY_CTRLN_109_i1_STORE,
  selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1,
  selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0,
  selector_MUX_170_reg_0_0_0_0,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1,
  selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0,
  selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1,
  selector_MUX_248_reg_29_0_0_0,
  selector_MUX_250_reg_30_0_0_0,
  selector_MUX_285_reg_62_0_0_0,
  selector_MUX_286_reg_63_0_0_0,
  selector_MUX_287_reg_64_0_0_0,
  selector_MUX_288_reg_65_0_0_0,
  selector_MUX_289_reg_66_0_0_0,
  selector_MUX_290_reg_67_0_0_0,
  selector_MUX_291_reg_68_0_0_0,
  selector_MUX_292_reg_69_0_0_0,
  selector_MUX_293_reg_7_0_0_0,
  selector_MUX_294_reg_70_0_0_0,
  selector_MUX_295_reg_71_0_0_0,
  selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0,
  selector_MUX_304_reg_8_0_0_0,
  selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0,
  selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0,
  selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0,
  selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1,
  selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0,
  selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1,
  selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0,
  selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0,
  selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0,
  selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2,
  selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2,
  selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0,
  selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0,
  selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1,
  selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0,
  selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1,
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
  wrenable_reg_150,
  wrenable_reg_151,
  wrenable_reg_152,
  wrenable_reg_153,
  wrenable_reg_154,
  wrenable_reg_155,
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
  OUT_CONDITION_forward_kernel_500072_500096,
  OUT_CONDITION_forward_kernel_500072_500559,
  OUT_CONDITION_forward_kernel_500072_501520,
  OUT_MULTIIF_forward_kernel_500072_503384,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_forward_kernel_500072_500096;
  input OUT_CONDITION_forward_kernel_500072_500559;
  input OUT_CONDITION_forward_kernel_500072_501520;
  input [1:0] OUT_MULTIIF_forward_kernel_500072_503384;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD;
  output fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE;
  output fuselector_BMEMORY_CTRLN_109_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_109_i0_STORE;
  output fuselector_BMEMORY_CTRLN_109_i1_LOAD;
  output fuselector_BMEMORY_CTRLN_109_i1_STORE;
  output selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  output selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  output selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1;
  output selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0;
  output selector_MUX_170_reg_0_0_0_0;
  output selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0;
  output selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1;
  output selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0;
  output selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  output selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  output selector_MUX_248_reg_29_0_0_0;
  output selector_MUX_250_reg_30_0_0_0;
  output selector_MUX_285_reg_62_0_0_0;
  output selector_MUX_286_reg_63_0_0_0;
  output selector_MUX_287_reg_64_0_0_0;
  output selector_MUX_288_reg_65_0_0_0;
  output selector_MUX_289_reg_66_0_0_0;
  output selector_MUX_290_reg_67_0_0_0;
  output selector_MUX_291_reg_68_0_0_0;
  output selector_MUX_292_reg_69_0_0_0;
  output selector_MUX_293_reg_7_0_0_0;
  output selector_MUX_294_reg_70_0_0_0;
  output selector_MUX_295_reg_71_0_0_0;
  output selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  output selector_MUX_304_reg_8_0_0_0;
  output selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0;
  output selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0;
  output selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0;
  output selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1;
  output selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0;
  output selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1;
  output selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0;
  output selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0;
  output selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0;
  output selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0;
  output selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0;
  output selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1;
  output selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2;
  output selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0;
  output selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0;
  output selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1;
  output selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2;
  output selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0;
  output selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0;
  output selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1;
  output selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0;
  output selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1;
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
  output wrenable_reg_150;
  output wrenable_reg_151;
  output wrenable_reg_152;
  output wrenable_reg_153;
  output wrenable_reg_154;
  output wrenable_reg_155;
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
  parameter [4:0] S_1 = 5'd1,
    S_0 = 5'd0,
    S_5 = 5'd5,
    S_2 = 5'd2,
    S_3 = 5'd3,
    S_4 = 5'd4,
    S_13 = 5'd13,
    S_14 = 5'd14,
    S_15 = 5'd15,
    S_16 = 5'd16,
    S_17 = 5'd17,
    S_18 = 5'd18,
    S_19 = 5'd19,
    S_6 = 5'd6,
    S_7 = 5'd7,
    S_8 = 5'd8,
    S_9 = 5'd9,
    S_10 = 5'd10,
    S_11 = 5'd11,
    S_12 = 5'd12,
    S_20 = 5'd20,
    S_21 = 5'd21,
    S_22 = 5'd22,
    S_23 = 5'd23,
    S_24 = 5'd24,
    S_25 = 5'd25,
    S_26 = 5'd26,
    S_27 = 5'd27,
    S_28 = 5'd28,
    S_29 = 5'd29,
    S_30 = 5'd30;
  reg [4:0] _present_state=S_1, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD;
  reg fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE;
  reg fuselector_BMEMORY_CTRLN_109_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_109_i0_STORE;
  reg fuselector_BMEMORY_CTRLN_109_i1_LOAD;
  reg fuselector_BMEMORY_CTRLN_109_i1_STORE;
  reg selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  reg selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  reg selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1;
  reg selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0;
  reg selector_MUX_170_reg_0_0_0_0;
  reg selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0;
  reg selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1;
  reg selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0;
  reg selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  reg selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  reg selector_MUX_248_reg_29_0_0_0;
  reg selector_MUX_250_reg_30_0_0_0;
  reg selector_MUX_285_reg_62_0_0_0;
  reg selector_MUX_286_reg_63_0_0_0;
  reg selector_MUX_287_reg_64_0_0_0;
  reg selector_MUX_288_reg_65_0_0_0;
  reg selector_MUX_289_reg_66_0_0_0;
  reg selector_MUX_290_reg_67_0_0_0;
  reg selector_MUX_291_reg_68_0_0_0;
  reg selector_MUX_292_reg_69_0_0_0;
  reg selector_MUX_293_reg_7_0_0_0;
  reg selector_MUX_294_reg_70_0_0_0;
  reg selector_MUX_295_reg_71_0_0_0;
  reg selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  reg selector_MUX_304_reg_8_0_0_0;
  reg selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0;
  reg selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0;
  reg selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0;
  reg selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1;
  reg selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0;
  reg selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1;
  reg selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0;
  reg selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0;
  reg selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0;
  reg selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0;
  reg selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0;
  reg selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1;
  reg selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2;
  reg selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0;
  reg selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0;
  reg selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1;
  reg selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2;
  reg selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0;
  reg selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0;
  reg selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1;
  reg selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0;
  reg selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1;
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
  reg wrenable_reg_150;
  reg wrenable_reg_151;
  reg wrenable_reg_152;
  reg wrenable_reg_153;
  reg wrenable_reg_154;
  reg wrenable_reg_155;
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
    fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_109_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_109_i0_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_109_i1_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_109_i1_STORE = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0 = 1'b0;
    selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 = 1'b0;
    selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1 = 1'b0;
    selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0 = 1'b0;
    selector_MUX_170_reg_0_0_0_0 = 1'b0;
    selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0 = 1'b0;
    selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1 = 1'b0;
    selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0 = 1'b0;
    selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 = 1'b0;
    selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 = 1'b0;
    selector_MUX_248_reg_29_0_0_0 = 1'b0;
    selector_MUX_250_reg_30_0_0_0 = 1'b0;
    selector_MUX_285_reg_62_0_0_0 = 1'b0;
    selector_MUX_286_reg_63_0_0_0 = 1'b0;
    selector_MUX_287_reg_64_0_0_0 = 1'b0;
    selector_MUX_288_reg_65_0_0_0 = 1'b0;
    selector_MUX_289_reg_66_0_0_0 = 1'b0;
    selector_MUX_290_reg_67_0_0_0 = 1'b0;
    selector_MUX_291_reg_68_0_0_0 = 1'b0;
    selector_MUX_292_reg_69_0_0_0 = 1'b0;
    selector_MUX_293_reg_7_0_0_0 = 1'b0;
    selector_MUX_294_reg_70_0_0_0 = 1'b0;
    selector_MUX_295_reg_71_0_0_0 = 1'b0;
    selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 = 1'b0;
    selector_MUX_304_reg_8_0_0_0 = 1'b0;
    selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0 = 1'b0;
    selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0 = 1'b0;
    selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0 = 1'b0;
    selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1 = 1'b0;
    selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0 = 1'b0;
    selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1 = 1'b0;
    selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0 = 1'b0;
    selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0 = 1'b0;
    selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0 = 1'b0;
    selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0 = 1'b0;
    selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0 = 1'b0;
    selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1 = 1'b0;
    selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2 = 1'b0;
    selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0 = 1'b0;
    selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0 = 1'b0;
    selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1 = 1'b0;
    selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2 = 1'b0;
    selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0 = 1'b0;
    selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0 = 1'b0;
    selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1 = 1'b0;
    selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0 = 1'b0;
    selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1 = 1'b0;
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
    wrenable_reg_150 = 1'b0;
    wrenable_reg_151 = 1'b0;
    wrenable_reg_152 = 1'b0;
    wrenable_reg_153 = 1'b0;
    wrenable_reg_154 = 1'b0;
    wrenable_reg_155 = 1'b0;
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
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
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
          selector_MUX_170_reg_0_0_0_0 = 1'b1;
          selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_7 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_500096 == 1'b1)
            begin
              _next_state = S_0;
              wrenable_reg_7 = 1'b0;
            end
          else
            begin
              _next_state = S_5;
              selector_MUX_170_reg_0_0_0_0 = 1'b0;
              wrenable_reg_0 = 1'b0;
            end
        end
      S_5 :
        begin
          selector_MUX_293_reg_7_0_0_0 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_2;
        end
      S_2 :
        begin
          selector_MUX_304_reg_8_0_0_0 = 1'b1;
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
          wrenable_reg_27 = 1'b1;
          wrenable_reg_28 = 1'b1;
          wrenable_reg_8 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD = 1'b1;
          selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          selector_MUX_248_reg_29_0_0_0 = 1'b1;
          wrenable_reg_29 = 1'b1;
          wrenable_reg_30 = 1'b1;
          _next_state = S_13;
        end
      S_13 :
        begin
          selector_MUX_250_reg_30_0_0_0 = 1'b1;
          wrenable_reg_30 = 1'b1;
          wrenable_reg_31 = 1'b1;
          wrenable_reg_32 = 1'b1;
          wrenable_reg_33 = 1'b1;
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
          _next_state = S_14;
        end
      S_14 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD = 1'b1;
          wrenable_reg_48 = 1'b1;
          wrenable_reg_49 = 1'b1;
          wrenable_reg_50 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_54 = 1'b1;
          wrenable_reg_55 = 1'b1;
          wrenable_reg_56 = 1'b1;
          wrenable_reg_57 = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          fuselector_BMEMORY_CTRLN_109_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_109_i1_LOAD = 1'b1;
          selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1 = 1'b1;
          selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0 = 1'b1;
          _next_state = S_16;
        end
      S_16 :
        begin
          fuselector_BMEMORY_CTRLN_109_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_109_i1_LOAD = 1'b1;
          selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0 = 1'b1;
          selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0 = 1'b1;
          selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1 = 1'b1;
          selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0 = 1'b1;
          selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1 = 1'b1;
          selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0 = 1'b1;
          wrenable_reg_58 = 1'b1;
          wrenable_reg_59 = 1'b1;
          _next_state = S_17;
        end
      S_17 :
        begin
          fuselector_BMEMORY_CTRLN_109_i0_LOAD = 1'b1;
          selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0 = 1'b1;
          selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0 = 1'b1;
          selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0 = 1'b1;
          wrenable_reg_58 = 1'b1;
          wrenable_reg_60 = 1'b1;
          _next_state = S_18;
        end
      S_18 :
        begin
          wrenable_reg_61 = 1'b1;
          _next_state = S_19;
        end
      S_19 :
        begin
          wrenable_reg_29 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_501520 == 1'b1)
            begin
              _next_state = S_6;
            end
          else
            begin
              _next_state = S_13;
            end
        end
      S_6 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE = 1'b1;
          selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0 = 1'b1;
          wrenable_reg_62 = 1'b1;
          wrenable_reg_63 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_65 = 1'b1;
          wrenable_reg_66 = 1'b1;
          wrenable_reg_67 = 1'b1;
          wrenable_reg_68 = 1'b1;
          wrenable_reg_69 = 1'b1;
          wrenable_reg_70 = 1'b1;
          wrenable_reg_71 = 1'b1;
          casez (OUT_MULTIIF_forward_kernel_500072_503384)
            2'b01 :
              begin
                _next_state = S_2;
                wrenable_reg_62 = 1'b0;
                wrenable_reg_63 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_65 = 1'b0;
                wrenable_reg_66 = 1'b0;
                wrenable_reg_67 = 1'b0;
                wrenable_reg_68 = 1'b0;
                wrenable_reg_69 = 1'b0;
                wrenable_reg_70 = 1'b0;
                wrenable_reg_71 = 1'b0;
              end
            2'b10 :
              begin
                _next_state = S_7;
              end
            default:
              begin
                _next_state = S_5;
                wrenable_reg_62 = 1'b0;
                wrenable_reg_63 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_65 = 1'b0;
                wrenable_reg_66 = 1'b0;
                wrenable_reg_67 = 1'b0;
                wrenable_reg_68 = 1'b0;
                wrenable_reg_69 = 1'b0;
                wrenable_reg_70 = 1'b0;
                wrenable_reg_71 = 1'b0;
              end
          endcase
        end
      S_7 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD = 1'b1;
          selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1 = 1'b1;
          selector_MUX_285_reg_62_0_0_0 = 1'b1;
          selector_MUX_295_reg_71_0_0_0 = 1'b1;
          wrenable_reg_62 = 1'b1;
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
          _next_state = S_8;
        end
      S_8 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD = 1'b1;
          selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1 = 1'b1;
          selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1 = 1'b1;
          wrenable_reg_81 = 1'b1;
          wrenable_reg_82 = 1'b1;
          wrenable_reg_83 = 1'b1;
          _next_state = S_9;
        end
      S_9 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD = 1'b1;
          selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0 = 1'b1;
          selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0 = 1'b1;
          wrenable_reg_84 = 1'b1;
          wrenable_reg_85 = 1'b1;
          _next_state = S_10;
        end
      S_10 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD = 1'b1;
          fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD = 1'b1;
          selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0 = 1'b1;
          selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0 = 1'b1;
          selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0 = 1'b1;
          selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0 = 1'b1;
          wrenable_reg_86 = 1'b1;
          wrenable_reg_87 = 1'b1;
          _next_state = S_11;
        end
      S_11 :
        begin
          selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0 = 1'b1;
          selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0 = 1'b1;
          selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0 = 1'b1;
          selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1 = 1'b1;
          selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0 = 1'b1;
          selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0 = 1'b1;
          wrenable_reg_58 = 1'b1;
          wrenable_reg_59 = 1'b1;
          wrenable_reg_88 = 1'b1;
          wrenable_reg_89 = 1'b1;
          wrenable_reg_90 = 1'b1;
          wrenable_reg_91 = 1'b1;
          wrenable_reg_92 = 1'b1;
          wrenable_reg_93 = 1'b1;
          _next_state = S_12;
        end
      S_12 :
        begin
          selector_MUX_286_reg_63_0_0_0 = 1'b1;
          selector_MUX_287_reg_64_0_0_0 = 1'b1;
          selector_MUX_288_reg_65_0_0_0 = 1'b1;
          selector_MUX_289_reg_66_0_0_0 = 1'b1;
          selector_MUX_290_reg_67_0_0_0 = 1'b1;
          selector_MUX_291_reg_68_0_0_0 = 1'b1;
          selector_MUX_292_reg_69_0_0_0 = 1'b1;
          selector_MUX_294_reg_70_0_0_0 = 1'b1;
          wrenable_reg_63 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_65 = 1'b1;
          wrenable_reg_66 = 1'b1;
          wrenable_reg_67 = 1'b1;
          wrenable_reg_68 = 1'b1;
          wrenable_reg_69 = 1'b1;
          wrenable_reg_70 = 1'b1;
          if (OUT_CONDITION_forward_kernel_500072_500559 == 1'b1)
            begin
              _next_state = S_20;
            end
          else
            begin
              _next_state = S_7;
            end
        end
      S_20 :
        begin
          selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2 = 1'b1;
          selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1 = 1'b1;
          wrenable_reg_100 = 1'b1;
          wrenable_reg_101 = 1'b1;
          wrenable_reg_102 = 1'b1;
          wrenable_reg_103 = 1'b1;
          wrenable_reg_104 = 1'b1;
          wrenable_reg_105 = 1'b1;
          wrenable_reg_106 = 1'b1;
          wrenable_reg_107 = 1'b1;
          wrenable_reg_108 = 1'b1;
          wrenable_reg_109 = 1'b1;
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
          wrenable_reg_58 = 1'b1;
          wrenable_reg_94 = 1'b1;
          wrenable_reg_95 = 1'b1;
          wrenable_reg_96 = 1'b1;
          wrenable_reg_97 = 1'b1;
          wrenable_reg_98 = 1'b1;
          wrenable_reg_99 = 1'b1;
          _next_state = S_21;
        end
      S_21 :
        begin
          wrenable_reg_128 = 1'b1;
          wrenable_reg_129 = 1'b1;
          wrenable_reg_130 = 1'b1;
          wrenable_reg_131 = 1'b1;
          wrenable_reg_132 = 1'b1;
          _next_state = S_22;
        end
      S_22 :
        begin
          wrenable_reg_133 = 1'b1;
          wrenable_reg_134 = 1'b1;
          wrenable_reg_135 = 1'b1;
          wrenable_reg_136 = 1'b1;
          wrenable_reg_137 = 1'b1;
          wrenable_reg_138 = 1'b1;
          wrenable_reg_139 = 1'b1;
          _next_state = S_23;
        end
      S_23 :
        begin
          selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2 = 1'b1;
          selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0 = 1'b1;
          wrenable_reg_140 = 1'b1;
          wrenable_reg_141 = 1'b1;
          wrenable_reg_142 = 1'b1;
          wrenable_reg_143 = 1'b1;
          wrenable_reg_144 = 1'b1;
          wrenable_reg_145 = 1'b1;
          wrenable_reg_146 = 1'b1;
          wrenable_reg_58 = 1'b1;
          _next_state = S_24;
        end
      S_24 :
        begin
          wrenable_reg_147 = 1'b1;
          wrenable_reg_148 = 1'b1;
          wrenable_reg_149 = 1'b1;
          wrenable_reg_150 = 1'b1;
          wrenable_reg_151 = 1'b1;
          wrenable_reg_152 = 1'b1;
          wrenable_reg_153 = 1'b1;
          _next_state = S_25;
        end
      S_25 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE = 1'b1;
          selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0 = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0 = 1'b1;
          selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0 = 1'b1;
          wrenable_reg_154 = 1'b1;
          _next_state = S_26;
        end
      S_26 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE = 1'b1;
          selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0 = 1'b1;
          _next_state = S_27;
        end
      S_27 :
        begin
          fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD = 1'b1;
          selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0 = 1'b1;
          _next_state = S_28;
        end
      S_28 :
        begin
          wrenable_reg_155 = 1'b1;
          _next_state = S_29;
        end
      S_29 :
        begin
          fuselector_BMEMORY_CTRLN_109_i1_STORE = 1'b1;
          selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1 = 1'b1;
          _next_state = S_30;
          done_port = 1'b1;
        end
      S_30 :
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
  wire OUT_CONDITION_forward_kernel_500072_500096;
  wire OUT_CONDITION_forward_kernel_500072_500559;
  wire OUT_CONDITION_forward_kernel_500072_501520;
  wire [1:0] OUT_MULTIIF_forward_kernel_500072_503384;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_0_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD;
  wire fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE;
  wire fuselector_BMEMORY_CTRLN_109_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_109_i0_STORE;
  wire fuselector_BMEMORY_CTRLN_109_i1_LOAD;
  wire fuselector_BMEMORY_CTRLN_109_i1_STORE;
  wire selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0;
  wire selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0;
  wire selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1;
  wire selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0;
  wire selector_MUX_170_reg_0_0_0_0;
  wire selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0;
  wire selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1;
  wire selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0;
  wire selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0;
  wire selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1;
  wire selector_MUX_248_reg_29_0_0_0;
  wire selector_MUX_250_reg_30_0_0_0;
  wire selector_MUX_285_reg_62_0_0_0;
  wire selector_MUX_286_reg_63_0_0_0;
  wire selector_MUX_287_reg_64_0_0_0;
  wire selector_MUX_288_reg_65_0_0_0;
  wire selector_MUX_289_reg_66_0_0_0;
  wire selector_MUX_290_reg_67_0_0_0;
  wire selector_MUX_291_reg_68_0_0_0;
  wire selector_MUX_292_reg_69_0_0_0;
  wire selector_MUX_293_reg_7_0_0_0;
  wire selector_MUX_294_reg_70_0_0_0;
  wire selector_MUX_295_reg_71_0_0_0;
  wire selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0;
  wire selector_MUX_304_reg_8_0_0_0;
  wire selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0;
  wire selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0;
  wire selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0;
  wire selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1;
  wire selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0;
  wire selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1;
  wire selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0;
  wire selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0;
  wire selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0;
  wire selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0;
  wire selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0;
  wire selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1;
  wire selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2;
  wire selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0;
  wire selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0;
  wire selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1;
  wire selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2;
  wire selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0;
  wire selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0;
  wire selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1;
  wire selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0;
  wire selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1;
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
  wire wrenable_reg_150;
  wire wrenable_reg_151;
  wire wrenable_reg_152;
  wire wrenable_reg_153;
  wire wrenable_reg_154;
  wire wrenable_reg_155;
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
    .fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE),
    .fuselector_BMEMORY_CTRLN_109_i0_LOAD(fuselector_BMEMORY_CTRLN_109_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_109_i0_STORE(fuselector_BMEMORY_CTRLN_109_i0_STORE),
    .fuselector_BMEMORY_CTRLN_109_i1_LOAD(fuselector_BMEMORY_CTRLN_109_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_109_i1_STORE(fuselector_BMEMORY_CTRLN_109_i1_STORE),
    .selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0),
    .selector_MUX_170_reg_0_0_0_0(selector_MUX_170_reg_0_0_0_0),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .selector_MUX_248_reg_29_0_0_0(selector_MUX_248_reg_29_0_0_0),
    .selector_MUX_250_reg_30_0_0_0(selector_MUX_250_reg_30_0_0_0),
    .selector_MUX_285_reg_62_0_0_0(selector_MUX_285_reg_62_0_0_0),
    .selector_MUX_286_reg_63_0_0_0(selector_MUX_286_reg_63_0_0_0),
    .selector_MUX_287_reg_64_0_0_0(selector_MUX_287_reg_64_0_0_0),
    .selector_MUX_288_reg_65_0_0_0(selector_MUX_288_reg_65_0_0_0),
    .selector_MUX_289_reg_66_0_0_0(selector_MUX_289_reg_66_0_0_0),
    .selector_MUX_290_reg_67_0_0_0(selector_MUX_290_reg_67_0_0_0),
    .selector_MUX_291_reg_68_0_0_0(selector_MUX_291_reg_68_0_0_0),
    .selector_MUX_292_reg_69_0_0_0(selector_MUX_292_reg_69_0_0_0),
    .selector_MUX_293_reg_7_0_0_0(selector_MUX_293_reg_7_0_0_0),
    .selector_MUX_294_reg_70_0_0_0(selector_MUX_294_reg_70_0_0_0),
    .selector_MUX_295_reg_71_0_0_0(selector_MUX_295_reg_71_0_0_0),
    .selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .selector_MUX_304_reg_8_0_0_0(selector_MUX_304_reg_8_0_0_0),
    .selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0),
    .selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0),
    .selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1),
    .selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0),
    .selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1),
    .selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0(selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0),
    .selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0),
    .selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0(selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0),
    .selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0(selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0),
    .selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0),
    .selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1),
    .selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0),
    .selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1),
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
    .wrenable_reg_150(wrenable_reg_150),
    .wrenable_reg_151(wrenable_reg_151),
    .wrenable_reg_152(wrenable_reg_152),
    .wrenable_reg_153(wrenable_reg_153),
    .wrenable_reg_154(wrenable_reg_154),
    .wrenable_reg_155(wrenable_reg_155),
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
    .OUT_CONDITION_forward_kernel_500072_500096(OUT_CONDITION_forward_kernel_500072_500096),
    .OUT_CONDITION_forward_kernel_500072_500559(OUT_CONDITION_forward_kernel_500072_500559),
    .OUT_CONDITION_forward_kernel_500072_501520(OUT_CONDITION_forward_kernel_500072_501520),
    .OUT_MULTIIF_forward_kernel_500072_503384(OUT_MULTIIF_forward_kernel_500072_503384),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_forward_kernel #(.MEM_var_500111_500072(8192),
    .MEM_var_500247_500072(8192),
    .MEM_var_500605_500072(8192),
    .MEM_var_500626_500072(8192),
    .MEM_var_501949_500072(8192)) Datapath_i (.Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION_forward_kernel_500072_500096(OUT_CONDITION_forward_kernel_500072_500096),
    .OUT_CONDITION_forward_kernel_500072_500559(OUT_CONDITION_forward_kernel_500072_500559),
    .OUT_CONDITION_forward_kernel_500072_501520(OUT_CONDITION_forward_kernel_500072_501520),
    .OUT_MULTIIF_forward_kernel_500072_503384(OUT_MULTIIF_forward_kernel_500072_503384),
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
    .fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_4_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_2_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_STORE),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_LOAD),
    .fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE(fuselector_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i1_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i2_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i3_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i4_STORE),
    .fuselector_BMEMORY_CTRLN_109_i0_LOAD(fuselector_BMEMORY_CTRLN_109_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_109_i0_STORE(fuselector_BMEMORY_CTRLN_109_i0_STORE),
    .fuselector_BMEMORY_CTRLN_109_i1_LOAD(fuselector_BMEMORY_CTRLN_109_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_109_i1_STORE(fuselector_BMEMORY_CTRLN_109_i1_STORE),
    .selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_BRAM_NN_0_i0_0_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_0),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_0_1),
    .selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0(selector_MUX_15_ARRAY_1D_STD_BRAM_NN_SDS_3_i0_1_1_0),
    .selector_MUX_170_reg_0_0_0_0(selector_MUX_170_reg_0_0_0_0),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_0),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_0_1),
    .selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0(selector_MUX_18_ARRAY_1D_STD_BRAM_NN_SDS_3_i1_1_1_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_0),
    .selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1(selector_MUX_1_ARRAY_1D_STD_BRAM_NN_0_i0_1_0_1),
    .selector_MUX_248_reg_29_0_0_0(selector_MUX_248_reg_29_0_0_0),
    .selector_MUX_250_reg_30_0_0_0(selector_MUX_250_reg_30_0_0_0),
    .selector_MUX_285_reg_62_0_0_0(selector_MUX_285_reg_62_0_0_0),
    .selector_MUX_286_reg_63_0_0_0(selector_MUX_286_reg_63_0_0_0),
    .selector_MUX_287_reg_64_0_0_0(selector_MUX_287_reg_64_0_0_0),
    .selector_MUX_288_reg_65_0_0_0(selector_MUX_288_reg_65_0_0_0),
    .selector_MUX_289_reg_66_0_0_0(selector_MUX_289_reg_66_0_0_0),
    .selector_MUX_290_reg_67_0_0_0(selector_MUX_290_reg_67_0_0_0),
    .selector_MUX_291_reg_68_0_0_0(selector_MUX_291_reg_68_0_0_0),
    .selector_MUX_292_reg_69_0_0_0(selector_MUX_292_reg_69_0_0_0),
    .selector_MUX_293_reg_7_0_0_0(selector_MUX_293_reg_7_0_0_0),
    .selector_MUX_294_reg_70_0_0_0(selector_MUX_294_reg_70_0_0_0),
    .selector_MUX_295_reg_71_0_0_0(selector_MUX_295_reg_71_0_0_0),
    .selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0(selector_MUX_2_ARRAY_1D_STD_BRAM_NN_0_i0_2_0_0),
    .selector_MUX_304_reg_8_0_0_0(selector_MUX_304_reg_8_0_0_0),
    .selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0(selector_MUX_4_ARRAY_1D_STD_BRAM_NN_4_i0_0_0_0),
    .selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0(selector_MUX_5_ARRAY_1D_STD_BRAM_NN_4_i0_1_0_0),
    .selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_0),
    .selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1(selector_MUX_62_BMEMORY_CTRLN_109_i0_1_0_1),
    .selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_0),
    .selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1(selector_MUX_66_BMEMORY_CTRLN_109_i1_1_0_1),
    .selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0(selector_MUX_67_BMEMORY_CTRLN_109_i1_2_0_0),
    .selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0(selector_MUX_6_ARRAY_1D_STD_BRAM_NN_4_i0_2_0_0),
    .selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0(selector_MUX_956_ui_mult_expr_FU_32_32_32_0_167_i15_0_0_0),
    .selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0(selector_MUX_957_ui_mult_expr_FU_32_32_32_0_167_i15_1_0_0),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_0),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_1),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_0_2),
    .selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0(selector_MUX_970_ui_mult_expr_FU_32_32_32_0_167_i21_0_1_0),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_0),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_1),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_0_2),
    .selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0(selector_MUX_971_ui_mult_expr_FU_32_32_32_0_167_i21_1_1_0),
    .selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_0),
    .selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1(selector_MUX_972_ui_mult_expr_FU_32_32_32_0_167_i22_0_0_1),
    .selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_0),
    .selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1(selector_MUX_973_ui_mult_expr_FU_32_32_32_0_167_i22_1_0_1),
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
    .wrenable_reg_150(wrenable_reg_150),
    .wrenable_reg_151(wrenable_reg_151),
    .wrenable_reg_152(wrenable_reg_152),
    .wrenable_reg_153(wrenable_reg_153),
    .wrenable_reg_154(wrenable_reg_154),
    .wrenable_reg_155(wrenable_reg_155),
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


