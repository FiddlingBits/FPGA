// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Half-Adder
module half_adder
(
    input wire a,
    input wire b,
    output wire carry,
    output wire sum
);

// AND Gate For Carry, XOR Gate For Sum 
assign carry = a & b;
assign sum = a ^ b;

endmodule
