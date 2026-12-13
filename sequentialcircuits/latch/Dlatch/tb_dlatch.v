`timescale 1ns/1ps

module tb_dlatch;

    reg clk;
    reg d;
    wire q;
    wire qb;

    // DUT instantiation
    D_latch dut (
        .clk(clk),
        .d(d),
        .q(q),
        .qb(qb)
    );

    // Test stimulus
    initial begin

        $dumpfile("dump.vcd");
        $dumpvars(0, tb_dlatch);

        $monitor("Time=%0t | clk=%b | d=%b | q=%b | qb=%b",
                  $time, clk, d, q, qb);

        clk = 0;
        d = 0;

        #10 d = 1;
        #10 clk = 1;
        #10 d = 0;
        #10 d = 1;
        #10 clk = 0;
        #10 d = 0;
        #10 clk = 1;
        #10 d = 1;

        #10 $finish;

    end

endmodule