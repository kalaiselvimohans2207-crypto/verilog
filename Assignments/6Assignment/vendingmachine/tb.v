module tb;
reg clk;
reg rst;
reg i;
reg j;
wire x;
wire y;
vm dut(
.clk(clk),
.rst(rst),
.i(i),
.j(j),
.x(x),
.y(y)
);
always #5 clk=~clk;
 initial begin
        $dumpfile("vending.vcd");
        $dumpvars(0, tb);
    end

    // Display output

        initial begin
$monitor("Time=%0t | i=%b j=%b || state=%b |  x=%b y=%b",
                  $time, i, j,dut.state, x, y);
end
initial begin
clk=0;
rst=1;
i=0;
j=0;
#10 
rst=0;
#10
i=0;j=1;
#10
 i=0;j=1;
 #10
i=0;j=1;
 #10
i=1;j=0;
#10  i=1;j=0;
#10  i=1;j=0;
#20 $finish;
end
endmodule

