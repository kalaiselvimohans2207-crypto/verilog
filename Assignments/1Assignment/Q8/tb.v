module tb;

reg pclk_62_5mhz;
reg pclk_250mhz;
reg [1:0] rate;
reg rst;

wire pclk;

clock_mux dut (
    .pclk_62_5mhz(pclk_62_5mhz),
    .pclk_250mhz(pclk_250mhz),
    .rate(rate),
    .rst(rst),
    .pclk(pclk)
);

// 62.5 MHz clock: 16 ns period
always #8 pclk_62_5mhz = ~pclk_62_5mhz;

// 250 MHz clock: 4 ns period
always #2 pclk_250mhz = ~pclk_250mhz;

initial begin

    $monitor("time=%0t rst=%b rate=%b en1=%b en2=%b pclk=%b",
             $time, rst, rate, dut.en1, dut.en2, pclk);

    pclk_62_5mhz = 0;
    pclk_250mhz = 0;
    rst = 1;
    rate = 2'b00;

    #10 rst = 0;

    // Select 62.5 MHz
    #50 rate = 2'b10;

    // Select 250 MHz
    #50 rate = 2'b00;

    // Select 62.5 MHz again
    #50 rate = 2'b01;

    // No clock selected
    #30 $finish;

end

initial begin
    $dumpfile("clock_mux.vcd");
    $dumpvars(0, tb);
end

endmodule