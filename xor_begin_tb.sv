//Realisation du TB Xor Begin
//Belkadi Riles
//xor_begin_tb.sv
module xor_begin_tb
 import ascon_pack ::*;
	(
	);
	logic [127:0]data_s;
	type_state state_s;
	logic [127:0]key_s;
	logic xor_data_s;
	logic xor_begin_s;
	type_state state_2_s;

	xor_begin DUT (
		.data_i(data_s),
		.state_i(state_s),
		.key_i(key_s),
		.en_xor_data_i(xor_data_s),
		.en_xor_begin_key_i(xor_begin_s),
		.state_o(state_2_s)
	);
	 
	initial begin
	data_s = 128'h013F206172656E754_D20746E75696E65;
	key_s = '0;
	xor_data_s = 1;
	xor_begin_s= 0;	
	state_s[0] = 64'h2c3bc95b7a50915f;
    	state_s[1] = 64'h7b7d99f4d259f8b6;
    	state_s[2] = 64'h5559f34990428d74;
    	state_s[3] = 64'h9d90ceeb92993b0f;
    	state_s[4] = 64'h0693aa3bd58fed41;
end
endmodule : xor_begin_tb
	
	

