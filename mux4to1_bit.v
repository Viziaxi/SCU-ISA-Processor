`timescale 1ns / 1ps

module mux4to1_bit(
    output out,
    input [1:0] sel,
    input a,
    input b,
    input c,
    input d
    );

wire [1:0] nsel;
wire w1;
wire w2;
wire w3;
wire w4;

not(nsel[0], sel[0]);
not(nsel[1], sel[1]);

and(w1, nsel[1], nsel[0], a);
and(w2, nsel[1], sel[0], b);
and(w3, sel[1], nsel[0], c);
and(w4, sel[1], sel[0], d);
or(out, w1, w2, w3, w4);

endmodule
