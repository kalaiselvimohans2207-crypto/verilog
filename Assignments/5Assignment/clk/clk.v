module clock_gen;
reg clk;

initial begin
    clk = 0;
    forever begin
        #5 clk = ~clk;
    end
    end
    initial begin
    $monitor("Time=%0t clk=%b", $time, clk);
    #100 $finish;
end


endmodule
