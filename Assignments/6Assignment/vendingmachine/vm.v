module vm(
input clk,
input rst,
input i,j,
output reg x,y
);
reg[1:0] state,next_state;
parameter s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
always@(posedge clk)begin
if(rst)
state<=s0;
else
state<=next_state;
end
always@(*)begin
next_state=state;
x=0;y=0;
case(state)
  s0:
            begin
                case ({i,j})
                    2'b01: next_state = s1; // Rs. 1
                    2'b10: next_state = s2; // Rs. 2
                    default: next_state = s0;
                endcase
            end
s1: begin
                  case ({i,j})
                    2'b01: next_state = s2; // Rs. 1
                     2'b10:begin
 next_state = s0; // Rs. 2
x=1;
end
 default: next_state = s1;
                 endcase
              end
s2: begin
                  case ({i,j})
                     2'b01:begin
 next_state = s0; // Rs. 1
x=1;y=0;
end
                      2'b10:begin
 next_state = s0;
x=1;y=1; 
end// Rs. 2
                      default: next_state = s2;
                 endcase
              end
endcase
end
endmodule
