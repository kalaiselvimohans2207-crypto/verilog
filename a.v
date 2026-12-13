module q5;
    reg clk = 0;
    reg [3:0] a = 0, b = 0;

    always #5 clk = ~clk;

    always @(posedge clk) begin
        a = a + 1;
        b = a + 2;
    end
initial begin
    $dumpfile(a.vcd);
    $dumpvars;
end
    initial begin
        #1;
        repeat (3) @(posedge clk);
        #1;
        $display("a=%0d b=%0d", a, b);
        $finish;
    end
endmodule
