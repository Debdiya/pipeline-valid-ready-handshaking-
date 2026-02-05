`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/05/2026 03:02:31 PM
// Design Name: 
// Module Name: pipeline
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


module pipeline #(parameter int data_width=32)(
input clk,
input reset,

//input interface
input logic [(data_width-1):0]data_in,
input logic valid_in,input logic ready_out,

//output interface
    output logic [(data_width-1):0]data_out,output logic valid_out,output logic ready_in
    );
   logic [(data_width-1):0] temp_reg;
   logic valid_reg;
  
  
  //input ready when valid input is not present or next stage can accept data
  assign ready_in=(~valid_reg || ready_out);
  
  assign valid_out=valid_reg;
      //output ready when temp reg has valid data
  assign data_out=temp_reg;
  

    always@(posedge clk or negedge reset)
    if (~reset)
    valid_reg<=1'b0;
    //when data is valid and ready, input data is stored in temporary 
    else begin
    if(valid_in && ready_in)begin
    temp_reg<=data_in;
    valid_reg<=1'b1;
    end
    else if(ready_out && valid_reg)
    valid_reg<=1'b0;
    end

endmodule
