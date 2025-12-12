// Code your testbench here
// or browse Examples
`timescale 1ns / 1ps

module demux4tff;

    // Inputs
    reg d;
    reg [1:0] s;

    // Outputs
    wire [3:0] y;

    // Instantiate the Unit Under Test (UUT)
    demux4 uut (
        .d(d),
        .s(s),
        .y(y)
    );

    initial begin
        // Initialize Inputs
        d = 1; s = 2'b00;

        // Wait 100 ns for global reset
        #100;

        // Add stimulus here
        s = 2'b01; #100;
        s = 2'b10; #100;
        s = 2'b11; #100;

        // End simulation
        #100;
        
    end

endmodule