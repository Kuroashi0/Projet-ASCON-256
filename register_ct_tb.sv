//Realisation du TB Xor End
//Belkadi Riles
//xor_end_tb.sv
`timescale 1ns/1ps
module register_ct_tb
 import ascon_pack ::*;
	(
	);
	logic                   clock_i;
    logic                   resetb_i;
    logic                   en_i;
    logic [127 : 0] data_i;
    logic [127 : 0] data_o;
		regstate_ct DUT(
		.clock_i(clock_i),
		.resetb_i(resetb_i),
		.en_i(en_i),
		.data_i(data_i),
		.data_o(data_o)
		);
initial begin
	clock_i = 0;
    	forever #10 clock_i = ~clock_i;
	end

initial begin
en_i = 1;
resetb_i=0;
data_i='0;
end
endmodule
