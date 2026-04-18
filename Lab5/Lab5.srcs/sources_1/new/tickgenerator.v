`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2026 07:26:09 PM
// Design Name: 
// Module Name: tickgenerator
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


module tickgenerator(
input clk,
input reset,
output reg tick_10ms


    );
 reg[19:0] count;
always @(posedge clk) begin
if(reset)
begin
count<=20'd0;
tick_10ms<=1'd0;
end
else if(count == 20'd999999)
begin
count<=20'd0;
tick_10ms<=1'd1;
end
else
begin
count <= count + 20'd1;
tick_10ms <= 1'b0;
end
end
endmodule





