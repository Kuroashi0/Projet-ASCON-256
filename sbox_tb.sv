`timescale 1ns / 1ps
module sbox_tb (
);
logic [4:0] s_i;
logic [4:0] s_o;

sbox DUT (
	.sbox_i(s_i),
	.sbox_o(s_o)
);
initial begin
	s_i = 5'h00;
end
endmodule : sbox_tb
	
