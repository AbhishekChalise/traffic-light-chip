`timescale 1ns / 1ps

module counter(

input clk,
input btn,
input rst,
output reg [1:0] count,
output green,
output yellow,
output red,
output green_b,
output yellow_b,
output red_b,
output [2:0] left

    );
    
    reg [2:0] timer;
    
    always @(posedge clk)
    begin
    
    if (rst == 1)
        begin 
            timer <= 00;
            count <= 00;
        end
        
    else if (btn == 1)
        begin
        timer <= 00;
        count <= 2;
        end
   else
     begin
       if (timer == 5 || ((count == 1 || count == 3) & timer == 2))
        begin
            timer <= 0;
        
        if (count < 3)
            begin
                count <= count + 1;
            end
        else
            begin
                count <= 0;
            end
        end
        else
            begin
                timer <= timer +1;
            end  
    end
    end
assign green = (count == 0); 
assign yellow = (count == 1);
assign red = (count == 2) || (count == 3);

assign left = (count == 1) || (count == 3) ? 2 - timer: 5 - timer;

assign red_b = (count == 0) || (count == 1) ;
assign green_b = (count == 2);
assign yellow_b = (count == 3);
    
    
endmodule
