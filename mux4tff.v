// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module mux4tff;

    // Inputs
    reg i0, i1, i2, i3;
    reg s0, s1;

    // Output
    wire y;

    // Instantiate the Unit Under Test (UUT)
    mux4 uut (
        .i0(i0),
        .i1(i1),
        .i2(i2),
        .i3(i3),
        .s0(s0),
        .s1(s1),
        .y(y)
    );

    initial begin
       

        // Initialize Inputs
        i0 = 0; i1 = 0; i2 = 0; i3 = 0;
        s0 = 0; s1 = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        i0 = 1; s0 = 0; s1 = 0; #100;   // select i0
        i1 = 1; s0 = 1; s1 = 0; #100;   // select i1
        i2 = 1; s0 = 0; s1 = 1; #100;   // select i2
        i3 = 1; s0 = 1; s1 = 1; #100;   // select i3

        // End simulation
        #100;
        
    end

endmodule