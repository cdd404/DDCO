// Code your design here
`timescale 1ns / 1ps

module fullsub(
    input a,
    input b,
    input bin,       // borrow in
    output diff,
    output bo        // borrow out
);

    assign diff = a ^ b ^ bin;
    assign bo   = ((~a) & (b ^ bin)) | (b & bin);

endmodule