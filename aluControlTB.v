`timescale 1ns / 1ps

module aluControlTB();
 wire [2:0] aluOperation;
 reg  [6:0] func7, opCode;
 reg  [2:0] func3;
 reg  [1:0] aluOp;

 aluControl AlUCtrl(aluOperation, func7, func3, aluOp, opCode);
 
 initial 
   begin
       #1 aluOp = 2'b00; //add
       #5 aluOp = 2'b01; //sub
       #5 aluOp = 2'b10; 
       
       #5 func3 = 3'b010; 
       #5  func3 = 3'b110;
       #5 func3 = 3'b111;
       
       #5 func3 = 3'b000;
       #5 func7[5] = 1; 
       #1 opCode[5] = 1;
       
       #5 func7[5]  = 0;
       #60 $finish;
       
   end

endmodule
