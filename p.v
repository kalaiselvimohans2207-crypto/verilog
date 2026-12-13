module p;

    // First initial block
    initial begin
        $display("First Initial Block Started");

        #5;
        $display("Calling STOP(0)");

        $stop(0);

        $display("First Initial Block Resumed");
    end

    // Second initial block
    initial begin
        $display("Second Initial Block Started");

        #10;
        $display("Calling STOP(1)");

        $stop(1);

        $display("Second Initial Block Resumed");

        #5;
        $display("Simulation Completed");

        $finish;
    end

endmodule