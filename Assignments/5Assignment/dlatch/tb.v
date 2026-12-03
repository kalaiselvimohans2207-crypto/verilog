module tb;
reg d;
reg en;
wire q;
dlatch dut(
.d(d),
.en(en),
.q(q)
);
initial begin
$monitor("t=%0t d=%b en=%b q=%b",$time,d,en,q);
$dumpfile("d.vcd");
$dumpvars(0,tb);
end
initial begin
d=0;
en=0;
#10;
d=1;
en=1;
#3en=1;
d=0;
#10 en=0;
d=0;
 d=0;
 en=0;
  #10;
  d=1;
  en=1;
  #3en=1;
  d=0;
  #10 en=0;
  d=1;
#50$finish;
end
endmodule

