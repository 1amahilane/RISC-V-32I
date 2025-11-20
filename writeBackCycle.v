`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module writeBackCycle(
    /*Only one output is RESULT*/
     RESULT,
    
   /*iputs came from mempory stage */ 
    PCplus4M, resultAluM, ReadDATA, 
        
        /*2 control signals */
        resultSrcM, clk, rst
    );
    
    output [31:0] RESULT;
    input  [31:0] PCplus4M, resultAluM, ReadDATA;
    input  resultSrcM, clk, rst;
    
    
    Mux resultSelect(RESULT, resultSrcM, ReadDATA, resultAluM);
endmodule
