
module tb;

reg [3:0] a, b;
reg [2:0] sel;
wire [3:0] y;

alu dut (
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
);

initial begin

    a = 4'b1010;
    b = 4'b0010;

    sel = 3'b000;
    #10;
    $display("ADD  : y = %b (%d)", y, y);

    sel = 3'b001;
    #10;
    $display("SUB  : y = %b (%d)", y, y);

    sel = 3'b010;
    #10;
    $display("DIV  : y = %b (%d)", y, y);

    sel = 3'b011;
    #10;
    $display("LOG AND : y = %b", y);

    sel = 3'b100;
    #10;
    $display("BIT AND : y = %b", y);

    sel = 3'b101;
    #10;
    $display("OR   : y = %b", y);

    sel = 3'b110;
    #10;
    $display("NAND : y = %b", y);

    sel = 3'b111;
    #10;
    $display("XNOR : y = %b", y);

    $finish;

end

endmodule
