`timescale 1ns / 1ps

//increament the pointer to point next instruction
module PC_Adder(nextPC, PC, AddVal);
    output [31:0] nextPC;
    input  [31:0] PC, AddVal;
    
    assign nextPC = PC + AddVal;
    
endmodule
