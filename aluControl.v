`timescale 1ns / 1ps
/////////////////////////////////////////
module aluControl(aluOperation, func7, func3, aluOp, opCode);
    output [2:0] aluOperation;
    
    input  [6:0] func7, opCode;
    input  [2:0] func3;
    input  [1:0] aluOp;
    
    assign aluOperation = (aluOp==2'b00) ? 3'b000 
                                          :(aluOp==2'b01) ?  3'b001   
                                                             :(aluOp==2'b10) ? (func3==3'b000 && {opCode[5], func7[5]}==2'b11)? 3'b001
                                                                                                                               :(func3==3'b000 && {opCode[5], func7[5]}!=2'b11)? 3'b000 
                                                                                                                                                                                :(func3==3'b010) ? 3'b101
                                                                                                                                                                                                  :(func3==3'b110) ? 3'b011
                                                                                                                                                                                                                    :(func3==3'b111) ? 3'b010
                                                                                                                                                                                                                                      :3'bx //this condition  will never come because we dont give that instruction.  if  need to extend and Add new instructions so from this position we can handle another cases 
                                                                                                                                                                                                                                                              
                                                                             :3'bx; // this condition (11) will never come because we dont give that instruction.  if  need to extend and Add new instructions so from this position we can handle another cases                         
                                                                                                                              
    
endmodule
