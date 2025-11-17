//Belkadi Riles
//Test Bench du module ps

`timescale 1ns/1ps

module ps_tb
    import ascon_pack ::*;

(
);

type_state state_s;
type_state substit_s;

ps DUT (
    .state_i(state_s),
    .substit_o(substit_s)
);

initial begin
    state_s[0] = 64'h00001000808c0001;
    state_s[1] = 64'h6cb10ad9ca912f80;
    state_s[2] = 64'h691aed630e8190ef;
    state_s[3] = 64'h0c4c36a20853217c;
    state_s[4] = 64'h46487b3e06d9d7a8;
end
endmodule : ps_tb
