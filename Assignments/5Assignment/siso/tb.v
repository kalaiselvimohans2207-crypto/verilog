module tb;
reg clk,rst,sin;
wire sout;
siso dut(
.clk(clk),
.rst(rst),
.sin(sin),
.sout(sout));
always #5 clk=~clk;
initial begin
clk=0;rst=1;sin=0;
#12 rst=0;
#10 sin=1;
#10 sin = 0;   
#10 sin = 1;   
 #10 sin = 1;  
        #10 sin = 0;
        #40 $finish;
    end
initial begin
$monitor("t=%0t sin=%b sout=%b",$time,sin,sout);
$dumpfile("siso.vcd");
$dumpvars(0,tb);
end
endmodule
