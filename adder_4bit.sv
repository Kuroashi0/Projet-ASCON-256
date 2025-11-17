`timescale 1ns / 1ps
module adder4 (
input logic [3:0] a_i,
input logic [3:0] b_i,
output logic [4:0] s_o
);
//internal net declaration
logic [3:0] carry_s;
//structural description
half_adder half_1 (
	.a_i(a_i[0]),
	.b_i(b_i[0]),
	.s_o(s_o[0]),
	.c_o(carry_s[0])
);

adder adder_1 (
	.A_i(a_i[1]),
	.B_i(b_i[1]),
	.Cin_i(carry_s[0]),
	.Cout_o(carry_s[1]),
	.S_o(s_o[1])
);
adder adder_2 (
	.A_i(a_i[2]),
	.B_i(b_i[2]),
	.Cin_i(carry_s[1]),
	.Cout_o(carry_s[2]),
	.S_o(s_o[2])
);
adder adder_3 (
	.A_i(a_i[3]),
	.B_i(b_i[3]),
	.Cin_i(carry_s[2]),
	.Cout_o(carry_s[3]),
	.S_o(s_o[3])
);
assign s_o[4] = carry_s[3];
endmodule : adder4



