// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with Red, Yellow, and Green lights
// States: RED -> GREEN -> YELLOW -> RED (cycle repeats)

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // Reset signal (active high)
    output reg [2:0] lights // Output: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    parameter RED    = 3'b100;  // Bit 2 set
    parameter GREEN  = 3'b001;  // Bit 0 set
    parameter YELLOW = 3'b010;  // Bit 1 set
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] counter; // 24-bit counter for longer timing periods
    parameter RED_TIME    = 24'd5000000;   // Time for red light (in clock cycles)
    parameter GREEN_TIME  = 24'd4000000;   // Time for green light (in clock cycles)
    parameter YELLOW_TIME = 24'd1000000;   // Time for yellow light (in clock cycles)
    
    // Sequential logic: state transition and counter
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            
            case (current_state)
                RED: begin
                    if (counter < RED_TIME - 1)
                        counter <= counter + 1;
                    else
                        counter <= 24'd0;
                end
                GREEN: begin
                    if (counter < GREEN_TIME - 1)
                        counter <= counter + 1;
                    else
                        counter <= 24'd0;
                end
                YELLOW: begin
                    if (counter < YELLOW_TIME - 1)
                        counter <= counter + 1;
                    else
                        counter <= 24'd0;
                end
                default: counter <= 24'd0;
            endcase
        end
    end
    
    // Combinational logic: determine next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (counter >= RED_TIME - 1)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            GREEN: begin
                if (counter >= GREEN_TIME - 1)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            YELLOW: begin
                if (counter >= YELLOW_TIME - 1)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            default: next_state = RED; // Safe default
        endcase
    end
    
    // Output logic: set light outputs based on current state
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100; // Red light ON (bit 2)
            GREEN:  lights = 3'b001; // Green light ON (bit 0) 
            YELLOW: lights = 3'b010; // Yellow light ON (bit 1)
            default: lights = 3'b100; // Default to red
        endcase
    end
    
endmodule

// Testbench for the traffic light FSM
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 time unit period
    end
    
    // Initialize and run simulation
    initial begin
        // Initialize signals
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while
        #50000000; // Run for a long time to see multiple cycles
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t, Reset: %b, Lights: %b (R=%b, Y=%b, G=%b)", 
                 $time, reset, lights, lights[2], lights[1], lights[0]);
    end
    
endmodule