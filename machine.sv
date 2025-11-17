`timescale 1ns/1ps
module fsm_moore (
input logic e_i, clock_i, resetb_i,
output logic s_o
);
// enumerate type declaration
typedef enum {state0, state1, state2} state_t;
// internal variable to model the FSM
state_t current_state, next_state;

always_ff @(posedge clock_i or negedge resetb_i)
begin : seq_0
if (resetb_i == 1'b0)
//nonblocking assignment
current_state <= state0;
else current_state <= next_state;
end : seq_0


always_comb begin : comb_0
case (current_state)
state0:
if (e_i == 1'b0) next_state = state0;
else next_state = state1;
state1:
if (e_i == 1'b1) next_state = state1;
else next_state = state2;
state2:
if (e_i == 1'b1) next_state = state1;
else next_state = state0;
default: next_state = state0;
endcase // case (current_state)
end : comb_0

always_comb begin : comb_1
case (current_state)
state0: s_o = 1'b0;

state1: s_o = 1'b0;

state2: s_o = 1'b1;
default: s_o = 1'b0;
endcase 
end : comb_1
endmodule : fsm_moore
