// Code your design here
`timescale 1ns / 1ps

module demux2(
    input d,
    input s,
    output y0,
    output y1
);

    assign y0 = (~s) & d;
    assign y1 = s & d;

endmodule