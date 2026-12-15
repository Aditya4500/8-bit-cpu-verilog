`timescale 1ns/1ps

module cpu (
    input            clk,
    input            rst,
    output reg [7:0] out_port,
    output           halted
);

    wire [3:0] pc_out;
    wire [7:0] instr;
    wire [3:0] opcode  = instr[7:4];
    wire [3:0] operand = instr[3:0];

    wire [2:0] alu_op;
    wire       b_sel;
    wire       acc_load;
    wire       ram_we;
    wire       out_load;
    wire       jump_en;
    wire       halt;

    wire [7:0] acc_out;
    wire [7:0] ram_out;
    wire [7:0] alu_b = b_sel ? {4'b0000, operand} : ram_out;
    wire [7:0] alu_y;
    wire       alu_carry;
    wire       alu_zero;
    wire       acc_zero = (acc_out == 8'd0);

    pc u_pc (
        .clk(clk),
        .rst(rst),
        .halt(halt),
        .jump_en(jump_en),
        .jump_addr(operand),
        .pc_out(pc_out)
    );

    rom u_rom (
        .addr(pc_out),
        .instr(instr)
    );

    control_unit u_cu (
        .opcode(opcode),
        .acc_zero(acc_zero),
        .alu_op(alu_op),
        .b_sel(b_sel),
        .acc_load(acc_load),
        .ram_we(ram_we),
        .out_load(out_load),
        .jump_en(jump_en),
        .halt(halt)
    );

    alu u_alu (
        .a(acc_out),
        .b(alu_b),
        .op(alu_op),
        .y(alu_y),
        .carry(alu_carry),
        .zero(alu_zero)
    );

    accumulator u_acc (
        .clk(clk),
        .rst(rst),
        .load_en(acc_load),
        .d_in(alu_y),
        .acc_out(acc_out)
    );

    ram u_ram (
        .clk(clk),
        .we(ram_we),
        .addr(operand),
        .d_in(acc_out),
        .d_out(ram_out)
    );

    always @(posedge clk) begin
        if (rst)
            out_port <= 8'd0;
        else if (out_load)
            out_port <= acc_out;
    end

    assign halted = halt;

endmodule
