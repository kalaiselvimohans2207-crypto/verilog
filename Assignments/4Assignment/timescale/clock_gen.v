
`timescale 1us/1ps

module clock_gen;

reg clk;

initial begin
    clk = 0;
    forever begin
        #0.0005 clk = ~clk;
    end
end

initial begin
    $monitor("Time=%0t clk=%b", $time, clk);
    #0.01 $finish;
end

endmodule

