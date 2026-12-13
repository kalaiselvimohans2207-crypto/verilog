module tb;
reg clk;
reg d;
reg rstn;
reg[2:0]delay;
integer i;
wire q;
d dff0(
.d(d),.rstn(rstn),.clk(clk),
.q(q));
always #10 clk=~clk;
 initial begin

    // Waveform dumping
    $dumpfile("d.vcd");
    $dumpvars(0, tb);

    // Display simulation values
    $monitor("[%0t] clk=%0b rstn=%0b d=%0b q=%0b",
              $time, clk, rstn, d, q);
clk<=0;d<=0;rstn<=0;
#15 d<=1;
#10 rstn<=1;
for(i=0;i<5;i=i+1)begin
delay =$random;
#(delay)d<=i;
end
@(posedge clk);
    #5  rstn <= 0;
    #10 rstn <= 1;

    #30 $finish;
  end
endmodule 
