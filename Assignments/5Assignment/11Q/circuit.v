//For the below RTL schematic write the RTL snippet
module sequential_circuit(
    input x1,x2,x3,
    input clk,
    output reg f,g
);

always @(posedge clk)
begin
    f <= x1 & x2;
    g <= x3 | f;
end

endmodule
