//permutation_finale.sv
//Riles Belkadi
//Code de la permutation finale 

`timescale 1ns / 1ps

module permutation_finale
    import ascon_pack ::*;
   (
    // entrées de la permutation
    input type_state state_i,
    input logic mod_i,
    input logic [3:0] round_i,
    input logic clock_i,
    input logic resetb_i,
    input logic en_i,
    input logic [127:0] key_i,
	
	//entrées xor begin
    
	input logic [127:0] data_i,
    input logic en_xor_data_i,
    input logic en_xor_begin_key_i,

    //entrées xor end
    input logic en_xor_lsb_i,
    input logic en_xor_end_key_i,

    //sortie
    output type_state state_o,type_state permutloop_o,

    //registre cipher & tag

    output logic [127:0] cipher_o,
    output logic [127:0] tag_o,
	input logic en_tag_i,
	input logic en_cipher_i,
	output logic [127:0] CIPHER_o,
	output logic [127:0] TAG_o

    
   );

//connexion intermédiaire
type_state mux_to_xor_s;
type_state xor_to_pc_s;      
type_state pc_to_ps_s;       
type_state ps_to_pl_s;
type_state pl_to_xor_end_s;
type_state xor_end_to_regstate_s;
logic [127:0] xor_begin_to_cipher_s;
logic [127:0] xor_end_to_tag_s;
logic [127:0] key_begin_s;
logic [127:0] key_end_s;

assign key_begin_s = key_i;
assign key_end_s = key_i;

assign mux_to_xor_s = (mod_i==1)? permutloop_o:state_i;
	
	//xor begin
	xor_begin xordeb (
	.state_i(mux_to_xor_s),
	.en_xor_data_i(en_xor_data_i),
	.en_xor_begin_key_i(en_xor_begin_key_i),
	.data_i(data_i),
	.key_i(key_begin_s),
	.state_o(xor_to_pc_s)
	);
	//fin xor begin

	assign xor_begin_to_cipher_s ={xor_to_pc_s[1],xor_to_pc_s[0]};
		
	//registre cipher
	regstate_cipher cipher (
	.clock_i(clock_i),
	.resetb_i(resetb_i),
	.en_i(en_cipher_i),
	.data_i(xor_begin_to_cipher_s),
	.data_o(cipher_o)
	);

	assign CIPHER_o = cipher_o;
	//fin registre cipher

	

	//permutation simple
	
	pc pc_finale (
	.state_i(xor_to_pc_s),
	.round_i(round_i),
	.add_const_o(pc_to_ps_s)
	);
	
	ps ps_finale (
	.state_i(pc_to_ps_s),
	.substit_o(ps_to_pl_s)
	);
	
	pl pl_finale (
	.state_i(ps_to_pl_s),
	.output_o(pl_to_xor_end_s)
	);
	//fin perm simple
	
	
	//xor end
	xor_end xorend(
	.state_i(pl_to_xor_end_s),
	.key_i(key_end_s),
	.en_xor_lsb_i(en_xor_lsb_i),
	.en_xor_end_key_i(en_xor_end_key_i),
	.state_o(xor_end_to_regstate_s)
	);
	//fin xor end

	assign xor_end_to_tag_s ={xor_end_to_regstate_s[4],xor_end_to_regstate_s[3]};
	
	//registre tag
	regstate_tag tag(
	.clock_i(clock_i),
	.resetb_i(resetb_i),
	.en_i(en_tag_i),
	.data_i(xor_end_to_tag_s),
	.data_o(tag_o)
	);
	assign TAG_o = tag_o;

	
	reg_state regstate (
	.d_i(xor_end_to_regstate_s),
	.we_i(en_i),
	.clock_i(clock_i),
	.resetb_i(resetb_i),
	.q_o(permutloop_o)
	);
	

assign state_o = permutloop_o;

endmodule : permutation_finale


