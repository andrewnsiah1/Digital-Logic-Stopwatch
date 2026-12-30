`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2026 06:13:51 PM
// Design Name: 
// Module Name: StopwatchTimerTopMod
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


module StopwatchTimerTopMod(
    input wire CLK,
    input wire START_STOP,
    input wire RESET,
    input wire [1:0] mode,
    input wire [15:8] counterload,
    output wire [6:0] segments,
    output wire [3:0] digit,
    output wire decimal
);
    wire SLOWCLK;
    wire [15:0] counter;

Clock clk1 (
    .CLK(CLK),
    .SLOWCLK(SLOWCLK)
);
    

Stopwatch Stopwatch1 (
    .CLK(CLK),
    .SLOWCLK(SLOWCLK),
    .RESET(RESET),
    .START_STOP(START_STOP),
    .mode(mode),
    .counterload(counterload),
    .counter(counter)
);

Segment_Display display1 (
    .CLK(CLK),
    .counter(counter),
    .segments(segments),
    .digit(digit),
    .decimal(decimal)
 );
    
endmodule
