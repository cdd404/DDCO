// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module halfsubtff;

    // Inputs
    reg a;
    reg b;

    // Outputs
    wire diff;
    wire borrow;

    // Instantiate the Unit Under Test (UUT)
    halfsub uut (
        .a(a),
        .b(b),
        .diff(diff),
        .borrow(borrow)
    );

    initial begin
        // Initialize Inputs
        a = 0; b = 0;

        // Wait 100 ns for global reset
        #100;
        
        // Add stimulus here
        a = 0; b = 1; #100;
        a = 1; b = 0; #100;
        a = 1; b = 1; #100;
    end
      
endmodule