/* verilator lint_off UNOPTFLAT */
`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Yusuf SUR
// Engineer: yusuf.sur@sabanciuniv.edu
//////////////////////////////////////////////////////////////////////////////////
module fa_comb (
  input in1_i,
  input in2_i,
  input c_i,
  output logic s_o,
  output logic c_o
);
  
  logic first_sum, first_carry, second_carry;
      
      half_adder inst_half_adder_0 (
		.a_i(in1_i),
		.b_i(in2_i),
		.s_o(first_sum),
		.c_o(first_carry) 
	 );	        
	 
	 half_adder inst_half_adder_1 (
		.a_i(first_sum),
		.b_i(c_i),
		.s_o(s_o),
		.c_o(second_carry) 
	 );	      
	 
 assign c_o = first_carry | second_carry;
 
endmodule

/* verilator lint_on UNOPTFLAT */
