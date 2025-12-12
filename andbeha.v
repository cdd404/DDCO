`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:35:02 12/12/2025 
// Design Name: 
// Module Name:    andbeha 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module andbeha(
    input a,
    input b,
    output reg y
);
always @(a or b) begin
    y = a & b;
end
endmodule