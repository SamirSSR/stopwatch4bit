//===========================================================
// 4-bit Counter with Enable
//===========================================================
module counter_4bit (
    input  wire clk_counter,       // Clock input
    input  wire reset_counter,     // Active-high synchronous reset
    input  wire enable,    // Enable signal
    output reg  [3:0] count // 4-bit counter output
);
    initial count = 4'b0000;
    always @(posedge clk_counter) begin
        if (reset_counter)
            count <= 4'b0000;          // Reset to 0
        else if (enable)
            count <= count + 1'b1;     // Increment when enabled
    end

endmodule
