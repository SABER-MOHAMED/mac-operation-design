`timescale 1ps/1ps

module adder_tb;
    // dclare tes bench signals
    reg clk;
    reg [7:0] a,b;
    wire [8:0] sum;

    // instatiate the adder module
    adder uut (
        .clk (clk),
        .rst (rst),
        .a   (a),
        .b   (b),
        .sum (sum)
    );

    // generate clock signals (10 ns period = 100 MHz frequency)
    initial clk = 0;
    always #5 clk = ~clk;

    // waveform dump
    initial begin
        $dumpfile("sim/dump.vcd"); // output waveform file
        $dumpvars(0, adder_tb); // dump all the signals in adder_tb and sub modules

        // apply test cases

        // Case 1: Zero identity (0 + 0 = 0)
        a = 8'd0;   b = 8'd0;   #20;

        // Case 2: Basic addition without carry (15 + 10 = 25)
        a = 8'd15;  b = 8'd10;  #20;

        // Case 3: Single-bit carry propagation ripple (255 + 1 = 256 -> 9'b1_0000_0000)
        a = 8'd255; b = 8'd1;   #20;

        // Case 4: Exact 8-bit boundary without 9th bit (128 + 127 = 255 -> 9'b0_1111_1111)
        a = 8'd128; b = 8'd127; #20;

        // Case 5: Alternating bit patterns (85 + 170 = 255 -> 01010101 + 10101010)
        a = 8'h55;  b = 8'hAA;  #20;

        // Case 6: Asymmetric large + small (250 + 5 = 255, then 250 + 6 = 256)
        a = 8'd250; b = 8'd5;   #20;
        a = 8'd250; b = 8'd6;   #20;

        // Case 7: Maximum possible inputs (255 + 255 = 510 -> 9'b1_1111_1110)
        a = 8'd255; b = 8'd255; #20;

        // Case 8: Return to zero (checks that registers clear cleanly)
        a = 8'd0;   b = 8'd0;   #20;

        $finish;
    end
endmodule
    