`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module controlUnit(/*6 CTRL Sgnls*/regWrite, immSrc, aluSrc, memWrite, resultSrc, branch, opCode,/*ALU CTRL 3bit */aluOperation, func7, func3);
    output regWrite, aluSrc, memWrite, resultSrc, branch;
    output  [1:0] immSrc;
    output  [2:0] aluOperation;
    input  [2:0] func3;
    input  [6:0] func7, opCode;
    
    wire   [1:0] aluOp;
    
    
    //Control signal decoder or cntrl singal genrator
    controlSignals CTRL(regWrite, immSrc, aluSrc, memWrite, resultSrc, branch, aluOp, opCode);
    
    //Alu control signal genrator that tells what operation to be performed by ALU
    aluControl aluCTRL(aluOperation, func7, func3, aluOp, opCode);
endmodule
