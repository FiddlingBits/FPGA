// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Top
module top
(
    input wire [1:0] button,
    output wire [5:0] led
);

parameter FIRST = 23;
parameter SECOND = 19;

// Memory
wire [7:0] a;
wire [7:0] b;
wire [7:0] sum;

byte_adder adder
(
    .a (a), // Connect Byte-Adder Port a To Memory a
    .b (b),
    .carry_in (1'b0), // No Carry Coming In
    .carry_out (), // Not Used
    .sum (sum)
);

assign a = button[0] ? FIRST : 0;
assign b = button[1] ? SECOND : 0;

// LED Is Active Low
assign led = ~sum[5:0];

endmodule
