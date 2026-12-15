`timescale 1ns/1ps

module pc (
    input            clk,
    input            rst,
    input            halt,
    input            jump_en,
    input      [3:0] jump_addr,
    output reg [3:0] pc_out
);

    always @(posedge clk) begin
        if (rst)
            pc_out <= 4'd0;
        else if (halt)
            pc_out <= pc_out;
        else if (jump_en)
            pc_out <= jump_addr;
        else
            pc_out <= pc_out + 4'd1;
    end

endmodule
