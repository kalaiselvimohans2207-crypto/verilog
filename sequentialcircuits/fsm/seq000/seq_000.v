module  fsm_(
  input clk,rst,x,
  output reg y,
  output reg [2:0]state,next_state
  
);
  parameter s0=3'd0;
  parameter s1=3'd1;
  parameter s2=3'd2;
  parameter s3=3'd3;
  parameter s4=3'd4;
  parameter s5=3'd5;
  parameter s6=3'd6;
  

  
  always @(posedge clk or posedge rst)
    begin
      if(rst)
        state<=0;
      else 
        state<=next_state;
    end
  always@(*)begin
    
    case(state)
      s0: begin
       
        if(x)
          next_state=s1;
        else
          next_state=s4;
      end
      s1:begin
       
        if(x)
          next_state=s2;
        else next_state=s4;
      end
      s2:begin
       
        if(x)
          next_state=s3;
        else next_state=s4;
      end
      s3:begin
       
        if(x)
          next_state=s3;
        else next_state=s4;
      end
      s4:begin
       
        if(x)
          next_state=s1;
        else next_state=s5;
      end
      s5:begin
      
        if(x)
          next_state=s1;
        else next_state=s6;
      end
      s6:begin
       
        if(x)
          next_state=s1;
        else next_state=s6;
      end
      default:next_state=s0;
    endcase
  end
  
  always @(*)begin
    if(next_state==s3 || next_state==s6)
      y=1'b1;
    else
      y=1'b0;
  end
endmodule
