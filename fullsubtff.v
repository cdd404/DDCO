// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module fullsubtff;

    // Inputs
    reg a;
    reg b;
    reg bin;

    // Outputs
    wire diff;
    wire bo;

    // Instantiate the Unit Under Test (UUT)
    fullsub uut (
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .bo(bo)
    );

    initial begin
        // Initialize Inputs
        a = 0; b = 0; bin = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        a = 0; b = 0; bin = 1; #100;
        a = 0; b = 1; bin = 0; #100;
        a = 0; b = 1; bin = 1; #100;
        a = 1; b = 0; bin = 0; #100;
        a = 1; b = 0; bin = 1; #100;
        a = 1; b = 1; bin = 0; #100;
        a = 1; b = 1; bin = 1; #100;
    end

endmodule