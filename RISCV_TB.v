`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module RISCV_TB();
  reg clk, rst;
    
   RISCVcore DUT(clk, rst);
   
   always 
   #60 clk <= ~clk; 
   
   initial
   begin
    #1rst <= 1'b1;
    #1rst <= 1'b0;
    #1rst <= 1'b1;
    
    #360 $finish;
   end
endmodule
