module tb_alu;
reg[7:0] a,b;
reg sel;
wire[7:0]sum,diff;
reg[7:0]expected;
alu dut(
.a(a),
.b(b),
.sel(sel),
.sum(sum),
.diff(diff)
);
function [7:0] expected_result;
input[7:0]x,y;
input mode;
begin if (mode==0)
expected_result=x+y;
else expected_result=x-y;
end
endfunction
task test_alu;
input[7:0]x,y;
input mode;
begin
a=x;
b=y;
sel=mode;
#10;
expected=expected_result(x,y,mode);
$display("a=%d b=%b sel=%d sum=%d diff=%d expected=%d",a,b,sel,sum,diff,expected);
if(mode==0)begin
if(sum==expected)
$display("addition pass");
else
$display("addition fail");
end
else begin
if(diff==expected)
$display("subtraction pass");
else
$display("subtraction fail");
end
end
endtask
initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);

    test_alu(10, 5, 0);
    test_alu(20, 8, 1);
    test_alu(15, 5, 0);
    test_alu(30, 10, 1);

    #10;
    $finish;

end

endmodule
