`timescale 1ns / 1ps
module fsm_moore_tb(
);
bit clock_s,resetb_s,e_s,s_s;

fsm_moore DUT(
.clock_i(clock_s),
.resetb_i(resetb_s),
.e_i(e_s),
.s_o(s_s)
);

initial begin
clock_s = 1'b0;
forever #5 clock_s = ~clock_s;
end
initial begin
resetb_s = 1'b0;
s_s = 1'b0;



