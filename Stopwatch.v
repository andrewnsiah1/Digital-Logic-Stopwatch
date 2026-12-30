`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/17/2026 03:55:34 PM
// Design Name: 
// Module Name: Stopwatch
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
module Stopwatch(
input wire CLK,
input wire SLOWCLK,
input wire RESET,
input wire START_STOP,
input wire [1:0] mode,
input wire [15:8] counterload,
output reg [15:0] counter
    );
reg [15:0] counternext;
reg pause_resume = 1'b0;
reg START_STOP_PREV = 1'b0;
wire START_STOP_EDGE;



always @(*)begin
    counternext = counter;
    if (pause_resume && (counter < 16'b1001100110011001) && ((mode == 2'b00) || (mode == 2'b10))) begin
       
        if (counter[3:0] < 4'b1001) begin            
            counternext[3:0] = counter[3:0] + 1;
            end
            else begin
                counternext[3:0] = 4'b0000;
                if (counter[7:4] < 4'b1001) begin
                    counternext[7:4] = counternext[7:4] + 1;
                    end
                    else begin
                    counternext[7:4] = 4'b0000;                    
                    if (counter[11:8] < 4'b1001) begin
                        counternext[11:8] = counternext[11:8] + 1;
                        end
                        else begin
                        counternext[11:8] = 4'b0000;
                        if (counter[15:12] < 4'b1001) begin
                            counternext[15:12] = counternext[15:12] + 1;
                            end
                            else begin
                            counternext [15:12] = 4'b0000;
                            end
                        end
                    end
                end
            end
                          
    if (pause_resume && (counter > 16'b0000000000000000) && ((mode == 2'b01) || (mode == 2'b11))) begin
        if (counter[3:0] > 4'b0000) begin            
            counternext[3:0] = counter[3:0] - 1;
            end
            else begin
                counternext[3:0] = 4'b1001;
                if (counter[7:4] > 4'b0000) begin
                    counternext[7:4] = counternext[7:4] - 1;
                    end
                    else begin
                    counternext[7:4] = 4'b1001;                    
                    if (counter[11:8] > 4'b0000) begin
                        counternext[11:8] = counternext[11:8] - 1;
                        end
                        else begin
                        counternext[11:8] = 4'b1001;
                        if (counter[15:12] > 4'b0000) begin
                            counternext[15:12] = counternext[15:12] - 1;
                            end
                            else begin
                            counternext [15:12] = 4'b1001;
                            end
                        end
                    end
                end
            end
        end
 

assign START_STOP_EDGE = !START_STOP_PREV && START_STOP;
    
always @(posedge CLK) begin
    START_STOP_PREV <= START_STOP;
    
    if (START_STOP_EDGE)begin
            pause_resume <= ~pause_resume;
        end
        
    if (RESET && (mode == 2'b00)) begin
        counter <= 16'b0000000000000000;
        pause_resume <= 0;
        end
    else if (RESET && (mode == 2'b01)) begin
        counter <= 16'b1001100110011001;
        pause_resume <= 0;
        end
    else if (RESET && ((mode == 2'b10) || (mode == 2'b11)) ) begin
        counter[15:8] <= counterload;
        counter[7:0] <= 8'b00000000;
        pause_resume <= 0;
        end
        
    else if (SLOWCLK && pause_resume && !RESET) begin
        counter <= counternext;
        end
    end
endmodule
