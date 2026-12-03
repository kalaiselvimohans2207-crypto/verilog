module tb;

reg x1,x2,x3,clk;
wire f,g;

sequential_circuit dut(
    .x1(x1),
    .x2(x2),
    .x3(x3),
    .clk(clk),
    .f(f),
    .g(g)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Input stimulus
initial begin

    $dumpfile("wave.vcd");
    $dumpvars(0,tb);

    $monitor("time=%0t clk=%b x1=%b x2=%b x3=%b f=%b g=%b",
              $time,clk,x1,x2,x3,f,g);

    x1=0; x2=0; x3=0;

    #10;
    x1=1; x2=1; x3=0;

    #10;
    x1=0; x2=1; x3=1;

    #10;
    x1=1; x2=1; x3=1;

    #10;
    x1=0; x2=0; x3=0;

    #20;
    $finish;

end

endmodule
