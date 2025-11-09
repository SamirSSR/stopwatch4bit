//===========================================================
// FSM Controller Module
//===========================================================
module fsm_controller(
    input  wire clk,
    input  wire reset,
    input  wire btn,
    output reg  enable
);

    // State encoding
    typedef enum logic [1:0] {
        IDLE   = 2'b00,
        RUN    = 2'b01,
        PAUSE  = 2'b10
    } state_t;

    state_t current_state, next_state;

    //===========================================================
    // State Transition Logic
    //===========================================================
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    //===========================================================
    // Next State Logic
    //===========================================================
    always @(*) begin
        next_state = current_state; // default
        case (current_state)
            IDLE:  if (btn) next_state = RUN;
            RUN:   if (btn) next_state = PAUSE;
            PAUSE: if (btn) next_state = RUN;
            default: next_state = IDLE;
        endcase
    end

    //===========================================================
    // Output Logic
    //===========================================================
    always @(*) begin
        case (current_state)
            IDLE:   enable = 1'b0;
            RUN:    enable = 1'b1;
            PAUSE:  enable = 1'b0;
            default: enable = 1'b0;
        endcase
    end

endmodule
