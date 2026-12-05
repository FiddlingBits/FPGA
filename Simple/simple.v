// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Top
module top
(
    input wire [1:0] button,
    input wire clock,
    output wire [1:0] led
);

// Clock Ticks 27,000,000 Times Per Second (27 MHz)
parameter ONE_SECOND = 27_000_000;

// Memory
reg[24:0] ticks = 0; // 25 Bits Needed To Hold 27,000,000
reg on = 0;

// Rule
always @(posedge clock) begin // Always At The Positive Edge
    if (ticks == ONE_SECOND - 1) begin
        ticks <= 0;
        on <= ~on;
    end else begin
        ticks <= ticks + 1;
    end
end

// LED Is Active Low
assign led[0] = ~(button[0] & button[1]);
assign led[1] = ~on;

endmodule
