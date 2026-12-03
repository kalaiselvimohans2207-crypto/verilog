
module mux2to1 (
    input a, b, sel,
    output y
);

wire nsel;
wire w1, w2;

// NOT gate
not (nsel, sel);

// AND gates
and (w1, a, nsel);
and (w2, b, sel);

// OR gate
or (y, w1, w2);

endmodule
