//===========================================================
// Clock Divider with Parameterizable Division Factor
//===========================================================
module clock_divider #(
    parameter DIV_FACTOR = 100000000  // Default divide by 100M (e.g., 100 MHz → 1 Hz)
)(
    input  wire clk_in_div,   // Input clock
    input  wire reset_div,    // Active-high reset
    output reg  clk_out_div   // Divided clock output
);

    // Internal counter
    reg [$clog2(DIV_FACTOR)-1:0] counter_div;

    always @(posedge clk_in_div or posedge reset_div) begin
        if (reset_div) begin
            counter_div <= 0;
            clk_out_div <= 0;
        end else begin
            if (counter_div == (DIV_FACTOR/2 - 1)) begin
                clk_out_div <= ~clk_out_div; // Toggle output
                counter_div <= 0;             // Reset counter
            end else begin
                counter_div <= counter_div + 1'b1; // Increment
            end
        end
    end

endmodule
