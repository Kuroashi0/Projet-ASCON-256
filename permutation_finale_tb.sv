//Realisation du test bench la permutation finale
//Belkadi Riles
//permutation_finale_tb.sv
`timescale 1ns / 1ps
module permutation_finale_tb;
	import ascon_pack::*;
	//entre
	type_state state_s;
	//permutation simple
	logic mod_s;
	logic [3:0] round_s;
	logic clock_s;
	logic reset_s;
	logic en_s;
	logic [127:0] key_s	;
	// begin
	logic [127:0] data_xor_begin_s;
	logic en_xor_data_s;
	logic en_xor_begin_key_s;
	// end
	logic en_xor_lsb_s;
	logic en_xor_end_key_s;
	//sortie
	type_state state_2_s;
	type_state permutloop_s;
	//registre cipher & tag
	logic [127:0] cipher_s;
	logic [127:0] tag_s;
	logic en_cipher_s;
	logic en_tag_s;	
	
	

	permutation_finale DUT (
		.state_i(state_s),
		.mod_i(mod_s),
		.round_i(round_s),
		.clock_i(clock_s),
		.resetb_i(reset_s),
		.en_i(en_s),
		.key_i(key_s),
		.data_i(data_xor_begin_s),
		.en_xor_data_i(en_xor_data_s),
		.en_xor_begin_key_i(en_xor_begin_key_s),
		.en_xor_lsb_i(en_xor_lsb_s),
		.en_xor_end_key_i(en_xor_end_key_s),
		.state_o(state_2_s),
		.permutloop_o(permutloop_s),
		.cipher_o(cipher_s),
		.tag_o(tag_s),
		.en_cipher_i(en_tag_s),
		.en_tag_i(en_tag_s)
	);

// Horloge simple
    initial begin
	clock_s = 0;
    	forever #10 clock_s = ~clock_s;
	end
    initial begin
        mod_s = 0;
        round_s = 4'd0;
        en_s = 1;
		en_cipher_s = 1;
		en_tag_s = 1;
        reset_s = 0;
		key_s = '0;
		data_xor_begin_s='0;
		en_xor_data_s = 0;
		en_xor_begin_key_s=0;
		en_xor_lsb_s=0;
		en_xor_end_key_s=0;
        state_s[0] = 64'h00001000808C0001;
        state_s[1] = 64'h6CB10AD9CA912F80;
        state_s[2] = 64'h691AED630E81901F;
        state_s[3] = 64'h0C4C36A20853217C;
        state_s[4] = 64'h46487B3E06D9D7A8;
	
        #10 reset_s = 1;  // fin du reset
	
	#10 mod_s = 1; 
	for (int i = 1 ; i < 12 ; i++) begin
	round_s = i ;
	
		if (round_s == 11) begin
			key_s = 128'h691AED630E81901F6CB10AD9CA912F80;
			en_xor_end_key_s = 1;
			en_cipher_s = 1;
			en_tag_s = 1;
		end
	#20;
	end
    end

endmodule 
		
		

