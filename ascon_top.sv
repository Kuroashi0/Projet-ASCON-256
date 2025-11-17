//Riles Belkadi
//Ascon-top
//ascon_top.sv

`timescale 1 ns/ 1 ps

module ascon_init
	import ascon_pack ::*;
   (
	//Entrée de ascon top
	input logic start_i,
	input logic [127:0] data_i,
	input logic data_valid_i,
	input logic [127:0] key_i,
	input logic [127:0] nonce_i,
	//Clock & Reset
	input logic clock_i,
	input logic resetb_i,
	//Sortie de ascon_top
	output logic end_o,
	output logic end_init_o,
	output logic end_associate_o,
	output logic end_cipher_o,
	output logic cipher_o,
	output logic cipher_valid_o,
	output logic tag_o,
	//test 	
	output logic [3:0] round_test,
	output type_state nonce_2_s,
	output logic [127:0] CIPHER_s,
	output logic [127:0] TAG_s
	);

	//Signaux interne
	type_state state_s;
	type_state permutloop_s;
	logic [3:0] round_s;
	logic [319:0] IV_nonce_s;

	assign IV_nonce_s = {
	64'h00001000808C0001, //IV
	key_i[63:0],		  //K[63:0]
	key_i[127:64],	   	  //K[127:64]
	nonce_i[63:0],    	  //N[63:0]
	nonce_i[127:64]       //K[127:64]
	};

	//Signaux pour la FSM
	logic en_cpt_s;
	logic init_a_s;
	logic init_b_s;
	logic en_xor_begin_key_s;
	logic en_xor_data_s;
	logic en_xor_end_key_s;
	logic en_xor_lsb_s;
	logic input_mod_s;
	logic en_tag_s;
	logic en_cipher_s;
	logic en_reg_state_s;

	//Instance de la FSM
	fsm_moore FSM_MOORE(
		.clock_i(clock_i),
		.resetb_i(resetb_i),
		.round_i(round_s),
		.start_i(start_i),
		.data_valid_i(data_valid_i),
		.end_o(end_o),
		.end_init_o(end_init_o),
		.end_associate_o(end_associate_o),
		.cipher_valid_o(cipher_valid_o),
		.end_cipher_o(end_cipher_o),
		.en_cpt_o(en_cpt_s),
		.init_a_o(init_a_s),
		.init_b_o(init_b_s),
		.en_xor_begin_key_o(en_xor_begin_key_s),
		.en_xor_data_o(en_xor_data_s),
		.en_xor_end_key_o(en_xor_end_key_s),
		.en_xor_lsb_o(en_xor_lsb_s),
		.input_mod_o(input_mod_s),
		.en_tag_o(en_tag_s),
		.en_cipher_o(en_cipher_s),
		.en_reg_state_o(en_reg_state_s)
		
		);
		
	//Instance du compteur
	
	compteur_double CPT(
		.clock_i(clock_i),
		.resetb_i(resetb_i),
		.en_i(en_cpt_s),
		.init_a_i(init_a_s),
		.init_b_i(init_b_s),
		.cpt_o(round_s)
		);
	assign round_test = round_s;
	
	permutation_finale perm_fin (
		.state_i(IV_nonce_s),
		.mod_i(input_mod_s),
		.round_i(round_s),
		.clock_i(clock_i),
		.resetb_i(resetb_i),
		.en_i(en_reg_state_s),
		.key_i(key_i),
		.data_i(data_i),
		.en_xor_data_i(en_xor_data_s),
		.en_xor_begin_key_i(en_xor_begin_key_s),
		.en_xor_end_key_i(en_xor_end_key_s),
		.en_xor_lsb_i(en_xor_lsb_s),
		.state_o(state_s),
		.permutloop_o(permutloop_s),
		.cipher_o(cipher_o),
		.tag_o(tag_o),
		.en_tag_i(en_tag_s),
		.en_cipher_i(en_cipher_s),
		.CIPHER_o(CIPHER_s),
		.TAG_o(TAG_s)
		);
	
	assign nonce_2_s = state_s;
endmodule : ascon_init
		
		

























	

