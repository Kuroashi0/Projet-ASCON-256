//permutation_simple.sv
//Riles Belkadi
//Première version de la permutation

`timescale 1ns / 1ps

module permutation_simple
    import ascon_pack ::*;
(
    input type_state permut_i,
    input logic mod_i,
    input logic [3:0] round_i,
    input logic clock_i,
    input logic resetb_i,
    input logic en_i,
    input logic init_a_i,
    output type_state permut_o,
    type_state permutloop_s
);
type_state mux_to_pc_s;      
type_state pc_to_ps_s;       
type_state ps_to_pl_s;
type_state ps_to_regstate_s;

assign mux_to_pc_s = (mod_i==1)? permutloop_s:permut_i;
	//permutation
	pc pc0 (
	.state_i(mux_to_pc_s),
	.round_i(round_i),
	.add_const_o(pc_to_ps_s)
	);

	ps ps0 (
	.state_i(pc_to_ps_s),
	.substit_o(ps_to_pl_s)
	);

	pl pl0 (
	.state_i(ps_to_pl_s),
	.output_o(ps_to_regstate_s)
	);
	//fin permutation
	
	//Registre pour stocker la valeur
	reg_state regstate0 (
	.d_i(ps_to_regstate_s),
	.we_i(en_i),
	.clock_i(clock_i),
	.resetb_i(resetb_i),
	.q_o(permutloop_s)
	);


assign permut_o = permutloop_s;

endmodule : permutation_simple
