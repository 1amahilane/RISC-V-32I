`timescale 1ns / 1ps


module PC(nextInstr, currInstrPlus4, clk,rst);
    output reg [31:0] nextInstr;
    input      [31:0] currInstrPlus4;
    input clk, rst;
    
    always@(posedge clk or negedge rst)
    begin
        if(rst==1'b0)
             nextInstr <= 32'b00;
        else nextInstr <= currInstrPlus4 ;
    end
endmodule
