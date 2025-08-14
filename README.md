# Vending Machine (Verilog)

##  Overview
This project is a **Vending Machine** implemented in Verilog HDL.  
The vending machine accepts **₹1** and **₹2** coins.  
When the total inserted amount reaches **₹5**, the machine:
- Dispenses a product
- If more than ₹5 is inserted, it also returns the change
- 
The design is tested with a Verilog testbench and simulated in **Vivado**.

## Features
- Accepts ₹1 and ₹2 coins as input
- Tracks the total inserted amount
- Dispenses product automatically when ₹5 or more is reached
- Returns extra amount as change if more than ₹5 is inserted
- Reset functionality to clear all transactions
- Fully synchronous design with clock and asynchronous reset
