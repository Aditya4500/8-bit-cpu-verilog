`timescale 1ns/1ps

module alu (
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] op,
    output reg [7:0] y,
    output reg   carry,
    output       zero
);

    localparam OP_ADD    = 3'b000;
    localparam OP_SUB    = 3'b001;
    localparam OP_AND    = 3'b010;
    localparam OP_OR     = 3'b011;
    localparam OP_PASS_B = 3'b100;

    always @(*) begin
        carry = 1'b0;
        case (op)
            OP_ADD:    {carry, y} = a + b;
            OP_SUB:    {carry, y} = a - b;
            OP_AND:    y = a & b;
            OP_OR:     y = a | b;
            OP_PASS_B: y = b;
            default:   y = 8'b0;
        endcase
    end

    assign zero = (y == 8'b0);

endmodule
