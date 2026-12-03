module seq1010(
input clk,
input rst,
input din,
output reg y
);
reg[2:0] state,nextstate;
localparam s0=3'b000,s1=3'b001,s2=3'b010,s3=3'b011,s4=3'b100;
always@(posedge clk)begin
if(rst)
state<=s0;
else
state<=nextstate;
end
always@(*)begin
nextstate=state;
y=0;
case(state)
s0:nextstate=din?s1:s0;
s1:nextstate=din?s1:s2;
s2:nextstate=din?s3:s0;
s3:nextstate=din?s1:s4;
s4:begin
y=1;
nextstate=din?s3:s0;
end
default:nextstate=s0;
endcase
end
endmodule

