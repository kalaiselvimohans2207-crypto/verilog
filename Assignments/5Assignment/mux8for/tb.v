module tb;
reg [7:0] a;
reg [2:0]sel;
wire y;
integer i;
mux8_1 dut(
.a(a),
.sel(sel),
.y(y)
);
initial begin
$monitor("t=%0t a=%b sel=%b y=%b",$time,a,sel,y);
$dumpfile("mux.vcd");
$dumpvars(0,tb);
end
initial begin
a=8'b00100101;
for(i=0;i<8;i=i+1)begin
sel=i;
#10
  $display("Time=%0t sel=%b a=%b y=%b",
                  $time, sel, a, y);
if(y !== a[i])
            $display("ERROR");
        else
            $display("PASS");

    end

    $finish;
end 
endmodule
