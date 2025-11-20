`timescale 1ns / 1ps

module controlSignals(regWrite, immSrc, aluSrc, memWrite, resultSrc, branch, aluOp, opCode);
    output regWrite, aluSrc, memWrite, resultSrc, branch;
    output [1:0] immSrc, aluOp;
    
    input [6:0] opCode;
    
    assign regWrite = (opCode==7'b0000011 | opCode == 7'b0110011 | opCode == 7'b0010011)? 1'b1 : 1'b0;
    
    assign immSrc   = (opCode == 7'b0100011) ? 2'b01 :  (opCode == 7'b1100011) ? 2'b10 : 2'b00 ;
    
    assign aluSrc   = (opCode == 7'b0000011 | opCode == 7'b0100011 | opCode == 7'b0010011) ? 1'b1 : 1'b0;
    
    assign memWrite = (opCode == 7'b0100011) ? 1'b1 :
                                           1'b0 ;
    assign resultSrc = (opCode == 7'b0000011) ? 1'b1 : 1'b0 ;
    
    assign branch = (opCode == 7'b1100011) ? 1'b1 : 1'b0 ;
    
    assign aluOp = (opCode == 7'b0110011) ? 2'b10 :(opCode == 7'b1100011) ? 2'b01 : 2'b00 ;
endmodule
