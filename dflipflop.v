// Code your design here
`timescale 1ns / 1ps

module dflipflop(
    input d,
    input reset,
    input clk,
    output reg q,
    output reg qb
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            q  <= 1'b0;
            qb <= 1'b1;
        end else begin
            q  <= d;
            qb <= ~d;
        end
    end

endmodule