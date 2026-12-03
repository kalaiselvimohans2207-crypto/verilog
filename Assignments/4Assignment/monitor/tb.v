`timescale 1ns/1ns

module tb;

reg [1:0] b;

initial begin
    $monitor($time, " b=%d", b);

    b = 2'd0;
    b = 2'dx;

    #10;
    b = 2'd2;

    #10;
    b = 2'd1;

    $monitoroff;

    #10;
    b = 2'd2;

    $monitoron;

    #10;
    #100 $finish;
end

endmodule