// Code your design here
`timescale 1ns / 1ps

module jkff(
    input J,
    input K,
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
            case ({J,K})
                2'b00: begin
                    // No change
                    q  <= q;
                    qb <= qb;
                end
                2'b01: begin
                    // Reset
                    q  <= 1'b0;
                    qb <= 1'b1;
                end
                2'b10: begin
                    // Set
                    q  <= 1'b1;
                    qb <= 1'b0;
                end
                2'b11: begin
                    // Toggle
                    q  <= ~q;
                    qb <= ~qb;
                end
            endcase
        end
    end

endmodule