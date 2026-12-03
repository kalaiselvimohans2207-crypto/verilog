module randomnumber;
integer i;
integer num;
integer seed;
integer randomnum;
initial begin
seed=98765;
for(i=0;i<5;i=i+1)begin
randomnum=$random;
num=((randomnum & 32'h7fffffff)%5)*2+1;
 $display("Random odd number = %0d",num);
    end

    $finish;
end

endmodule
