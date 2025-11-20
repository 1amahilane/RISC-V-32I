`timescale 1ns / 1ps

module fetchTB();
    wire [31:0] Instruction, PC, PCplus4;
    reg  clk, rst,  PCSrc;
    reg [31:0] PCSrcTarget;
    
    FetchCycle fetchingDUT(Instruction, PC, PCplus4, clk, rst, PCSrc, PCSrcTarget);
    
    
    always #5 clk <=  ~clk;
        
    initial
     begin
        #1 clk            = 1'b1;
                #1 PCSrc       =  1'b0;  

        #1 rst            =  1'b0;
        #2 rst            =  1'b1;
        //#1 PCSrcTarget    = 32'hffffffff;
        #60 $finish;
     end    
endmodule
