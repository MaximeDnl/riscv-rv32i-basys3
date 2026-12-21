`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/21/2026 05:25:58 AM
// Design Name: 
// Module Name: pc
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


module pc( //Remind the address of the current instruction, and of the next one
    input clk,
    input rst, //Reset
    input [31:0] pc_next, //Next address
    output reg [31:0] pc //Current address
    );
    
    always @(posedge clk) begin
        if (rst)
            pc <= 32'b0;
        else
            pc <= pc_next;
    end
endmodule
