// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module halfaddtff;

    // Inputs
    reg a;
    reg b;

    // Outputs
    wire sum;
    wire cout;

    // Instantiate the Unit Under Test (UUT)
    halfadd uut (
        .a(a),
        .b(b),
        .sum(sum),
        .cout(cout)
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