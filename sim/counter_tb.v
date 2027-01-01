`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 09:53:19 PM
// Design Name: 
// Module Name: counter_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module counter_tb(

    );
    
    reg clk = 0;
    reg btn = 0;
    reg rst = 0;
    
    always #5 clk = ~clk;
    
    counter c1 (.clk(clk), .btn(btn), .rst(rst));
    
    initial
    begin
           rst = 1;
        #12 rst = 0;
        
        #22 btn = 1;    // press at 22 ns
        #10 btn = 0; 
        
        #40 rst = 1;
        #12 rst = 0;   // let go at 32 ns
    end
    
endmodule
