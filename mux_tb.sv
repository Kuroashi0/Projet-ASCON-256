//Realisation du Multiplexeur
//Belkadi Riles
//mux_tb.sv
`timescale 1ns/1ps

module mux_tb
    import ascon_pack ::*;

(
);
type_state sta_tb;
type_state sub_tb;
type_state sta_tb_i;
logic mode;

mux DUT (
 .stat_i(sta_tb),
 .stat_ii(sta_tb_i),
 .stat_o(sub_tb),
 .mode_i(mode)
);
initial begin
 sta_tb[0] = 64'h00001000808c0001;
 sta_tb[1] = 64'h6cb10ad9ca912f80;
 sta_tb[2] = 64'h691aed630e8190ef;
 sta_tb[3] = 64'h0c4c36a20853217c;
 sta_tb[4] = 64'h46487b3e06d9d7a8;
 
 sta_tb_i[0] = '0;
 sta_tb_i[1] = '0;
 sta_tb_i[2] = '0;
 sta_tb_i[3] = '0;
 sta_tb_i[4] = '0;

mode= 1'b1;
end
endmodule : mux_tb
