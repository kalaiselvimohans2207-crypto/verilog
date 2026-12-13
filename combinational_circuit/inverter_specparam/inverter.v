
module inverter(
    input a,
    output y
);
assign y=~a;
specify
specparam TRise = 5; // Rise time delay
    specparam TFall = 3; // Fall time delay
specparam tpd=10;
(a=>y)= (TRise, TFall); 
endspecify
endmodule