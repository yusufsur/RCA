//////////////////////////////////////////////////////////////////////////////////
// Engineer: Yusuf SUR
// Engineer: yusuf.sur@sabanciuniv.edu
//////////////////////////////////////////////////////////////////////////////////
`timescale 1ns / 1ns
/* verilator lint_off UNOPTFLAT */
module rca_16bit
  import rca_pkg::*;
(
  input  logic [XLen/8-1:0] src1_i,  // source - 1   
  input  logic [XLen/8-1:0] src2_i,  // source - 2   
  input  logic            carry_i,   // when sel_i == 0, operation is addition, otherwise subtraction (it equals carry_i)
  output logic [XLen/8-1:0] result_o,  
  output logic            carry_o // carry output  
);

logic [XLen/8-1:0] sum;
logic [XLen/8:0] carry;

assign carry_o = carry[XLen/8];

assign carry[0] = carry_i;
assign result_o = sum;


genvar i;
generate
    for (i=0; i < XLen/8; i++) begin : gen_FA
        fa_comb FA (
        .in1_i(src1_i[i]),
        .in2_i(src2_i[i]),
        .c_i(carry[i]),
        .s_o(sum[i]),
        .c_o(carry[i+1])
        );   
    end
endgenerate
endmodule
