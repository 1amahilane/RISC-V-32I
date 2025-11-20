`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module memoryCycle(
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
    
    output reg [31:0] PCplus4M, resultAluM, ReadDATA;
    output reg [4:0]  regDestM;
    output reg regWriteM, resultSrcM;
    
    input      [31:0] PCplus4E, resultAlu, writeDataE;
    input      [4:0]  regDestE;
    input             regWriteE, memWriteE, resultSrcE, clk, rst;

    wire       [31:0] rDATA;
    
    //dataMemory(rDATA, Addr, wDATA, wEn, clk, rst)
    dataMemory Memmory(rDATA, resultAlu, writeDataE, memWriteE, clk, rst);
    
    //register logic to transfer dat from memory stage to write back stage
    always@(posedge clk or negedge rst)
    begin
        if(rst==1'b0)
         begin
             PCplus4M    <= 32'h00000000;
             resultAluM  <= 32'h00000000;
             ReadDATA    <= 32'h00000000;
             
             regDestM    <= 5'b00000;
             
             regWriteM   <= 1'b0;
             resultSrcM  <= 1'b0;
        end 
        else
        begin
             PCplus4M    <= PCplus4E;
             resultAluM  <= resultAlu;
             ReadDATA    <= rDATA;
             
             regDestM    <= regDestE;
             
             regWriteM   <= regWriteE;
             resultSrcM  <= resultSrcE;
        end  
     end
endmodule
