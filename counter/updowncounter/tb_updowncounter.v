`timescale 1ns/1ps

module tb_updowncounter;

reg clk;
reg reset;
reg up_down;
wire [3:0] count;

// DUT instantiation
updowncounter dut (
    .clk(clk),
    .reset(reset),
    .up_down(up_down),
    .count(count)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test stimulus
initial begin

    $dumpfile("updowncounter.vcd");
    $dumpvars(0, tb_updowncounter);

    $monitor("Time=%0t | reset=%b | up_down=%b | count=%d",
              $time, reset, up_down, count);

    // Apply reset
    reset = 1;
    up_down = 1;

    #10 reset = 0;

    // Up counting
    #50;

    // Down counting
    up_down = 0;

    #50;

    // Up counting again
    up_down = 1;

    #30;

    // Reset again
    reset = 1;

    #10 reset = 0;

    #20 $finish;

end

endmodule