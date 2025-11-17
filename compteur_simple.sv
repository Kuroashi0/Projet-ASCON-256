//compteur_simple.sv
//Riles Belkadi
//Version du compteur

`timescale 1ns / 1ps
module compteur_simple_init import ascon_pack::*;
   (
    input logic 	clock_ip,
    input logic 	resetb_ip,
    input logic 	en_ip,
    input logic 	init_a_ip,
    output logic [3 : 0] cpt_op      
    ) ;

   logic [3:0] cpt_s;
   
   always_ff @(posedge clock_ip or negedge resetb_ip)
     begin
	if (resetb_ip == 1'b0) begin
	   cpt_s <= 0;
	end
	else begin 
	   if (en_ip == 1'b1) 
	     begin
		if (init_a_ip==1'b1) begin
		   cpt_s<=0;
		end 
		else cpt_s <= cpt_s+1;
	     end
	end
     end

   assign cpt_op = cpt_s;
   
endmodule: compteur_simple_init
