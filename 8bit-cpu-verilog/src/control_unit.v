`timescale 1ns/1ps

module control_unit (
    input      [3:0] opcode,
    input            acc_zero,
    output reg [2:0] alu_op,
    output reg       b_sel,
    output reg       acc_load,
    output reg       ram_we,
    output reg       out_load,
    output reg       jump_en,
    output reg       halt
);

    localparam OP_NOP = 4'h0;
    localparam OP_LDA = 4'h1;
    localparam OP_ADD = 4'h2;
    localparam OP_SUB = 4'h3;
    localparam OP_STA = 4'h4;
    localparam OP_LDI = 4'h5;
    localparam OP_JMP = 4'h6;
    localparam OP_JZ  = 4'h7;
    localparam OP_OUT = 4'h8;
    localparam OP_HLT = 4'hF;

    always @(*) begin
        alu_op   = 3'b000;
        b_sel    = 1'b0;
        acc_load = 1'b0;
        ram_we   = 1'b0;
        out_load = 1'b0;
        jump_en  = 1'b0;
        halt     = 1'b0;

        case (opcode)
            OP_LDA: begin
                alu_op   = 3'b100;
                b_sel    = 1'b0;
                acc_load = 1'b1;
            end
            OP_ADD: begin
                alu_op   = 3'b000;
                b_sel    = 1'b0;
                acc_load = 1'b1;
            end
            OP_SUB: begin
                alu_op   = 3'b001;
                b_sel    = 1'b0;
                acc_load = 1'b1;
            end
            OP_STA: begin
                ram_we   = 1'b1;
            end
            OP_LDI: begin
                alu_op   = 3'b100;
                b_sel    = 1'b1;
                acc_load = 1'b1;
            end
            OP_JMP: begin
                jump_en  = 1'b1;
            end
            OP_JZ: begin
                jump_en  = acc_zero;
            end
            OP_OUT: begin
                out_load = 1'b1;
            end
            OP_HLT: begin
                halt     = 1'b1;
            end
            default: begin
            end
        endcase
    end

endmodule
