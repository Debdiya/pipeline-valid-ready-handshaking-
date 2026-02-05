`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/05/2026 05:03:26 PM
// Design Name: 
// Module Name: pipeline_tb1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module pipeline_tb1;

  logic clk;
  logic reset;

  logic [31:0] data_in;
  logic valid_in;
  logic ready_out;

  logic [31:0] data_out;
  logic valid_out;
  logic ready_in;

  // Instantiate DUT
  pipeline dut (
    .clk(clk),
    .reset(reset),
    .data_in(data_in),
    .valid_in(valid_in),
    .ready_out(ready_out),
    .data_out(data_out),
    .valid_out(valid_out),
    .ready_in(ready_in)
  );

  
  always #5 clk = ~clk;

  initial begin
    clk = 0;
    reset = 0;
    valid_in = 0;
    ready_out = 1;
    data_in = 0;

    #20 reset = 1;

    #10 valid_in = 1;
        data_in = 32'hA5A5;

    #10 valid_in = 0;

    #100 $finish;
  end

endmodule
