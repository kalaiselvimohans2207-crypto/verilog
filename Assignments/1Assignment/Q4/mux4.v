
module mux2 (
    input a, b, sel,
    output y
);

assign y = sel ? b : a;

endmodule


module mux4 (
    input a, b, c, d,
    input s1, s0,
    output y
);

wire w1, w2;

// First 2:1 MUX
mux2 m1 (
    .a(a),
    .b(b),
    .sel(s0),
    .y(w1)
);

// Second 2:1 MUX
mux2 m2 (
    .a(c),
    .b(d),
    .sel(s0),
    .y(w2)
);

// Third 2:1 MUX
mux2 m3 (
    .a(w1),
    .b(w2),
    .sel(s1),
    .y(y)
);

endmodule
