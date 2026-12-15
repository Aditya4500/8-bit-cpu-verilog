`timescale 1ns/1ps

module accumulator (
    input            clk,
    input            rst,
    input            load_en,
    input      [7:0] d_in,
    output reg [7:0] acc_out
);

    always @(posedge clk) begin
        if (rst)
            acc_out <= 8'd0;
        else if (load_en)
            acc_out <= d_in;
    end

endmodule
