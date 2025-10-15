`timescale 1ns / 1ps

module ALU #( 
    parameter NB_DATA = 8, NB_OPCODE = 6
)(
    input wire signed [NB_DATA-1:0] i_op_A,
    input wire signed [NB_DATA-1:0] i_op_B, 
    input wire [NB_OPCODE-1:0] i_opcode,
  	output wire signed [NB_DATA-1:0] o_result,
    output wire o_carry,
    output wire o_zero
);

localparam  ADD = 6'b100000;
localparam  SUB = 6'b100010;
localparam  AND = 6'b100100;
localparam  OR  = 6'b100101;
localparam  XOR = 6'b100110;
localparam  SRA = 6'b000011;
localparam  SRL = 6'b000010;
localparam  NOR = 6'b100111;

reg signed [NB_DATA : 0] result;
assign o_result = result;
assign o_zero = ~| result;
assign o_carry = result [NB_DATA];

always @(*)
begin
    case (i_opcode)
        ADD : result = {1'b0,i_op_A} + {1'b0,i_op_B};   
        SUB : result = i_op_A - i_op_B;    
      	AND : result = i_op_A & i_op_B;    
        OR  : result = i_op_A | i_op_B;    
        XOR : result = i_op_A ^ i_op_B;   
        SRA : result = i_op_A >>> i_op_B;  
        SRL : result = i_op_A >> i_op_B;   
        NOR : result = ~(i_op_A | i_op_B); 
    default: result = {NB_DATA {1'b0}};
    endcase

    
end
endmodule