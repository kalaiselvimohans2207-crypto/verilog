module lsb_1101(
input clk,
input rst,
input din,
output reg y
);
reg[1:0]state,nextstate;
parameter s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
always@(posedge clk)begin
if(rst)
state<=s0;
else
state<=nextstate;
end
always@(*)begin
nextstate=state;
y=1'b0;
case(state)
s0:nextstate=din?s1:s0;
s1:nextstate=din?s1:s2;
s2:nextstate=din?s3:s0;
s3:begin
if(din)begin
nextstate=s1;
y=1'b1;
end
 else begin
nextstate=s2;
end
end
default:nextstate=s0;
endcase
end
endmodule
