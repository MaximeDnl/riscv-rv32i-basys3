`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/21/2026 04:31:25 AM
// Design Name: 
// Module Name: regfile
// Project Name: riscv_basys3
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


module regfile(//Can in a same posedge read 2 register and write in 1
    input clk,
    input we, //Write Enable
    input [4:0] reg1, reg2, //Registers to read
    input [4:0] regd, //Destination register
    input [31:0] wd, //Write data, that have to be writed in regd
    output [31:0] rd1, rd2 //Readed value in reg1 & reg2
    );
    
    //Initialisation of every registers
    reg [31:0] tab_reg [0:31];
    
    assign rd1 = (reg1 == 5'b0) ? 32'b0 : tab_reg[reg1]; //Read the value in the register xreg1 if he is different of x0
    assign rd2 = (reg2 == 5'b0) ? 32'b0 : tab_reg[reg2]; //Same with reg2 
    
    always @(posedge clk) begin
        if (we) begin
            if (~(regd == 5'b0))
                tab_reg[regd] <= wd; //Write the data in the right register
        end
    end
endmodule
