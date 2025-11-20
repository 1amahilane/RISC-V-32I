`timescale 1ns / 1ps


module InstructionMem(Instr, Addr, rst);
    output [31:0] Instr;
    input  [31:0] Addr;
    input rst;
    
    reg [31:0] memory [1023:0];
    
    assign Instr = !rst ? 32'b00 : memory[Addr[31:2]];
    
    
    initial 
        $readmemh("InstrMem.hex", memory);
 /*    
     initial
     begin
        memory[0] = 32'hFFC4A303;
        memory[1] = 32'h00832383;
        memory[0] = 32'h0064A423;
        memory[1] = 32'h00B62423;
        memory[0] = 32'h0062E233;
        memory[1] = 32'h00B62423;
     end   
   */ 
endmodule
