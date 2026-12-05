`timescale 1ns/1ns

// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Half-Adder Testbench
module half_adder_tb;

// Variables
reg a; // Used By Testbench
reg b;
wire carry; // Used By DUT
wire sum;

// Number Of Failed Tests
integer errors = 0;

// Device Under Test (DUT): Create An Instance Of The Half-Adder Module
half_adder dut
(
    .a (a), // Connect Half-Adder Port a To Test Bench Signal a
    .b (b),
    .carry (carry),
    .sum (sum)
);

// Check Addition Result
task check;
    // Inputs
    input in_a;
    input in_b;
    input [1:0] expected;

    begin
        // Apply Inputs To The DUT
        a = in_a;
        b = in_b;

        // Wait 10 Nanoseconds For The Outputs To Settle.
        // This Is A Simulation Delay, Not A Delay In The Actual Hardware.
        #10;

        // Display The Inputs And Actual Result.
        $display("%b + %b = %b%b", a, b, carry, sum);

        // Compare Actual Result Against Expected Result.
        if ({carry, sum} !== expected)
        begin
            // Error
            $display("        ^ wrong, expected %b", expected);
            errors = errors + 1;
        end
    end
endtask

// Run Tests
initial begin
    // Set Up Waveform Output.
    $dumpfile("Build/half_adder_tb.vcd");
    $dumpvars(0, half_adder_tb);

    // Test All Four Possible Input Combinations.
    check(0, 0, 2'b00);
    check(0, 1, 2'b01);
    check(1, 0, 2'b01);
    check(1, 1, 2'b10);

    // Report Test Results.
    if (errors == 0)
    begin
        // All Tests Passed.
        $display("PASS: half_adder, 4 additions checked");
        $finish;
    end
    else
    begin
        // One Or More Tests Failed.
        $display("FAIL: half_adder, %0d wrong addition(s) out of 4", errors);
        $fatal;
    end
end

endmodule
