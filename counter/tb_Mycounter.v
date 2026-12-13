`timescale 1ns/1ps

module Testbench();

    // Signal declarations
    reg Clock, Reset;
    wire [3:0] Count;

    // 1. Instantiate the DUT
    Mycounter I1 (
        .CLK(Clock),
        .RST(Reset),
        .OUT(Count)
    );

    // 2. Reset and simulation control
    initial begin
        Clock = 1'b0;
        Reset = 1'b1;       // Reset at t=0

        #100 Reset = 1'b0; // Release reset at t=100

        #1900;
        $finish;            // End simulation at t=2000
    end

    // 3. Clock generation (Period = 100 ns)
    always begin
        #50 Clock = ~Clock;
    end

    // 4. Monitor response and save waveform
    initial begin
        $dumpfile("count.vcd");
        $dumpvars(0, Testbench);

        $monitor("Time=%0t Clock=%b Reset=%b Count=%b",
                  $time, Clock, Reset, Count);
    end

endmodule