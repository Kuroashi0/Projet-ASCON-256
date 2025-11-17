//Realisation du test bench la permutation intermediaire
//Belkadi Riles
//permutation_inter_tb.sv
`timescale 1ns / 1ps
module permutation_inter_tb;
	import ascon_pack::*;
	//entre
	type_state permut_i;
	//permutation simple
	logic mod_tb;
	logic [3:0] round_tb;
	logic clock_tb;
	logic reset_tb;
	logic en_tb;
	// begin
	logic [127:0] key_tb;
	logic [127:0] data_tb;
	logic en_xor_data_tb;
	logic en_xor_begin_key_tb;
	// end
	logic [127:0] key_tb_d;
	logic en_xor_lsb_tb;
	logic en_xor_end_key_tb;
	//sortie
	type_state permut_tb;
	type_state permutloop_tb;
	//test 
	type_state test1_tb;
	type_state test2_tb;
	type_state test3_tb;

	permutation_inter DUT (
		.permut_i(permut_i),
		.mod_i(mod_tb),
		.round_i(round_tb),
		.clock_i(clock_tb),
		.resetb_i(reset_tb),
		.en_i(en_tb),
		.key_int(key_tb),
		.data_int(data_tb),
		.en_xor_data_inter(en_xor_data_tb),
		.en_xor_begin_key_inter(en_xor_begin_key_tb),
		.key_inte(key_tb_d),
		.en_xor_lsb_ie(en_xor_lsb_tb),
		.en_xor_end_key_ie(en_xor_end_key_tb),
		.permut_o(permut_tb),
		.permutloop_s(permutloop_tb),
		.test1(test1_tb),
		.test2(test2_tb),
		.test3(test3_tb)
	);

// Horloge simple
    initial begin
	clock_tb = 0;
    	forever #10 clock_tb = ~clock_tb;
	end
    initial begin
        mod_tb = 0;
        round_tb = 4'd0;
        en_tb = 1;
        reset_tb = 0;
	key_tb='0;
	data_tb='0;
	en_xor_data_tb = 0;
	en_xor_begin_key_tb=0;
	key_tb_d='0;
	en_xor_lsb_tb=0;
	en_xor_end_key_tb=0;
        permut_i[0] = 64'h00001000808C0001;
        permut_i[1] = 64'h6CB10AD9CA912F80;
        permut_i[2] = 64'h691AED630E81901F;
        permut_i[3] = 64'h0C4C36A20853217C;
        permut_i[4] = 64'h46487B3E06D9D7A8;
	
        #10 reset_tb = 1;  // fin du reset
	
	#10 mod_tb = 1; 
	for (int i = 1 ; i < 12 ; i++) begin
	round_tb = i ;
	
		if (round_tb == 11) begin
			key_tb_d = 128'h691AED630E81901F6CB10AD9CA912F80;
			en_xor_end_key_tb = 1;
		end
	#20;
	end
    end

endmodule 
		
		

