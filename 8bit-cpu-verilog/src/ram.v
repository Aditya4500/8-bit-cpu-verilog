`timescale 1ns/1ps

module ram (
    input        clk,
    input        we,
    input  [3:0] addr,
    input  [7:0] d_in,
    output [7:0] d_out
);

    reg [7:0] mem [0:15];
    integer i;

    initial begin
        for (i = 0; i < 16; i = i + 1)
            mem[i] = 8'd0;
    end

    always @(posedge clk) begin
        if (we)
            mem[addr] <= d_in;
    end

    assign d_out = mem[addr];

endmodule
