`timescale 1ns/1ps

module cpu_tb;
    reg        clk;
    reg        rst;
    wire [7:0] out_port;
    wire       halted;

    cpu uut (
        .clk(clk),
        .rst(rst),
        .out_port(out_port),
        .halted(halted)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    integer cycles = 0;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, cpu_tb);

        rst = 1;
        @(posedge clk);
        #1;
        rst = 0;

        while (!halted && cycles < 100) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        if (halted && out_port == 8'd15)
            $display("PASS: CPU halted in %0d cycles, out_port = %0d", cycles, out_port);
        else
            $display("FAIL: halted=%b, out_port=%0d, cycles=%0d", halted, out_port, cycles);

        $finish;
    end
endmodule
