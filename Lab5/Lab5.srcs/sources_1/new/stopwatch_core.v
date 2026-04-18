`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/14/2026 07:41:58 PM
// Design Name: 
// Module Name: stopwatch_core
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


module stopwatch_core(
input clk,
input reset,
input start_stop_btn,
input tick,
input [1:0] mode,
input [7:0] sw,
output reg [13:0] count

    );
reg running;
reg start_stop_prev;
wire start_stop_pulse;
reg[13:0] next_count;
reg next_running;

wire [3:0] tens_sec;
wire [3:0] ones_sec;
wire [7:0] preset_seconds;
wire [13:0] preset_value;
assign tens_sec=sw[7:4];
assign ones_sec = sw[3:0];
assign preset_seconds = (tens_sec * 8'd10) + ones_sec;
assign preset_value = preset_seconds * 14'd100;
assign start_stop_pulse = start_stop_btn & ~start_stop_prev;
always @(*) begin
next_count = count;
next_running =running;
if(tick&& running)begin
case(mode)
2'b00,2'b10: begin
    if(count< 14'd9999)begin
        next_count=count+14'd1;
        if(count == 14'd9998)begin
         next_running=1'b0;
         end
         end
     else begin
        next_count=count;
        next_running =1'b0;
        
         end
         end
      2'b01, 2'b11: begin
     if(count>14'd0) begin
        next_count = count -14'd1;
        if(count==14'd1)
            next_running =1'b0;
        end
        else begin
        next_count =count;
        next_running =1'b0;
        end
        end
        default: begin
        next_count =count;
        next_running =running;
        end  
        endcase
        end 
        end
always@(posedge clk)begin
    if(reset) begin
        start_stop_prev <=1'b0;
        running <=1'b0;
    case(mode)
        2'b00: count <=14'd0;
        2'b01: count<=14'd9999;
        2'b10: count<=preset_value;
        2'b11: count<=preset_value;
        default: count <= 14'd0;
     endcase
     end
     else begin 
     start_stop_prev<= start_stop_btn;
     if(start_stop_pulse) begin
     running<=~running;
     end
     else begin
        count <= next_count;
        running <= next_running;
        end
       end
       end
       

     
        
        
        
            
         
    
    




endmodule

