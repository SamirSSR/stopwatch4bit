//===========================================================
// Stopwatch Top Module (with FSM, Clock Divider, Debounce, and Counter)
//===========================================================
module stopwatch #(
    parameter DIV_FACTOR = 10 // for simulation; use 100000000 for real FPGA
)(
    input  wire clk,          // System clock input
    input  wire reset,        // Active-high reset
    input  wire btn_in,       // Noisy push button input
    output wire [3:0] count   // 4-bit counter output
);

    //===========================================================
    // Internal signals
    //===========================================================
    wire slow_clk;            // Divided clock
    wire btn_debounced;       // Debounced button
    wire enable;              // FSM output: counter enable

    //===========================================================
    // Clock Divider Instance
    //===========================================================
    clock_divider #(
        .DIV_FACTOR(DIV_FACTOR)
    ) clk_div_inst (
        .clk_in_div(clk),
        .reset_div(reset),
        .clk_out_div(slow_clk)
    );

    //===========================================================
    // Debounce Module Instance
    //===========================================================
    debounce_sw debounce_inst (
        .clk_sw(clk),             // Use system clock for debouncing
        .btn_in_sw(btn_in),       // Noisy input button
        .btn_out_sw(btn_debounced)// Debounced pulse output
    );

    //===========================================================
    // FSM Controller for Start / Pause / Reset
    //===========================================================
    fsm_controller fsm_inst (
        .clk(clk),
        .reset(reset),
        .btn(btn_debounced),
        .enable(enable)
    );

    //===========================================================
    // 4-bit Counter Instance
    //===========================================================
    counter_4bit counter_inst (
        .clk_counter(slow_clk),
        .reset_counter(reset),
        .enable(enable),
        .count(count)
    );

endmodule


