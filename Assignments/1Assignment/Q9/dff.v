
module dff (
    input clk,
    input rst_n,
    input d,
    output reg q
);

always @(negedge clk or negedge rst_n)
begin
    if (rst_n == 1'b0)
        q <= 1'b0;
    else
        q <= d;
end

endmodule
