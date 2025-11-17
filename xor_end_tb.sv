//Realisation du TB Xor End
//Belkadi Riles
//xor_end_tb.sv
`timescale 1ns/1ps
module xor_end_tb
 import ascon_pack ::*;
	(
	);
	type_state state_s;
	logic [127:0]key_s;
	logic xor_lsb_s;
	logic xor_end_s;
	type_state state_2_s;

	xor_end DUT (
		.state_i(state_s),
		.key_i(key_s),
		.en_xor_lsb_i(xor_lsb_s),
		.en_xor_end_key_i(xor_end_s),
		.state_o(state_2_s)
	);
	
	initial begin
	key_s = 128'h691AED630E81901F6CB10AD9CA912F80;
	xor_lsb_s = 0;
	xor_end_s= 1;	
	state_s[0] = 64'h82BF91294BA5808D;
    	state_s[1] = 64'hD81EECA694136F8A;
    	state_s[2] = 64'h0217BC9EBD9FFF02;
    	state_s[3] = 64'h4dd2c87c59c2fb48;
    	state_s[4] = 64'h4e2b20c3e9eb3044;
end
endmodule : xor_end_tb
