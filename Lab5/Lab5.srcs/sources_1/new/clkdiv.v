`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2026 09:04:54 PM
// Design Name: 
// Module Name: clkdiv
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


module clkdiv(
   input clk,
   input reset,
   output clk_out
);

   reg [17:0] COUNT;

   assign clk_out = COUNT[17];

   always @(posedge clk) begin
       if (reset)
           COUNT <= 18'd0;
       else
           COUNT <= COUNT + 18'd1;
   end

endmodule


