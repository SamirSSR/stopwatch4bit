//===========================================================
// Testbench for 4-bit Counter with Enable
//===========================================================
`timescale 1ns / 1ps

module tb_counter_4bit;
    reg clk_counter;
    reg reset_counter;
    reg enable;
    wire [3:0] count;

    // Instantiate the counter
    counter_4bit uut (
        .clk_counter(clk_counter),
        .reset_counter(reset_counter),
        .enable(enable),
        .count(count)
    );

    // Clock generation: 10 ns period (100 MHz)
    always #5 clk_counter = ~clk_counter;

    initial begin
        // Initialize signals
        clk_counter = 0;
        reset_counter = 1;
        enable = 0;

        // Reset pulse
        #10 reset_counter = 0;

        // Enable counting
        #10 enable = 1;

        // Run for some cycles
        #160 enable = 0;

        // Re-enable after pause
        #40 enable = 1;

        // Run a bit more
        #100 $finish;
    end
endmodule
