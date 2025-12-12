// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module mux8tff;

    // Inputs
    reg i0, i1, i2, i3, i4, i5, i6, i7;
    reg s0, s1, s2;

    // Output
    wire y;

    // Instantiate the Unit Under Test (UUT)
    mux8 uut (
        .i0(i0), .i1(i1), .i2(i2), .i3(i3),
        .i4(i4), .i5(i5), .i6(i6), .i7(i7),
        .s0(s0), .s1(s1), .s2(s2),
        .y(y)
    );

    initial begin
        // Initialize Inputs
        i0 = 1; i1 = 0; i2 = 1; i3 = 0;
        i4 = 0; i5 = 1; i6 = 1; i7 = 0;
        s0 = 0; s1 = 0; s2 = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        s0 = 0; s1 = 0; s2 = 0; #100;  // select i0
        s0 = 1; s1 = 0; s2 = 0; #100;  // select i1
        s0 = 0; s1 = 1; s2 = 0; #100;  // select i2
        s0 = 1; s1 = 1; s2 = 0; #100;  // select i3
        s0 = 0; s1 = 0; s2 = 1; #100;  // select i4
        s0 = 1; s1 = 0; s2 = 1; #100;  // select i5
        s0 = 0; s1 = 1; s2 = 1; #100;  // select i6
        s0 = 1; s1 = 1; s2 = 1; #100;  // select i7

        // End simulation
        #100;
        
    end

endmodule