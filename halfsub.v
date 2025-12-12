// Code your design here
`timescale 1ns / 1ps

module halfsub(
    input a,
    input b,
    output diff,
    output borrow
);

    assign diff   = a ^ b;        // XOR for difference
    assign borrow = (~a) & b;     // borrow logic

endmodule