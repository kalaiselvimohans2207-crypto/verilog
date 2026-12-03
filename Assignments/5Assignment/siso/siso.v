module siso(
input clk,
input rst,
input sin,
output reg sout
);
reg q2,q1;
always@(posedge clk) begin
if(rst) begin
q2<=1'b0;
q1<=1'b0;
sout<=1'b0;
end
else begin
q2   <= sin;
        q1   <= q2;
        sout <= q1;
    end
end
endmodule
