`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel 
// 
// Create Date: 12/21/2026 06:02:14 AM
// Design Name: 
// Module Name: dmem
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


module dmem(// Contain the RAM, Writing and Reading
    input clk,
    input we, //Write Enable
    input [31:0] addr,
    input [31:0] wd,
    output [31:0] rd
    );
    
    reg [31:0] mem [0:255];
    
    assign rd = mem[addr[9:2]];
    
    always @(posedge clk) begin
        if (we)
            mem[addr[9:2]] <= wd;
    end
endmodule
