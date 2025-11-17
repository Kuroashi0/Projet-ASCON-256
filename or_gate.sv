`timescale 1ns / 1ps
module or_gate (
input logic a_i,
input logic b_i,
output logic s_o
);
assign s_o = (a_i | b_i);
endmodule : or_gate
