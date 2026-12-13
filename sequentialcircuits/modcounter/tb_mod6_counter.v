module tb_mod6_counter;

    reg clk, reset;
    wire [2:0] q;

    mod6_counter uut(
        .clk(clk),
        .reset(reset),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
  $dumpfile("mod6.vcd");
$dumpvars(0, tb_mod6_counter);

        $monitor("Time=%0t reset=%b q=%b decimal=%d",
                  $time, reset, q, q);

        reset = 1;
        #10;
        reset = 0;

        #100;
        $finish;
    end

endmodule