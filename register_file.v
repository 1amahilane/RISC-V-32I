`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module register_file(RD1, RD2, Addr1, Addr2, WD, Addr3, Wen, clk, rst);
    output [31:0] RD1, RD2;
    input  [31:0] WD;
    input  [4:0] Addr1, Addr2, Addr3;
    input  Wen, clk, rst;
    
    reg [31:0] registers[31:0];
    
    always@(posedge clk)
        if(Wen && (Addr3 != 5'b00000))
            registers[Addr3] <= WD;
            
     assign RD1 = (rst==0) ? 32'b00 : registers[Addr1];
     assign RD2 = (rst==0) ? 32'b00 : registers[Addr2];    
     
     initial
        registers[0] <= 32'b00;
            
endmodule
