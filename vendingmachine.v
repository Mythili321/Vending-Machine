`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/14/2025 08:24:27 PM
// Design Name: 
// Module Name: vendingmachine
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

module vending_machine(
  input clk,reset,
  input[1:0] coin,
  output reg product_dispense,
  output reg [2:0] return_change
);
  reg [2:0] amount;
  always @(posedge clk or posedge reset)
    begin
      if(reset)
        begin
          amount<=0;
          product_dispense<=0;
          return_change<=0;
        end
      else begin
        product_dispense<=0;
        return_change<=0;
        
        if(coin==2'b01)
          amount<=amount+1;
        else if (coin==2'b10)
          amount<=amount+2;
        if (amount>=5)
          begin
            product_dispense<=1;
            return_change<=amount-5;
            amount<=0;
          end
      end
    end
endmodule
        
