module random_generator;
    reg signed [7:0] a;
    initial begin

        for(integer i = 0 ; i <= 200 ; i = i + 1) begin
            a = $urandom_range(-100,100);
            $write("%d\n",(a>100 || a<-100)?0:a);
            #10;
        end
    end
endmodule

