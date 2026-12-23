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
    
    //control module inputs
    wire [6:0] opcode;
    assign opcode = instr[6:0];
    
    wire [2:0] funct3;
    assign funct3 = instr[14:12];
    
    wire funct7_5;
    assign funct7_5 = instr[30];
    
    //Multiplexors
    
    //Calculus of pc + 4 & pc + imm
    wire [31:0] pc_plus_4, pc_plus_imm;
    assign pc_plus_4 = pc_out + 32'd4;
    assign pc_plus_imm = pc_out + imm;
    
    //Decide what's the next pc
    wire [31:0] pc_next;
    assign pc_next = ((opcode == 7'b1100111) & (funct3 == 3'b000)) ? {alu_result[31:1], 1'b0} : jump ? pc_plus_imm : (branch & alu_zero) ? pc_plus_imm : pc_plus_4;
    
    //What's going into the b port of the ALU
    wire [31:0] b_alu;
    assign b_alu = (alu_src == 1'b0) ? regfile_rd2 : imm;
    
    //Decide what have to be writed in regfile
    wire [31:0] wd;
    assign wd =  (result_src == 2'b00) ? alu_result :
                 (result_src == 2'b01) ? dmem_rd    :
                 (result_src == 2'b10) ? pc_plus_4  :
                                         imm;                              
    
    
    //Initialisation of the alu module
    alu alu_mod1 (.a(regfile_rd1),
                  .b(b_alu),
                  .alu_ctrl(alu_ctrl),
                  .result(alu_result), 
                  .zero(alu_zero));
                  
    //Initialisation of the regfile module
    regfile regfile_mod1 (.clk(clk),
                          .we(reg_write),
                          .reg1(instr[19:15]),
                          .reg2(instr[24:20]),
                          .regd(instr[11:7]),
                          .wd(wd),
                          .rd1(regfile_rd1),
                          .rd2(regfile_rd2));
                          
    //Initialisation of the imem module
    imem imem_mod1 (.addr(pc_out), 
                    .instr(instr));
                    
    //Initialisation of the imm_gen module
    imm_gen imm_gen_mod1 (.instr(instr),
                          .imm(imm));
                          
    //Initialisation of the dmem module
    dmem dmem_mod1 (.clk(clk),
                    .we(mem_write),
                    .addr(alu_result),
                    .wd(regfile_rd2),
                    .rd(dmem_rd));
                    
    //Initialisation of the pc module
    pc pc_mod1 (.clk(clk),
                .rst(rst),
                .pc_next(pc_next),
                .pc(pc_out));
    
    //Initiation of the control module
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
