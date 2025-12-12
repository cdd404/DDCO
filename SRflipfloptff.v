// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module SRflipfloptff;

    // Inputs
    reg S;
    reg R;
    reg reset;
    reg clk;

    // Outputs
    wire q;
    wire qb;

    // Instantiate the Unit Under Test (UUT)
    SRflipflop uut (
        .S(S),
        .R(R),
        .reset(reset),
        .clk(clk),
        .q(q),
        .qb(qb)
    );

    // Clock generation
    always #10 clk = ~clk;

    initial begin
        // Initialize Inputs
        S = 0; R = 0; reset = 0; clk = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        reset = 1; #100; reset = 0; #100;
        S = 0; R = 0; #100;   // no change
        S = 0; R = 1; #100;   // reset state
        S = 1; R = 0; #100;   // set state
        S = 1; R = 1; #100;   // invalid state

        // End simulation
        #100;
        
    end

endmodule