//===========================================================
// Debounce Module (Simulation Friendly)
//===========================================================
module debounce_sw (
    input  wire clk_sw,        // Use system clock (not divided)
    input  wire btn_in_sw,     // Noisy input
    output reg  btn_out_sw     // Debounced output
);
    reg [1:0] counter_sw;      // Smaller counter for sim speed
    reg btn_sync_0_sw, btn_sync_1_sw;

    // Initialize registers (important for simulation)
    initial begin
        counter_sw   = 2'b00;
        btn_sync_0_sw = 1'b0;
        btn_sync_1_sw = 1'b0;
        btn_out_sw    = 1'b0;
    end

    // Synchronize input to avoid metastability
    always @(posedge clk_sw) begin
        btn_sync_0_sw <= btn_in_sw;
        btn_sync_1_sw <= btn_sync_0_sw;
    end

    // Simple debounce logic
    always @(posedge clk_sw) begin
        if (btn_sync_1_sw == btn_out_sw) begin
            counter_sw <= 0;
        end else begin
            counter_sw <= counter_sw + 1'b1;
            if (counter_sw == 2'b11) begin
                btn_out_sw <= btn_sync_1_sw;
                counter_sw <= 0;
            end
        end
    end
endmodule
