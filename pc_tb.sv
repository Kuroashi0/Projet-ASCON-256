//Test Bench de l'addition constante
//pc_tb.sv
//Riles Belkadi

`timescale 1ns/1ps

module pc_tb
    import ascon_pack ::*;

(
);

logic [3:0] round_s;
type_state state_s;
type_state add_const_s;

pc DUT (
    .round_i(round_s),
    .state_i(state_s),
    .add_const_o(add_const_s)
);

initial begin
    state_s[0] = 64'h00001000808C0001;
    state_s[1] = 64'h6CB10AD9CA912F80;
    state_s[2] = 64'h691AED630E81901F;
    state_s[3] = 64'h0C4C36A20853217C;
    state_s[4] = 64'h46487B3E06D9D7A8;
    round_s = 4'h0;
    

end
endmodule : pc_tb
