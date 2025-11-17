//Belkadi Riles
//Machine d'état
//fsm_moore.sv
`timescale 1 ns/ 1 ps
module fsm_init
	import ascon_pack ::*;
   (
	//entrées de la fsm
	input logic clock_i,
	input logic resetb_i,
	input logic [3:0] round_i,
	input logic start_i,
	input logic data_valid_i,
	//sorties de la fsm
	output logic end_o,
	output logic end_init_o,
	output logic end_associate_o,
	output logic cipher_valid_o,
	output logic end_cipher_o,
	//pour le compteur	
	output logic en_cpt_o,
	output logic init_a_o,
	output logic init_b_o,
	//pour la permutation
	output logic en_xor_begin_key_o,
	output logic en_xor_data_o,
	output logic en_xor_end_key_o,
	output logic en_xor_lsb_o,
	output logic input_mod_o,
	output logic en_tag_o,
	output logic en_cipher_o,
	output logic en_reg_state_o
	);
	typedef enum { 
			/*1 : Initialisation*/idle,conf_init,end_conf,init,end_init,
			/*2 : Donnée Associé*/idle_data,conf_data,end_conf_data,data,end_data,
			/*3 : Texte Clair P1*/idle_P1,conf_P1,end_conf_P1,P1,end_P1,
		    /*4 : Texte Clair P2*/idle_P2,conf_P2,end_conf_P2,P2,end_P2,
		    /*5 : Texte Clair P3 & Finalisation*/idle_final,conf_final,end_conf_final,finalisation,end_final,end_ascon} t_state;

	t_state etat_present;
	t_state etat_futur;

	//parametrage de la clock	
	
	always_ff @(posedge clock_i or negedge resetb_i) begin : seq1
		if ( resetb_i == 1'b0)
			etat_present <= idle;
		else etat_present <= etat_futur;
	end : seq1
	

	always_comb begin : etape
		case (etat_present)
	//Initialisation	
	idle :
		if (start_i == 1)
			etat_futur = conf_init;
		else 
			etat_futur = idle;
	conf_init :	
			etat_futur = end_conf;
	end_conf :
			etat_futur = init;
	init :
		if (round_i == 4'ha)
			etat_futur = end_init;	 
		else 
			etat_futur = init;
	end_init :
			etat_futur = idle_data;
	
	//Donnée associé	
	
	idle_data :
		if ( data_valid_i == 0)
			etat_futur = idle_data;
		else
			etat_futur = conf_data;
	conf_data :
			etat_futur = end_conf_data;
	end_conf_data :
			etat_futur = data;
	data :
		if (round_i == 4'ha)
			etat_futur = end_data;	 
		else 
			etat_futur = data;
	end_data :
			etat_futur = idle_P1;
	
	//Texte Clair P1

	idle_P1 :
		if ( data_valid_i == 0)
			etat_futur = idle_P1;
		else
			etat_futur = conf_P1;
	conf_P1 :
			etat_futur = end_conf_P1;
	end_conf_P1 : 
			etat_futur = P1;
	P1 :
		if (round_i == 4'ha)
			etat_futur = end_P1;	 
		else 
			etat_futur = P1;
	end_P1 :
			etat_futur = idle_P2;

	//Texte Clair P2

	idle_P2 :
		if ( data_valid_i == 0)
			etat_futur = idle_P2;
		else
			etat_futur = conf_P2;
	conf_P2 :
			etat_futur = end_conf_P2;
	end_conf_P2 : 
			etat_futur = P2;
	P2 :
		if (round_i == 4'ha)
			etat_futur = end_P2;	 
		else 
			etat_futur = P2;
	end_P2 :
			etat_futur = idle_final;

	//Texte Clair P3 et Finalisation

	idle_final :
		if ( data_valid_i == 0)
			etat_futur = idle_final;
		else
			etat_futur = conf_final;
	conf_final :
			etat_futur = end_conf_final;
	end_conf_final : 
			etat_futur = finalisation;
	finalisation :
		if (round_i == 4'ha)
			etat_futur = end_final;	 
		else 
			etat_futur = finalisation;
	end_final :
			etat_futur = end_ascon;
	
	

	default : etat_futur = idle;
   endcase
end : etape

	always_comb begin : out	 //Pour les sorties
		case (etat_present)

		//Initialisation	
	
		idle: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        conf_init: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b1;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        end_conf: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        init: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        end_init: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b1;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end

		//Donnée associé

        idle_data: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b1;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        conf_data: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b1;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        end_conf_data: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b1;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        data: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        end_data: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b1;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
		// Texte clair Phase 1

        idle_P1: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b1;
            end_cipher_o=1'b0;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        conf_P1: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b1;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        end_conf_P1: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b1;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b1;
            en_reg_state_o=1'b1;
        end
        P1: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        end_P1: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end

		// Texte Clair Phase 2
        
		idle_P2: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b1;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        conf_P2: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b1;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        end_conf_P2: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b1;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b1;
            en_reg_state_o=1'b1;
        end
        P2: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
        end_P2: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
		
		// Texte Clair Phase 3 et finalisation    
   
        idle_final: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b1;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        conf_final: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b1;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
        end_conf_final: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b1;
            en_xor_data_o=1'b1;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b1;
            en_reg_state_o=1'b1;
        end
		
        finalisation: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
		
        end_final: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b1;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b1;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b1;
            en_tag_o=1'b1;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b1;
        end
		
		end_ascon: begin
            end_o=1'b1;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end

        default: begin
            end_o=1'b0;
            cipher_valid_o=1'b0;
            end_init_o=1'b0;
            end_associate_o=1'b0;
            end_cipher_o=1'b0;
            en_cpt_o=1'b0;
            init_a_o=1'b0;
            init_b_o=1'b0;
            en_xor_begin_key_o=1'b0;
            en_xor_data_o=1'b0;
            en_xor_end_key_o=1'b0;
            en_xor_lsb_o=1'b0;
            input_mod_o=1'b0;
            en_tag_o=1'b0;
            en_cipher_o=1'b0;
            en_reg_state_o=1'b0;
        end
    endcase
end : out
endmodule : fsm_init
