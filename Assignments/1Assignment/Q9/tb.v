
module tb;

reg clk, rst_n, d;
wire q;

dff dut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q)
);

// Clock generation: 10 ns period
always #5 clk = ~clk;

initial begin

    $monitor("Time=%0t clk=%b rst_n=%b d=%b q=%b",
             $time, clk, rst_n, d, q);

    clk = 0;
    rst_n = 0;
    d = 0;

    #10 rst_n = 1;

    #2 d = 1;
    #10 d = 0;
    #10 d = 1;

    #10 rst_n = 0;
    #10 rst_n = 1;

    #20 $finish;

end

endmodule
