`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/21/2026 06:54:40 AM
// Design Name: 
// Module Name: control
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


module control(//Initiate all the different variable depending on the value of the opcode
    input [6:0] opcode,
    input [2:0] funct3,
    input funct7_5,
    output reg reg_write,        // Enable writing to regfile
    output reg mem_write,        // Enable writing to dmem (SW)
    output reg alu_src,          // 0: rs2, 1: imm (ALU B input)
    output reg [1:0] result_src, // 00: ALU, 01: dmem, 10: PC+4, 11: imm
    output reg branch,           // Conditional jump (BEQ, BNE...)
    output reg jump,             // Unconditional jump (JAL, JALR)
    output reg [3:0] alu_ctrl    // Operation code for the ALU
    );
    
    // Same ALU codes as in alu.v
    localparam ADD_bin  = 4'b0000;
    localparam SUB_bin  = 4'b0001;
    localparam AND_bin  = 4'b0010;
    localparam OR_bin   = 4'b0011;
    localparam XOR_bin  = 4'b0100;
    localparam SLL_bin  = 4'b0101;
    localparam SRL_bin  = 4'b0110;
    localparam SRA_bin  = 4'b0111;
    localparam SLT_bin  = 4'b1000;
    localparam SLTU_bin = 4'b1001;

    always @(*) begin
        // Default values (anti-latch)
        reg_write  = 1'b0;
        mem_write  = 1'b0;
        alu_src    = 1'b0;
        result_src = 2'b00;
        branch     = 1'b0;
        jump       = 1'b0;
        alu_ctrl   = ADD_bin;

        case (opcode)
            // Type R (ADD, SUB, AND, OR, XOR, SLL, SRL, SRA, SLT, SLTU)
            7'b0110011: begin
                reg_write = 1'b1;
                case (funct3)
                    3'b000: alu_ctrl = funct7_5 ? SUB_bin : ADD_bin;
                    3'b001: alu_ctrl = SLL_bin;
                    3'b010: alu_ctrl = SLT_bin;
                    3'b011: alu_ctrl = SLTU_bin;
                    3'b100: alu_ctrl = XOR_bin;
                    3'b101: alu_ctrl = funct7_5 ? SRA_bin : SRL_bin;
                    3'b110: alu_ctrl = OR_bin;
                    3'b111: alu_ctrl = AND_bin;
                endcase
            end

            // Type I ALU (ADDI, ANDI, ORI, XORI, SLLI, SRLI, SRAI, SLTI, SLTIU)
            7'b0010011: begin
                reg_write = 1'b1;
                alu_src   = 1'b1;
                case (funct3)
                    3'b000: alu_ctrl = ADD_bin; // No SUBI in RISC-V
                    3'b001: alu_ctrl = SLL_bin;
                    3'b010: alu_ctrl = SLT_bin;
                    3'b011: alu_ctrl = SLTU_bin;
                    3'b100: alu_ctrl = XOR_bin;
                    3'b101: alu_ctrl = funct7_5 ? SRA_bin : SRL_bin;
                    3'b110: alu_ctrl = OR_bin;
                    3'b111: alu_ctrl = AND_bin;
                endcase
            end

            // LW (Load Word)
            7'b0000011: begin
                reg_write  = 1'b1;
                alu_src    = 1'b1;
                result_src = 2'b01;
                alu_ctrl   = ADD_bin;
            end

            // SW (Store Word)
            7'b0100011: begin
                mem_write = 1'b1;
                alu_src   = 1'b1;
                alu_ctrl  = ADD_bin;
            end

            // Type B (BEQ, BNE, BLT, BGE, BLTU, BGEU)
            7'b1100011: begin
                branch = 1'b1;
                case (funct3)
                    3'b000, 3'b001: alu_ctrl = SUB_bin;  // BEQ, BNE
                    3'b100, 3'b101: alu_ctrl = SLT_bin;  // BLT, BGE
                    3'b110, 3'b111: alu_ctrl = SLTU_bin; // BLTU, BGEU
                    default:        alu_ctrl = SUB_bin;
                endcase
            end

            // JAL
            7'b1101111: begin
                reg_write  = 1'b1;
                result_src = 2'b10;
                jump       = 1'b1;
            end

            // JALR
            7'b1100111: begin
                reg_write  = 1'b1;
                alu_src    = 1'b1;
                result_src = 2'b10;
                jump       = 1'b1;
                alu_ctrl   = ADD_bin;
            end

            // LUI
            7'b0110111: begin
                reg_write  = 1'b1;
                alu_src    = 1'b1;
                result_src = 2'b11;
            end

            default: ;
        endcase
    end
endmodule
