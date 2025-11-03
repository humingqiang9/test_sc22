// Testbench for D-FlipFlop
`timescale 1ns/1ps

module dff_testbench;
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-FlipFlop module
  // Assuming the DFF module has inputs: clk, reset, d and outputs: q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns to get 10ns period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    reset = 0;
    
    // Test various input combinations
    #15;
    d = 1;  // Set D to 1
    #20;
    d = 0;  // Set D to 0
    #20;
    d = 1;  // Set D to 1 again
    #20;
    d = 0;  // Set D to 0 again
    
    // Test reset functionality
    #15;
    reset = 1;  // Apply reset
    #10;
    reset = 0;  // Remove reset
    d = 1;      // Set D to 1 after reset
    
    // Continue for a few more clock cycles
    #30;
    
    // End simulation
    $display("Test completed");
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", 
             $time, clk, reset, d, q, q_bar);
  end
  
endmodule