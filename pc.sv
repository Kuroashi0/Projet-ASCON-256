//Riles Belkadi
//Module Addition Constante
//pc.sv
`timescale 1ns/1ps

module pc
    import ascon_pack ::*;
(
        input logic [3:0] round_i,
        input type_state state_i,
        output type_state add_const_o
);

assign add_const_o[0] = state_i[0];
assign add_const_o[1] = state_i[1];
assign add_const_o[2][63:8] = state_i[2][63:8];
assign add_const_o[2][7:0] = state_i[2][7:0] ^ round_constant[round_i];
assign add_const_o[3] = state_i[3];
assign add_const_o[4] = state_i[4];

endmodule : pc
