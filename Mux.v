`timescale 1ns / 1ps


module Mux(out, ctrl, in1, in2);
    output[31:0] out;
    input [31:0] in1, in2;
    input ctrl;
    
    assign out = ctrl ? in1 : in2;
endmodule
