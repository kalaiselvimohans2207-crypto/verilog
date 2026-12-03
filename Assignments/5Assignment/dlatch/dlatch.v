module dlatch(
input d,
input en,
output reg q
);
always@(*)begin
q=en?d:q;
end
endmodule

