`timescale 1ns / 1ps

module bcdaddertff;

    // Inputs
    reg [3:0] a;
    reg [3:0] b;
    reg cin;

    // Outputs
    wire [3:0] sum;
    wire cout;

    // Instantiate the Unit Under Test (UUT)
    bcdadder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        

        // Initialize Inputs
        a = 0; b = 0; cin = 0;

        // Apply stimulus
        #100; a = 6; b = 0; cin = 0;
        #100; a = 3; b = 0; cin = 0;
        #100; a = 3; b = 2; cin = 0;
        #100; a = 9; b = 9; cin = 1;

        // End simulation
        #100;
        
    end

endmodule