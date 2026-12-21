`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/21/2026 06:22:03 AM
// Design Name: 
// Module Name: imm_gen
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


module imm_gen(//Trasform the immediate into a 32 bits number to enter into the ALU correctly
    input [31:0] instr,
    output reg [31:0] imm
    );
    
    always @(*) begin
        case (instr[6:0]) //There is 5 differents types of instruction, so 5 differents type to define imm
            7'b0010011, 7'b0000011, 7'b1100111 : imm = {{20{instr[31]}}, instr[31:20]};// I
            7'b0100011 : imm = {{20{instr[31]}}, instr[31:25], instr[11:7]}; // S
            7'b1100011 : imm = {{20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0}; //B
            7'b0110111, 7'b0010111 : imm = {instr[31:12], 12'b0}; //U
            7'b1101111 : imm = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0}; //J
            default    : imm = 32'b0;
        endcase
    end
endmodule
