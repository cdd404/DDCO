// Code your design here
`timescale 1ns / 1ps

module mux2(
    input i0,
    input i1,
    input s,
    output y
);

    assign y = (i0 & ~s) | (i1 & s);

endmodule