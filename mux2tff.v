// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module mux2tff;

    // Inputs
    reg i0;
    reg i1;
    reg s;

    // Outputs
    wire y;

    // Instantiate the Unit Under Test (UUT)
    mux2 uut (
        .i0(i0),
        .i1(i1),
        .s(s),
        .y(y)
    );

    initial begin
        // Initialize Inputs
        i0 = 0; i1 = 0; s = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        i0 = 0; i1 = 1; s = 0; #100;   // expect y = i0
        i0 = 0; i1 = 1; s = 1; #100;   // expect y = i1
        i0 = 1; i1 = 0; s = 0; #100;   // expect y = i0
        i0 = 1; i1 = 0; s = 1; #100;   // expect y = i1

        // End simulation
        #100;
       
    end

endmodule