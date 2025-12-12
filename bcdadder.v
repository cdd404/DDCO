// Code your design here
`timescale 1ns / 1ps

module bcdadder(
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output reg [3:0] sum,
    output reg       cout
);

    reg [4:0] sum_temp;

    always @(a or b or cin) begin
        sum_temp = a + b + cin;
        if (sum_temp > 9) begin
            sum_temp = sum_temp + 6;   // BCD correction
            cout = 1;
            sum  = sum_temp[3:0];
        end else begin
            cout = 0;
            sum  = sum_temp[3:0];
        end
    end

endmodule