`timescale 1ns / 1ps
module adder_4bit_tb (
);
logic [3:0] a_s,[3:0] b_s,[3:0];
logic [4:0] s_s;

adder_4bit DUT(
	.A_i(a_s),
	.B_i(b_s),
	.S_o(s_s)
);
initial begin
	a_s = 4'b1011;
	b_s = 4'b1111;
	

end
endmodule : adder_4bit_tb
