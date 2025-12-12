// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module dflipfloptff;

    // Inputs
    reg d;
    reg reset;
    reg clk;

    // Outputs
    wire q;
    wire qb;

    // Instantiate the Unit Under Test (UUT)
    dflipflop uut (
        .d(d),
        .reset(reset),
        .clk(clk),
        .q(q),
        .qb(qb)
    );

    // Clock generation
    always #10 clk = ~clk;

    initial begin
        // Initialize Inputs
        d = 0; reset = 0; clk = 0;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        reset = 1; #100; reset = 0; #100;
        d = 0; #100;   // expect q=0, qb=1
        d = 1; #100;   // expect q=1, qb=0

        // End simulation
        #100;
        
    end

endmodule