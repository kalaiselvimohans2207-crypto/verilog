module tb;
parameter N=10;
parameter WIDTH=4;
reg clk;
reg rst;
reg en;
wire [WIDTH-1:0]out;
integer expected;
integer i;
sync_counter dut(
.clk(clk),
.rst(rst),
.en(en),
.out(out)
);
// Clock generation: 10 ns period
initial clk=0;
always #5 clk=~clk;
// Monitor
initial begin
    $monitor("Time=%0t clk=%0b rst=%0b en=%0b out=%0d",
             $time, clk, rst, en, out);
end

//test stimulus
initial begin
$dumpfile("dump.vcd");
$dumpvars(0,tb);
rst=1;
en=0;
expected=0;
// Apply reset for two clock edges
repeat(2) @(posedge clk);
    // Release reset at negative edge
    @(negedge clk);
    rst = 0;
    en = 1;
//check 25 counting cycles
for(i=0;i<25;i=i+1)begin
@(posedge clk);
if (expected==N-1)
expected =0;
else
expected =expected+1;
#1;
if(out!==expected)
$fatal(1,"fail:time=0%t expected=%0d actual=0%d",$time,expected,out);else
$display("pass:time=0%t expected=%0t  actual=%0d",$time,expected,out);
end
$display("all test passed");
$finish;
end 
endmodule
