`timescale 1ns/1ns

// Treat Undeclared Names As Errors Instead Of Creating New Wires
`default_nettype none

// Byte-Adder Testbench
module byte_adder_tb;

// Variables
reg [7:0] a; // Used By Testbench
reg [7:0] b;
reg carry_in;
wire carry_out; // Used By DUT
wire [7:0] sum;

// 9-Bit Result: carry_out Is The Top Bit
wire [8:0] result = {carry_out, sum};

// Loop Counters
integer first;
integer second;
integer carry;

// Number Of Checked Additions
integer checked = 0;

// Number Of Failed Tests
integer errors = 0;

// Device Under Test (DUT): Create An Instance Of The Byte-Adder Module
byte_adder dut
(
    .a (a), // Connect Byte-Adder Port a To Test Bench Signal a
    .b (b),
    .carry_in (carry_in),
    .carry_out (carry_out),
    .sum (sum)
);

// Show One Addition In The Terminal And In The Waveform
task show;
    // Inputs
    input [7:0] in_a;
    input [7:0] in_b;

    begin
        // Apply Inputs To The DUT
        a = in_a;
        b = in_b;
        carry_in = 0;

        // Wait 10 Nanoseconds For The Outputs To Settle.
        // This Is A Simulation Delay, Not A Delay In The Actual Hardware.
        #10;

        // Display The Inputs And Actual Result.
        $display("%3d + %3d = %3d", a, b, result);
    end
endtask

// Run Tests
initial begin
    // Set Up Waveform Output.
    $dumpfile("Build/byte_adder_tb.vcd");
    $dumpvars(0, byte_adder_tb);

    // Show A Few Additions In The Terminal And In The Waveform.
    show(1, 1);
    show(23, 19);
    show(200, 55);
    show(255, 1); // The Answer Needs A Ninth Bit: carry_out

    // Stop Recording The Waveform So It Does Not Hold All 131,072 Additions.
    // The Test Keeps Running.
    $dumpoff;

    // Test Every Combination: 256 Values For a, 256 For b, And 2 For carry_in.
    // Compare Each Result With The Answer From Verilog's + Operator.
    for (first = 0; first < 256; first = first + 1)
    begin
        for (second = 0; second < 256; second = second + 1)
        begin
            for (carry = 0; carry < 2; carry = carry + 1)
            begin
                // Apply Inputs To The DUT
                a = first;
                b = second;
                carry_in = carry;

                // Wait 10 Nanoseconds For The Outputs To Settle.
                #10;

                // Compare Actual Result Against Expected Result.
                checked = checked + 1;
                if (result !== first + second + carry)
                begin
                    // Error
                    errors = errors + 1;

                    // Print Only The First Ten Mistakes, Not Thousands Of Them.
                    if (errors <= 10)
                    begin
                        $display("wrong: %0d + %0d + %0d gave %0d", first, second, carry, result);
                    end
                end
            end
        end
    end

    // Report Test Results.
    if (errors == 0)
    begin
        // All Tests Passed.
        $display("PASS: byte_adder, %0d additions checked", checked);
        $finish;
    end
    else
    begin
        // One Or More Tests Failed.
        $display("FAIL: byte_adder, %0d wrong addition(s) out of %0d", errors, checked);
        $fatal;
    end
end

endmodule
