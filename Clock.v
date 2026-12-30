`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2026 12:59:44 AM
// Design Name: 
// Module Name: Clock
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


module Clock(
input wire CLK,
output reg SLOWCLK
    );
    
reg [19:0] clockcount = 20'd0;
            
    always@(posedge CLK)begin
        if (clockcount == 20'd999999) begin
            clockcount <= 0;
            SLOWCLK <= 1;
            end
        else begin
            clockcount <= clockcount + 1;
            SLOWCLK <= 0;
            end
    end
    
endmodule
