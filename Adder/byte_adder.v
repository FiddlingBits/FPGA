// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Byte-Adder
module byte_adder
(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire carry_in,
    output wire carry_out,
    output wire [7:0] sum
);

wire [7:1] carry;

full_adder column_0
(
    .a (a[0]),
    .b (b[0]),
    .carry_in (carry_in),
    .carry_out (carry[1]),
    .sum(sum[0])
);

full_adder column_1
(
    .a (a[1]),
    .b (b[1]),
    .carry_in (carry[1]),
    .carry_out (carry[2]),
    .sum(sum[1])
);

full_adder column_2
(
    .a (a[2]),
    .b (b[2]),
    .carry_in (carry[2]),
    .carry_out (carry[3]),
    .sum(sum[2])
);

full_adder column_3
(
    .a (a[3]),
    .b (b[3]),
    .carry_in (carry[3]),
    .carry_out (carry[4]),
    .sum(sum[3])
);

full_adder column_4
(
    .a (a[4]),
    .b (b[4]),
    .carry_in (carry[4]),
    .carry_out (carry[5]),
    .sum(sum[4])
);

full_adder column_5
(
    .a (a[5]),
    .b (b[5]),
    .carry_in (carry[5]),
    .carry_out (carry[6]),
    .sum(sum[5])
);

full_adder column_6
(
    .a (a[6]),
    .b (b[6]),
    .carry_in (carry[6]),
    .carry_out (carry[7]),
    .sum(sum[6])
);

full_adder column_7
(
    .a (a[7]),
    .b (b[7]),
    .carry_in (carry[7]),
    .carry_out (carry_out),
    .sum(sum[7])
);

endmodule
