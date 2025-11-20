`timescale 1ns / 1ps
//DataPath of RISCV core

module RISCVcore(clk, rst);
    input clk, rst;
    
    /*Fetch*/  wire [31:0] PCTargetE, Instruction, PC, PCplus4; wire PCSrcE;
    /*Decode*/ /*ip*/ wire [31:0] RESULT; wire regWriteM; wire[4:0]regDestM; /*op*/ wire[31:0] PCD, PCplus4D, immValD, RD1D, RD2D; wire[4:0]regDest; wire[2:0]aluOperationD; wire regWriteD, aluSrcD, memWriteD, resultSrcD, branchD;
    /*Exexute OPs*/ wire[31:0] PCplus4E, resultAlu, writeDataE, pcTargetE; wire[4:0] regDestE; wire regWriteE, memWriteE, resultSrcE;
    /*Memory OPs*/ wire[31:0] PCplus4M, resultAluM, ReadDATA; wire resultSrcM;
    //Fetch Stage
    FetchCycle(Instruction, PC, PCplus4, clk, rst, PCSrcE, PCTargetE);
    
    //decode stage
    decode_cycle(
        /*Outputs outputs outputs to the Execution cycle*/
            PCD, PCplus4D, regDest,/*immdt*/immValD,
            
           /*RD11 RD2 rs1 rs2*/ 
            RD1D, RD2D,
            
           /*6 CTRL sgnls*/ 
            regWriteD, aluSrcD, memWriteD, resultSrcD, branchD, aluOperationD,
     
       /*inputs inputs from Fetch cycle*/ 
        Instruction, PC, PCplus4,
        
        /*inputs from the result side*/
        regWriteM, regDestM, RESULT, clk, rst
    );
   
    //Execute Stage
    executeCycle(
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
    
    //Memory Stage
     memoryCycle(
        /*outputs outputs from memory cycle to writeBack cycle*/
        PCplus4M, resultAluM, regDestM, ReadDATA, 
        
        /*2 control signals */
        regWriteM, resultSrcM,
    
       /*inputs from the execution cycle*/
         PCplus4E, resultAlu, writeDataE,  regDestE,
            
        /*3 control signals */
        regWriteE, memWriteE, resultSrcE,
        clk, rst
    );
   
    //WriteBack Stage
    writeBackCycle(
    /*Only one output is RESULT*/
     RESULT,
    
   /*iputs came from mempory stage */ 
    PCplus4M, resultAluM, ReadDATA, 
        
        /*2 control signals */
        resultSrcM, clk, rst
    );
    
    
endmodule
