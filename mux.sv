//Realisation du Multiplexeur
//Belkadi Riles
//mux.sv
`timescale 1ns/1ps
module mux

import ascon_pack::*;
(
 input type_state stat_i,
 input type_state stat_ii,
 output type_state stat_o,
 input logic mode_i
);
assign stat_o = (mode_i) ? stat_i : stat_ii; //ecriture ternaire pour le multiplexeur
endmodule : mux


