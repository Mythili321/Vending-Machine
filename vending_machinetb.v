`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/14/2025 08:37:54 PM
// Design Name: 
// Module Name: vending_machinetb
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


module vending_machinetb;
  reg [1:0] coin;
  reg clk,reset;
  wire product_dispense;
  wire [2:0] return_change;
  vending_machine dut(.clk(clk), .reset(reset), .coin(coin), .product_dispense(product_dispense), .return_change(return_change));
  initial begin
    clk=0;
    forever #5 clk=~clk;
  end
  initial begin
    reset=1;
    coin=0;
    #10 reset=0;
    #10 coin=2'b10;
   #10 coin=2'b00;
    #10 coin=2'b10;
   #10 coin=2'b00;
   #10 coin=2'b10;
   #10 coin=2'b00;
    #10 $finish;
  end
endmodule