`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module executeCycle(
        /*Outputs outputs outputs to the Memory cycle*/
         PCplus4E, resultAlu, writeDataE, pcTargetE, regDestE,
            
 
        /*3 control signals */
        regWriteE, memWriteE, resultSrcE, pcSrcE,
     
       /*inputs inputs from decode  cycle*/ 
        PCD, PCplus4D, regDest,/*immdt*/immValD,
        
        /*6 CTRL sgnls*/ 
            regWriteD, aluSrcD, memWriteD, resultSrcD, branchD, aluOperationD,
            
           /*RD1 data of [rs1] ,  RD2 = mregs[rs2]*/ 
            RD1D, RD2D,    
            clk, rst
    );
    
    output reg regWriteE, memWriteE, resultSrcE;
    output     pcSrcE;
    output reg [31:0] PCplus4E, resultAlu, writeDataE;
    output     [31:0] pcTargetE;
    output reg [4:0] regDestE;
    
    input [31:0] PCD, PCplus4D, immValD, RD1D, RD2D;
    input [4:0] regDest;
    input regWriteD, aluSrcD, memWriteD, resultSrcD, branchD;
    input [2:0] aluOperationD;
    input clk, rst;
    
     
    
    wire [31:0] result, srcB;
    wire carry, overflow, zero, negative;
    
    
    //instantiation of ALU alu(result, carry, overflow, zero, negative, srcA, srcB, aluControl)
    alu ALU(result, carry, overflow, zero, negative, RD1D, srcB, aluOperationD);
    
    //ALU source mux instantiation Mux(out, ctrl, ctrl1:in1, ctrl0:in2)
    Mux aluSrcSelect(srcB, aluSrcD, immValD, RD2D);
    
    //instantiation pc Adder that genrate branch Address that is called pcTarget
    PC_Adder branchAddr(pcTargetE, PCD, immValD);
    
    
    
    ////Transfering the data or signlas from Execute stage to Memory stage
    always@(posedge clk or negedge rst)
    if(rst==1'b0)
       begin
           regWriteE  <= 1'b0;
           memWriteE  <= 1'b0;
           resultSrcE <= 1'b0; 
           
           PCplus4E   <= 32'b00;
           resultAlu  <= 32'b00;
           writeDataE <= 32'b00;
           
           regDestE   <= 5'b00000;
       end
    else   
       begin
           regWriteE  <= regWriteD;
           memWriteE  <= memWriteD;
           resultSrcE <= resultSrcD; 
           
           PCplus4E   <= PCplus4D;
           resultAlu  <= result;
           writeDataE <= RD2D;
           
           regDestE   <= regDest;
       end
       
     // Outputs pcTarget and branch
     assign pcSrcE = zero & branchD;
endmodule
