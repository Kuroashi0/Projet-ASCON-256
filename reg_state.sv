//Realisation du registre
//Belkadi Riles
//reg_state.sv
`timescale 1ns / 1ps
module reg_state 
  import ascon_pack::*;
  (
input type_state d_i,
input logic clock_i,
input logic resetb_i,
input we_i,
output type_state q_o
);
//sequential process
always_ff @(posedge clock_i or negedge resetb_i)
begin : seq_0
	if (resetb_i == 1'b0)
//nonblocking assignment
	q_o <= {'0,'0,'0,'0,'0};
	else if (we_i == 1)
	  q_o <= d_i;
end : seq_0
endmodule : reg_state
