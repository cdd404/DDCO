// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module demux2tff;

    // Inputs
    reg d;
    reg s;

    // Outputs
    wire y0;
    wire y1;

    // Instantiate the Unit Under Test (UUT)
    demux2 uut (
        .d(d),
        .s(s),
        .y0(y0),
        .y1(y1)
    );

    initial begin
        // Initialize Inputs
        d = 1; s = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        s = 1; #100;

        // End simulation
        #100;
        
    end

endmodule