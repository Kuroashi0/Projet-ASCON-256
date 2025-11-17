`timescale 1ns / 1ps
module sbox (
input logic [4:0] sbox_i,
output logic [4:0] sbox_o 
);

always @(sbox_i) begin : SBOX
    case(sbox_i)
	5'h00: begin
	sbox_o=5'h04;
	end
	
	5'h01: begin
	sbox_o = 5'h0B;
	end

	5'h02: begin
	sbox_o = 5'h1F;
	end

	5'h03: begin
	sbox_o = 5'h14;
	end

	5'h04: begin
	sbox_o = 5'h1A;
	end

	5'h05: begin
	sbox_o = 5'h15;
	end

	5'h06: begin
	sbox_o = 5'h09;
	end


	5'h07: begin
	sbox_o = 5'h02;
	end

	5'h08: begin
	sbox_o = 5'h1B;
	end

	5'h09: begin
	sbox_o = 5'h05;
	end

	5'h0A: begin
	sbox_o = 5'h08;
	end

	5'h0B: begin
	sbox_o = 5'h12;
	end
	
	5'h0C: begin
	sbox_o = 5'h1D;
	end

	5'h0D: begin
	sbox_o = 5'h03;
	end

	5'h0E: begin
	sbox_o = 5'h06;
	end

	5'h0F: begin
	sbox_o = 5'h1C;
	end

	5'h10: begin
	sbox_o = 5'h1E;
	end

	5'h11: begin
	sbox_o = 5'h13;
	end

	5'h12: begin
	sbox_o = 5'h07;
	end

	5'h13: begin
	sbox_o = 5'h0E;
	end

	5'h14: begin
	sbox_o = 5'h00;
	end

	5'h15: begin
	sbox_o = 5'h0D;
	end

	5'h16: begin
	sbox_o = 5'h11;
	end


	5'h17: begin
	sbox_o = 5'h18;
	end

	5'h18: begin
	sbox_o = 5'h10;
	end

	5'h19: begin
	sbox_o = 5'h0C;
	end

	5'h1A: begin
	sbox_o = 5'h01;
	end

	5'h1B: begin
	sbox_o = 5'h19;
	end

	5'h1C: begin
	sbox_o = 5'h16;
	end

	5'h1D: begin
	sbox_o = 5'h0A;
	end

	5'h1E: begin
	sbox_o = 5'h0F;
	end

	5'h1F: begin
	sbox_o = 5'h17;
	end

	default: begin
	sbox_o = sbox_i;
	end
   endcase
end : SBOX
endmodule : sbox
