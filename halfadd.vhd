// Code your design here
`timescale 1ns / 1ps

module halfadd(
    input a,
    input b,
    output sum,
    output cout
);

    assign sum  = a ^ b;   // XOR for sum
    assign cout = a & b;   // AND for carry

endmodule