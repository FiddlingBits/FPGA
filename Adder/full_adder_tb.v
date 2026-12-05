`timescale 1ns/1ns

// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Full-Adder Testbench
module full_adder_tb;

// Variables
reg a; // Used By Testbench
reg b;
reg carry_in;
wire carry_out; // Used By DUT
wire sum;

// Expected Result: 2 Bits Wide So The Carry Out Is Not Lost
reg [1:0] expected;

// Loop Counter
integer i;

// Number Of Failed Tests
integer errors = 0;

// Device Under Test (DUT): Create An Instance Of The Full-Adder Module
full_adder dut
(
    .a (a), // Connect Full-Adder Port a To Test Bench Signal a
    .b (b),
    .carry_in (carry_in),
    .carry_out (carry_out),
    .sum (sum)
);

// Run Tests
initial begin
    // Set Up Waveform Output.
    $dumpfile("Build/full_adder_tb.vcd");
    $dumpvars(0, full_adder_tb);

    // Test All Eight Possible Input Combinations.
    // The Bits Of i (000 To 111) Are Used As The Three Inputs.
    for (i = 0; i < 8; i = i + 1)
    begin
        // Apply Inputs To The DUT
        a = i[2];
        b = i[1];
        carry_in = i[0];

        // Use Verilog's + Operator To Calculate The Expected Result.
        expected = a + b + carry_in;

        // Wait 10 Nanoseconds For The Outputs To Settle.
        // This Is A Simulation Delay, Not A Delay In The Actual Hardware.
        #10;

        // Display The Inputs And Actual Result.
        $display("%b + %b + %b = %b%b", a, b, carry_in, carry_out, sum);

        // Compare Actual Result Against Expected Result.
        if ({carry_out, sum} !== expected)
        begin
            // Error
            $display("            ^ wrong, expected %b", expected);
            errors = errors + 1;
        end
    end

    // Report Test Results.
    if (errors == 0)
    begin
        // All Tests Passed.
        $display("PASS: full_adder, 8 additions checked");
        $finish;
    end
    else
    begin
        // One Or More Tests Failed.
        $display("FAIL: full_adder, %0d wrong addition(s) out of 8", errors);
        $fatal;
    end
end

endmodule
