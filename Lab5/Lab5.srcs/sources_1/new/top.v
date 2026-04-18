`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2026 09:08:57 PM
// Design Name: 
// Module Name: top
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


module top(
   input clk,
   input reset_btn,
   input start_stop_btn,
   input [1:0] mode,
   input [7:0] sw,
   output [3:0] an,
   output [6:0] seg,
   output dp
);

   wire tick_10ms;
   wire slow_clk;
   wire [13:0] count;

   wire [3:0] sec_tens;
   wire [3:0] sec_ones;
   wire [3:0] hun_tens;
   wire [3:0] hun_ones;

   wire [6:0] s0;
   wire [6:0] s1;
   wire [6:0] s2;
   wire [6:0] s3;
    

   tickgenerator TG (
       .clk(clk),
       .reset(reset_btn),
       .tick_10ms(tick_10ms)
   );

   clkdiv SCAN_DIV (
       .clk(clk),
       .reset(reset_btn),
       .clk_out(slow_clk)
   );

   stopwatch_core CORE (
       .clk(clk),
       .reset(reset_btn),
       .start_stop_btn(start_stop_btn),
       .tick(tick_10ms),
       .mode(mode),
       .sw(sw),
       .count(count)
   );

   // count = SShh
   // count = SShh
   assign sec_tens = count / 14'd1000;
   assign sec_ones = (count / 14'd100) % 10;
   assign hun_tens = (count / 14'd10) % 10;
   assign hun_ones = count % 10;

hexto7segment H0 (.x(hun_ones), .r(s0));
hexto7segment H1 (.x(hun_tens), .r(s1));
hexto7segment H2 (.x(sec_ones), .r(s2));
hexto7segment H3 (.x(sec_tens), .r(s3));

   time_mux_state_machine MUX (
       .clk(slow_clk),
       .reset(reset_btn),
       .in0(s0),
       .in1(s1),
       .in2(s2),
       .in3(s3),
       .an(an),
       .sseg(seg),
       .dp(dp)
   );

endmodule
