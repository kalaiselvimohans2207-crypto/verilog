module tb;
reg clk;
reg rst;
reg din;
wire y;
seq1010 dut(
.clk(clk),
.rst(rst),
.din(din),
.y(y)
);
always #5 clk=~clk;
initial begin 
clk=0;
rst=1;
din=0;
#3 rst=0;
#10 din=1;
#10 din=0;
#10 din=1;
#10 din=0;
#10 din=1;
#10 din=0;
#50 $finish;
end
initial begin
$dumpfile("dump.vcd");
$dumpvars(0,tb);
end
initial begin
$monitor("time=%0t clk=%b rst=%b din=%b state=%b nextstate=%b y=%b",$time,clk,rst,din,dut.state,dut.nextstate,y);
end
endmodule
