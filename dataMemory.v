`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module dataMemory(rDATA, Addr, wDATA, wEn, clk, rst);
    output[31:0] rDATA;
    input [31:0] wDATA, Addr;
    input wEn, clk, rst;
    
    reg [31:0] mem[1023:0]; //4KB data  memory
    
    //Write operation
    always@(posedge clk) if (wEn) mem[Addr] <= wDATA;
      
   //Read operation
   assign rDATA = rst ? mem[Addr] : 32'h00000000;  
      
    initial mem[0] <= 32'h00000000;      
    
endmodule
