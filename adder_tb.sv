`timescale 1ns / 1ps
module adder_tb (
//empty declarative part
);
// internal net declaration
logic a_s, b_s, cin_s;
logic s_s, cout_s;
//DUT : component instanciation
adder DUT (
	.A_i(a_s),
	.B_i(b_s),
	.Cin_i(cin_s),
	.Cout_o(cout_s),
	.S_o(s_s)
);//stimuli generation
initial begin
	a_s = 0;
	b_s = 1;
	cin_s = 0;
repeat (10) begin
	#7 a_s = ~a_s;
	#13 b_s = ~b_s;
	#29 cin_s = ~cin_s;
	end
end
endmodule : adder_tb
