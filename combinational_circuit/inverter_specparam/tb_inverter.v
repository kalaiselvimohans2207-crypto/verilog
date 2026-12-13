module tb_inverter;

    reg a;
    wire y;

    inverter dut (
        .a(a),
        .y(y)
    );

    initial begin

        $dumpfile("inverter.vcd");
        $dumpvars(0, tb_inverter);

        $monitor("Time=%0t A=%b Y=%b", $time, a, y);

        a= 0;
        #10;

        a = 1;
        #10;

        a = 0;
        #10;

        a = 1;
        #10;

        $finish;

    end

endmodule