`timescale 1ns/1ps

module rom (
    input  [3:0] addr,
    output [7:0] instr
);

    reg [7:0] mem [0:15];

    initial begin
        mem[0]  = 8'h50;
        mem[1]  = 8'h40;
        mem[2]  = 8'h51;
        mem[3]  = 8'h42;
        mem[4]  = 8'h55;
        mem[5]  = 8'h41;
        mem[6]  = 8'h11;
        mem[7]  = 8'h7D;
        mem[8]  = 8'h20;
        mem[9]  = 8'h40;
        mem[10] = 8'h11;
        mem[11] = 8'h32;
        mem[12] = 8'h65;
        mem[13] = 8'h10;
        mem[14] = 8'h80;
        mem[15] = 8'hF0;
    end

    assign instr = mem[addr];

endmodule
