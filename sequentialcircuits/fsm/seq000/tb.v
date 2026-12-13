module fsm_tb;
  reg clk,rst,x;
  wire y;
  wire [2:0]state,next_state;
  
  fsm_ dut(
    .clk(clk),
    .rst(rst),
    .x(x),
    .y(y),
    .state(state),.next_state(next_state)
  );

initial clk=1;
always #5 clk = ~clk;

initial begin
  $monitor("clk=%b,rst=%b,x=%b,state=%b,next_state=%b,y=%b",clk,rst,x,state,next_state,y);
end
  
  initial begin
   rst=1;x=0; #10;
   rst=0;x=0; #10;
   rst=0;x=1; #10;
   rst=0;x=1; #10;
   rst=0;x=1; #10;
   rst=0;x=1; #10;
   rst=0;x=0; #10;
   rst=0;x=0; #10;
   rst=0;x=0; #10;
   rst=0;x=0; #10;
  $finish;
end

endmodule
