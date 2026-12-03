`define SET 2'b10
`define RESET 2'b01
`define HOLD 2'b00
`define TOGGLE 2'b11
module jk(
input j,k,
input clk,
input rst,
output reg q
);
always@(posedge clk)begin
if(rst)
q<=1'b0;
else begin
case({j,k})
	`SET:q<=1'b1;
	`RESET:q<=1'b0;
	`HOLD:q<=q;
	`TOGGLE:q<=~q;
endcase
end
end
endmodule
