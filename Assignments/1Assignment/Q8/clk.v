module clock_mux (
    input pclk_62_5mhz,
    input pclk_250mhz,
    input [1:0] rate,
    input rst,
    output pclk
);

reg en1, en2;

always @(negedge pclk_62_5mhz or posedge rst) begin
    if (rst)
        en1 <= 1'b0;
    else begin
        case (rate)
            2'b00: en1 <= ~en2;
            default: en1 <= 1'b0;
        endcase
    end
end

always @(negedge pclk_250mhz or posedge rst) begin
    if (rst)
        en2 <= 1'b0;
    else begin
        case (rate)
            2'b10: en2 <= ~en1;
            default: en2 <= 1'b0;
        endcase
    end
end

assign pclk = (pclk_62_5mhz & en1) |
              (pclk_250mhz & en2);

endmodule