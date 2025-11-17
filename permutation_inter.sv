//permutation_inter.sv
//Riles Belkadi
//Première version de la permutation

`timescale 1ns / 1ps

module permutation_inter
    import ascon_pack ::*;
   (
    // entrées de la permutation
    input type_state permut_i,
    input logic mod_i,
    input logic [3:0] round_i,
    input logic clock_i,
    input logic resetb_i,
    input logic en_i,
    //entrées xor begin
    input logic [127:0] key_int,
    input logic [127:0] data_int,
    input logic en_xor_data_inter,
    input logic en_xor_begin_key_inter,
    //entrées xor end
    input logic [127:0] key_inte,
    input logic en_xor_lsb_ie,
    input logic en_xor_end_key_ie,
    //sortie
    output type_state permut_o,type_state permutloop_s,
    //test
    output type_state test1, type_state test2,type_state test3
   );

//connexion intermédiaire
type_state mux_to_xor_s;
type_state xor_to_pc_s;      
type_state pc_to_ps_s;       
type_state ps_to_pl_s;
type_state pl_to_xor_end_s;
type_state xor_end_to_regstate_s;


assign mux_to_xor_s = (mod_i==1)? permutloop_s:permut_i;
	
	//xor begin
	xor_begin xordeb (
	.state_ib(mux_to_xor_s),
	.en_xor_data_i(en_xor_data_inter),
	.en_xor_begin_key_i(en_xor_begin_key_inter),
	.data_ib(data_int),
	.key_ib(key_int),
	.state_ob(xor_to_pc_s)
	);
	//fin xor begin
	assign test1 = xor_to_pc_s;
	//permutation simple
	pc pc_inter (
	.state_i(xor_to_pc_s),
	.round_i(round_i),
	.add_const_o(pc_to_ps_s)
	);
	

	ps ps_inter (
	.state_i(pc_to_ps_s),
	.substit_o(ps_to_pl_s)
	);
	
	pl pl_inter (
	.state_i(ps_to_pl_s),
	.output_o(pl_to_xor_end_s)
	);
	//fin perm simple
	
	
	//xor end
	xor_end xorend(
	.state_ie(pl_to_xor_end_s),
	.key_ie(key_inte),
	.en_xor_lsb_i(en_xor_lsb_ie),
	.en_xor_end_key_i(en_xor_end_key_ie),
	.state_oe(xor_end_to_regstate_s)
	);
	//fin xor end
	assign test2 = xor_end_to_regstate_s;

	reg_state regstate (
	.d_i(xor_end_to_regstate_s),
	.we_i(en_i),
	.clock_i(clock_i),
	.resetb_i(resetb_i),
	.q_o(permutloop_s)
	);
	assign test3 = permutloop_s;

assign permut_o = permutloop_s;

endmodule : permutation_inter


