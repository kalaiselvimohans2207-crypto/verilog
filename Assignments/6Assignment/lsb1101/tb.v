
`timescale 1ns/1ps

module tb;

reg clk,rst,din;
wire y;

lsb_1101 dut(clk,rst,din,y);

always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb);

    clk=0;
    rst=1;
    din=0;
#4 rst=0;
#10 din=1; #1 $display("y=%b",y);
#10 din=1; #1 $display("y=%b",y);
#10 din=0; #1 $display("y=%b",y);
#10 din=1; #1 $display("y=%b",y);    #10 $finish;
end

initial begin
    $monitor("Time=%0t rst=%b din=%b state=%b nextstate=%b y=%b",
              $time,rst,din,dut.state, dut.nextstate,y);
end

endmodule
