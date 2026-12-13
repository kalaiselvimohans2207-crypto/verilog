module sync_counter #(
    parameter N = 10,
    parameter WIDTH = 4
)(
    input clk,
    input rst,
    input en,
    output reg [WIDTH-1:0] out
);

always @(posedge clk) begin
    if (rst)
        out <= 0;
    else if (en) begin
        if (out == N-1)
            out <= 0;
        else
            out <= out + 1'b1;
    end
end

endmodule
