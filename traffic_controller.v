
module traffic_controller(
    input clk,
    input rst,
    output reg [2:0] roadA,
    output reg [2:0] roadB,
    output [1:0] state_debug,
    output [3:0] timer_debug
);

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

reg [1:0] state,next_state;
reg [3:0] timer;
assign state_debug = state;
assign timer_debug = timer;

// State Register
always @(posedge clk or posedge rst)
begin
    if(rst)
        state <= S0;
    else
        state <= next_state;
end

// Timer
always @(posedge clk or posedge rst)
begin
    if(rst)
        timer <= 0;
    else if(state != next_state)
        timer <= 0;
    else
        timer <= timer + 1;
end

// Next State Logic
always @(*)
begin
    case(state)
        S0: next_state = (timer >= 10)?S1:S0;
        S1: next_state = (timer >= 3)?S2:S1;
        S2: next_state = (timer >= 10)?S3:S2;
        S3: next_state = (timer >= 3)?S0:S3;
        default: next_state = S0;
    endcase
end

// Outputs
always @(*)
begin
    case(state)

        S0:
        begin
            roadA = 3'b001;
            roadB = 3'b100;
        end

        S1:
        begin
            roadA = 3'b010;
            roadB = 3'b100;
        end

        S2:
        begin
            roadA = 3'b100;
            roadB = 3'b001;
        end

        S3:
        begin
            roadA = 3'b100;
            roadB = 3'b010;
        end

    endcase
end

endmodule
