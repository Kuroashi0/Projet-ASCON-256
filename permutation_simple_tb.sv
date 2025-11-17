//Realisation du test bench la permutation simple
//Belkadi Riles
//permutation_simple_tb.sv
`timescale 1ns / 1ps

module permutation_simple_tb;

    import ascon_pack::*;  

    logic clock_i;
    logic resetb_i;
    logic en_i;
    logic mod_i;
    logic [3:0] round_i;
    logic init_a_i;
    type_state permut_i;
    type_state permut_o;
    type_state permutloop_s;

    // Instanciation du module
    permutation_simple DUT (
        .permut_i(permut_i),
        .mod_i(mod_i),
        .round_i(round_i),
        .clock_i(clock_i),
        .resetb_i(resetb_i),
        .en_i(en_i),
        .permut_o(permut_o),
        .permutloop_s(permutloop_s)
    );

    // Horloge simple
    initial begin
	clock_i = 0;
    	forever #10 clock_i = ~clock_i;
	end

    initial begin
        mod_i = 0;
        round_i = 4'd0;
        en_i = 1;
        resetb_i = 0;

        permut_i[0] = 64'h00001000808C0001;
        permut_i[1] = 64'h6CB10AD9CA912F80;
        permut_i[2] = 64'h691AED630E81901F;
        permut_i[3] = 64'h0C4C36A20853217C;
        permut_i[4] = 64'h46487B3E06D9D7A8;

        #10 resetb_i = 1;  // fin du reset
	
	#10 mod_i = 1; 
	for (int i = 1 ; i <= 12 ; i++) begin
	round_i = i ;
	#20;
	end
	
        
    end

endmodule 


