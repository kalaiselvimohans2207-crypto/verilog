module tb;

reg clk, rst, j, k;
wire q;

jk dut(
    .clk(clk),
    .rst(rst),
    .j(j),
    .k(k),
    .q(q)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("jk.vcd");
    $dumpvars(0,tb);

    $monitor("Time=%0t clk=%b rst=%b j=%b k=%b q=%b",
              $time,clk,rst,j,k,q);

    // Reset
    rst = 1;
    j = 0;
    k = 0;

    #10 rst = 0;

    // HOLD
    j = 0; k = 0;
    #10;

    // SET
    j = 1; k = 0;
    #10;

    // RESET
    j = 0; k = 1;
    #10;

    // TOGGLE
    j = 1; k = 1;
    #10;

    // TOGGLE again
    j = 1; k = 1;
    #10;

    // HOLD
    j = 0; k = 0;
    #10;

    $finish;
end

endmodule
