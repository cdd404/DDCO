// Code your design here
`timescale 1ns / 1ps

module demux4(
    input d,
    input [1:0] s,
    output reg [3:0] y
);

    always @(d or s) begin
        case (s)
            2'b00: y = {3'b000, d};   // y[0] = d
            2'b01: y = {2'b00, d, 1'b0}; // y[1] = d
            2'b10: y = {1'b0, d, 2'b00}; // y[2] = d
            2'b11: y = {d, 3'b000};   // y[3] = d
            default: y = 4'b0000;
        endcase
    end

endmodule