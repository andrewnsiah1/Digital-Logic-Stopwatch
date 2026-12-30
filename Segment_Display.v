`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2026 02:51:55 PM
// Design Name: 
// Module Name: Segment_Display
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


module Segment_Display(
input wire CLK,
input [15:0] counter,
output reg [6:0] segments,
output reg [3:0] digit,
output reg decimal
);
reg [17:0] refresh = 0;
always @(posedge CLK) begin
    refresh <= refresh + 1;
end

wire [1:0] digitselect = refresh[17:16];
reg [3:0] currentdigit;

always @(*) begin
    
    case (digitselect)
        2'b00: begin    
            currentdigit = counter[3:0];
            digit = 4'b1110;
            decimal = 1'b1;
        end
        2'b01: begin    
            currentdigit = counter[7:4];
            digit = 4'b1101;
            decimal = 1'b1;
        end
        2'b10: begin    
            currentdigit = counter[11:8];
            digit = 4'b1011;
            decimal = 1'b0;
        end
        2'b11: begin    
            currentdigit = counter[15:12];
            digit = 4'b0111;
            decimal = 1'b1;
        end
    endcase
end

    always@(*)begin 
    case (currentdigit) 
        4'b0000: segments = 7'b0000001;
        4'b0001: segments = 7'b1001111;
        4'b0010: segments = 7'b0010010;
        4'b0011: segments = 7'b0000110;
        4'b0100: segments = 7'b1001100;
        4'b0101: segments = 7'b0100100;
        4'b0110: segments = 7'b0100000;
        4'b0111: segments = 7'b0001111;
        4'b1000: segments = 7'b0000000;
        4'b1001: segments = 7'b0001100;
        default: segments = 7'b1111111;      
    endcase
    end
    
endmodule
