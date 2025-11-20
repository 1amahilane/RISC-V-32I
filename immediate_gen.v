`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module immediate_gen(immVal, immSrc, instr);
    output [31:0] immVal;
    input  [1:0]  immSrc;
    input  [31:0] instr;
    
    assign immVal = (immSrc==2'b00) ? {{20{instr[31]}}, instr[31:20]}
                                     :(immSrc==2'b01) ? {{20{instr[31]}}, instr[31:25], instr[11:7]}
                                                       :32'h00000000;
endmodule
