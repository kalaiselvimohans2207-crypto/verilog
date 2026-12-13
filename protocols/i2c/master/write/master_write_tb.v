module master_write_tb;
reg clk;
reg rst;
reg start;
reg[6:0]slave_addr;
reg[7:0]data_in;
wire scl;
tri1 sda;
wire ack;
wire busy;
wire done;
reg slave_ack;
master_write dut(
.clk(clk),
.rst(rst),
.start(start),
.slave_addr(slave_addr),
.data_in(data_in),
.scl(scl),
.sda(sda),
.ack(ack),
.busy(busy),
.done(done)
);
assign sda = slave_ack ? 1'bz : 1'b0;
initial clk=0;
always#5 clk=~clk;
initial begin
    $monitor("Time=%0t SCL=%b SDA=%b ACK=%b BUSY=%b DONE=%b",
              $time, scl, sda, ack, busy, done);
end
initial begin
        $dumpfile("dumpi2c.vcd");
        $dumpvars(0, master_write_tb);
    end
initial begin
rst=1;
start=0;
 slave_ack = 1;
slave_addr=7'b1001101;
data_in=8'b11100010;
 
#20;
rst=0;
#10;
start=1;
#20;
start=0;

start=0;
wait(done==1);
#1;
 $display("I2C TRANSACTION COMPLETED");
#20;
$finish;
end
always@(negedge scl)begin
if((dut.state== 2 && dut.write==0)||(dut.state==3 && dut.write==0))
slave_ack=0;
else
slave_ack=1;
end
endmodule
