`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module alu(result, carry, overflow, zero, negative, srcA, srcB, aluControl);
    output [31:0] result;
    output carry, overflow, zero, negative;
    input  [31:0]  srcA, srcB;
    input  [2:0] aluControl; 
    
    wire [31:0] sum; wire Cout;
    
    assign sum    = (aluControl[0]==1'b0) ? srcA + srcB : srcA + ((~srcB)+1); 
    
    assign {Cout,result} = (aluControl[2:1] == 2'b00) ? sum
                                               :(aluControl == 3'b010) ? srcA & srcB 
                                                                       :(aluControl == 3'b011) ? srcA | srcB 
                                                                                               :(aluControl == 3'b101)?{{32{1'b0}},sum[31]}: {33{1'b0}};
    
    assign overflow = ((srcA[31]^sum[31]) & ~(aluControl[0]^srcA[31] ^ srcB[31]) & (~aluControl[1]));                                                                                                                                     
    assign carry    = ~aluControl[1] & Cout;
    assign negative = result[31];
    assign zero     = !(|result);
endmodule
