`timescale 1ns / 1ps

module stopwatch_tb;

    //===========================================================
    // Testbench Signals
    //===========================================================
    reg clk;
    reg reset;
    reg btn_in;
    wire [3:0] count;

    //===========================================================
    // Instantiate Stopwatch (small DIV_FACTOR for simulation)
    //===========================================================
    stopwatch #(.DIV_FACTOR(4)) uut (
        .clk(clk),
        .reset(reset),
        .btn_in(btn_in),
        .count(count)
    );

    //===========================================================
    // Clock Generation (10ns period = 100 MHz)
    //===========================================================
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    //===========================================================
    // Stimulus
    //===========================================================
    initial begin
        // Create VCD file for GTKWave
        $dumpfile("stopwatch_tb.vcd");
        $dumpvars(0, stopwatch_tb);

        // Display header
        $display("Time\tReset\tBtn\tCount");

        // Initialize signals
        reset = 1;
        btn_in = 0;
        #20;

        // Release reset
        reset = 0;
        #20;

        // ------------------------------
        // Test Sequence
        // ------------------------------

        // 1. Start stopwatch (IDLE → RUN)
        press_button();
        #100;

        // 2. Pause stopwatch (RUN → PAUSE)
        press_button();
        #100;

        // 3. Resume stopwatch (PAUSE → RUN)
        press_button();
        #100;

        // 4. Reset
        reset = 1;
        #20;
        reset = 0;
        #100;

        // End simulation
        $finish;
    end

    //===========================================================
    // Button press task
    //===========================================================
    task press_button;
        begin
            btn_in = 1;
            #150;
            btn_in = 0;
        end
    endtask

    //===========================================================
    // Monitor Outputs
    //===========================================================
    initial begin
        $monitor("%0t\t%b\t%b\t%0d", $time, reset, btn_in, count);
    end

endmodule
