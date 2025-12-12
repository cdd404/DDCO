`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   09:35:42 12/12/2025
// Design Name:   andbeha
// Module Name:   E:/ddco002/andbehatff.v
// Project Name:  ddco002
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: andbeha
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module andbehatff;
    reg a, b;
    wire y;

    andbeha uut (.a(a), .b(b), .y(y));

    initial begin
        a = 0; b = 0;
        #100; a = 0; b = 1;
        #100; a = 1; b = 0;
        #100; a = 1; b = 1;
        #100;
        
    end
endmodule

