//===========================================================
// Testbench for Parameterized Clock Divider
//===========================================================
`timescale 1ns / 1ps

module tb_clock_divider;

    // Testbench signals
    reg clk_in_div;
    reg reset_div;
    wire clk_out_div;

    // Use a small divider for simulation
    // (e.g., DIV_FACTOR = 10 -> output toggles every 5 clock cycles)
    localparam DIV_FACTOR_TB = 10;

    // Instantiate the clock divider
    clock_divider #(.DIV_FACTOR(DIV_FACTOR_TB)) uut (
        .clk_in_div(clk_in_div),
        .reset_div(reset_div),
        .clk_out_div(clk_out_div)
    );

    // Clock generation: 10 ns period (100 MHz)
    always #5 clk_in_div = ~clk_in_div;

    initial begin
        // Initialize
        clk_in_div = 0;
        reset_div = 1;

        // Hold reset for a bit
        #20 reset_div = 0;

        // Let it run for a while
        #200 $finish;
    end

endmodule
