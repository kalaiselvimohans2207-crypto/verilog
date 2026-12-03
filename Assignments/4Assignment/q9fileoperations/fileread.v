module fileread;
reg clk;
reg[7:0]data_in;
integer fd;
integer status;
initial begin
clk=0;
fd=$fopen("f1.txt","r");
if(fd==0)begin
$display("error unable to open file");
$finish;
end 
end
always #5 clk =~clk;
always@(posedge clk)begin
status=$fscanf(fd,"%b",data_in);
if(status==1)
$display("cycle data_in=%b",data_in);
else begin
$display("file reading completed");
$fclose(fd);
$finish;
end
end
endmodule
