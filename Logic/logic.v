// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Top
module top
(
    input wire [1:0] button,
    output wire [5:0] led
);

// Gates
wire [5:0] gate;
assign gate[0] = button[0] & button[1]; // AND
assign gate[1] = button[0] | button[1]; // OR
assign gate[2] = button[0] ^ button[1]; // XOR
assign gate[3] = ~(button[0] & button[1]); // NAND
assign gate[4] = ~(button[0] | button[1]); // NOR
assign gate[5] = ~(button[0] ^ button[1]); // XNOR

// LED Is Active Low
assign led = ~gate;

endmodule
