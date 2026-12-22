`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel 
// 
// Create Date: 12/21/2026 07:51:03 AM
// Design Name: 
// Module Name: top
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


module top(
    input clk,
    input rst
    );
    
    //Declaration of each wire of the processor
   
    wire [31:0] addr; //Address of the next instruction
    
    //alu module outputs
    wire [31:0] alu_result;
    wire alu_zero;
    
    //regfile module outputs
    wire [31:0] regfile_rd1, regfile_rd2;
    
    //imem module output
    wire [31:0] instr;
    
    //imm_gen module output
    wire [31:0] imm;
    
    //dmem module output
    wire [31:0] dmem_rd;
    
    //pc module output
    wire [31:0] pc_out;
    
    //control module outputs
    wire reg_write;        // Enable writing to regfile
    wire mem_write;       // Enable writing to dmem (SW)
    wire alu_src;         // 0: rs2, 1: imm (ALU B input)
    wire [1:0] result_src;// 00: ALU, 01: dmem, 10: PC+4, 11: imm
    wire branch;          // Conditional jump (BEQ, BNE...)
    wire jump;            // Unconditional jump (JAL, JALR)
    wire [3:0] alu_ctrl;  // Operation code for the ALU
    
    wire [31:0] rs1, rs2;
    
    
    
    //Calculus of pc + 4 & pc + imm
    wire [31:0] pc_plus_4, pc_plus_imm;
    assign pc_plus_4 = pc_out + 32'd4;
    assign pc_plus_imm = pc_out + imm;
    
    
    //Multiplexors
    
    //What's going into the b port of the ALU
    wire [31:0] b_alu;
    assign b_alu = (alu_src == 1'b0) ? rs2 : imm;
    
    //Decide what have to be writed in regfile
    wire [31:0] wd;
    assign wd =  (result_src == 2'b00) ? alu_result :
                 (result_src == 2'b01) ? dmem_rd    :
                 (result_src == 2'b10) ? pc_plus_4  :
                                         imm;
                                         
    //Decide what's the next pc
    //TODO                                    
    
    
    //Initiation of the control module
    wire [6:0] opcode;
    assign opcode = instr[6:0];
    
    wire [2:0] funct3;
    assign funct3 = instr[14:12];
    
    wire funct7_5;
    assign funct7_5 = instr[30];
    
    control control_mod1 (.opcode(opcode), 
                          .funct3(funct3), 
                          .funct7_5(funct7_5), 
                          .reg_write(reg_write), 
                          .mem_write(mem_write),
                          .alu_src(alu_src),
                          .result_src(result_src),
                          .branch(branch),
                          .jump(jump),
                          .alu_ctrl(alu_ctrl)
                          );   
endmodule
