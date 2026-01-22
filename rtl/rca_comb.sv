//////////////////////////////////////////////////////////////////////////////////
// Engineer: Yusuf SUR
// Engineer: yusuf.sur@sabanciuniv.edu
//////////////////////////////////////////////////////////////////////////////////
`timescale 1ns / 1ns
/* verilator lint_off UNOPTFLAT */
module rca_comb
import rca_pkg:
       :
         *;
  (
    input  logic [XLen-1:0] src1_i,  // source - 1
    input  logic [XLen-1:0] src2_i,  // source - 2
    input  logic            sel_i,   // when sel_i == 0, operation is addition, otherwise subtraction (it equals carry_i)
    output logic [XLen-1:0] result_o,
    output logic            carry_o, // carry output
    output logic            overflow_o
  );

  logic [XLen-1:0] src2_2scompl;
  logic [XLen:0] carry;

  assign carry_o = carry[XLen];

  assign src2_2scompl = src2_i ^{(XLen){sel_i}};

  assign carry[0] = sel_i;
  assign overflow_o = carry[XLen-1] ^ carry[XLen];

  genvar i;
  generate
    for (i=0; i < XLen; i++)
    begin : gen_FA
      fa_comb FA (
                .in1_i(src1_i[i]),
                .in2_i(src2_2scompl[i]),
                .c_i(carry[i]),
                .s_o(result_o[i]),
                .c_o(carry[i+1])
              );
    end
  endgenerate
endmodule
