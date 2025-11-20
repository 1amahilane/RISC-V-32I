`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module decode_cycle(
        /*Outputs outputs outputs to the Execution cycle*/
            PCD, PCplus4D, regDest,/*immdt*/immValD,
            
           /*RD11 RD2 rs1 rs2*/ 
            RD1D, RD2D,
            
           /*6 CTRL sgnls*/ 
            regWriteD, aluSrcD, memWriteD, resultSrcD, branchD, aluOperationD,
     
       /*inputs inputs from Fetch cycle*/ 
        Instruction, PC, PCplus4,
        
        /*inputs from the result side*/
        regWriteW, Addr3, WD, clk, rst
    );
    
    output reg [31:0]  PCD, PCplus4D, RD1D, RD2D, immValD;
    output reg [4:0]   regDest;
    output reg regWriteD, aluSrcD, memWriteD, resultSrcD, branchD;
    output reg [2:0] aluOperationD;
    
    wire regWrite, aluSrc, memWrite, resultSrc, branch;
    wire [2:0] aluOperation;
    wire [1:0] immSrc;
    wire RD1, RD2, immVal;
    
    input  [31:0] Instruction, PC, PCplus4, WD;
    input  [4:0]   Addr3;
    input   regWriteW, clk, rst;
    
    //instantiation of control unit  controlUnit(/*6 CTRL Sgnls*/regWrite, immSrc, aluSrc, memWrite, resultSrc, branch, opCode,/*ALU CTRL 3bit */aluOperation, func7, func3)
    controlUnit CTRLSig(/*6 CTRL Sgnls*/regWrite, immSrc, aluSrc, memWrite, resultSrc, branch, Instruction[6:0],/*ALU CTRL 3bit */aluOperation, Instruction[31:25], Instruction[14:12]);
    
    //instantiation the immidiate genrator   immediate_gen(immVal, immSrc, instr)
    immediate_gen immediate(immVal, immSrc, Instruction);
    
    //instantiation the genral purpose regs register_file(RD1, RD2, Addr1, Addr2, WD, Addr3, Wen, clk, rst)
    register_file GPRs(RD1, RD2, Instruction[19:15], Instruction[24:20], WD, Addr3, regWriteW, clk, rst);
    
    //Transfering the data or signlas from Decode stage to exexute stage
    always@(posedge clk or negedge rst)
    begin
        if(rst == 1'b0)
        begin
            PCD        <= 32'b00;
            PCplus4D   <= 32'b00;
            RD1D       <= 32'b00;
            RD2D       <= 32'b00;
            immValD    <= 32'b00;
            
           
            regDest    <= 5'b0000;
            
            regWriteD  <= 1'b0;
            aluSrcD    <= 1'b0;
            memWriteD  <= 1'b0;
            resultSrcD <= 1'b0;
            branchD    <= 1'b0;
            
            aluOperationD <= 3'b000;     
        end
        
        else
        begin
            PCD        <= PC;
            PCplus4D   <= PCplus4;
            RD1D       <= RD1;
            RD2D       <= RD2;
            immValD    <= immVal;
            
     
            regDest    <= Instruction[11:7];
            
            regWriteD  <= regWrite;
            aluSrcD    <= aluSrc;
            memWriteD  <= memWrite;
            resultSrcD <= resultSrc;
            branchD    <= branch;
            
            aluOperationD <= aluOperation;     
        end
    end
      
endmodule
