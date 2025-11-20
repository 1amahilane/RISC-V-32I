`timescale 1ns / 1ps


// DataPath of Fetch Stage
module FetchCycle(Instruction, PC, PCplus4, clk, rst, PCSrcE, PCTargetE);
    output reg [31:0] Instruction, PC, PCplus4;
    input clk, rst, PCSrcE;
    input [31:0] PCTargetE;
    
    wire [0:31] AdderOut, pcOut, muxOut, InstrOut; 
    //Program counter instantiation 
    PC program_Couter(pcOut, muxOut, clk,rst);
    
    //mux of PCTarget and plus4
    Mux mux(muxOut, PCSrcE, PCTargetE, AdderOut);
    
    //intantiation of Adder which increament the instruction pointer (PC register)
    PC_Adder adder(AdderOut, pcOut, 32'h00000004);
    
    //instantiation of memory
    InstructionMem memory(InstrOut, pcOut, rst);
    
    //in every clock cycle date or instructions transfer from fetch stage to decode stage
    always@(posedge clk or negedge rst)
    begin
        if(rst==1'b0)
         begin
             Instruction <= 32'b00;
             PC          <= 32'b00;
             PCplus4     <= 32'b00;
         end     
        else
         begin
            Instruction <= InstrOut;
            PC          <= pcOut;
            PCplus4     <= AdderOut;
         end    
    end
endmodule
