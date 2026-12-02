// Top
module top
(
    input wire btn1,
    input wire btn2,
    input wire clk,
    output wire led1,
    output wire led2
);

// Clock Ticks 27,000,000 Times Per Second (27 MHz)
parameter ONE_SECOND = 27_000_000;

// Memory
reg[24:0] ticks = 0; // 25 Bits Needed To Hold 27,000,000
reg on = 0;

// Rule
always @(posedge clk) begin // Always At The Positive Edge
    if (ticks == ONE_SECOND - 1) begin
        ticks <= 0;
        on <= ~on;
    end else begin
        ticks <= ticks + 1;
    end
end

// LED Is Active Low
assign led1 = ~(btn1 & btn2);
assign led2 = ~on;

endmodule
