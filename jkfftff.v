// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module jkfftff;

    // Inputs
    reg J;
    reg K;
    reg reset;
    reg clk;

    // Outputs
    wire q;
    wire qb;

    // Instantiate the Unit Under Test (UUT)
    jkff uut (
        .J(J),
        .K(K),
        .reset(reset),
        .clk(clk),
        .q(q),
        .qb(qb)
    );

    // Clock generation
    always #10 clk = ~clk;

    initial begin
        // Initialize Inputs
        J = 0; K = 0; reset = 0; clk = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        reset = 1; #100; reset = 0; #100;
        J = 0; K = 0; #100;   // no change
        J = 0; K = 1; #100;   // reset state
        J = 1; K = 0; #100;   // set state
        J = 1; K = 1; #100;   // toggle state

        // End simulation
        #100;
        
    end

endmodule