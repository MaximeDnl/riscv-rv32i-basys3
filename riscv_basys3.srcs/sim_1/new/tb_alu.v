`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 03:33:39 AM
// Design Name: 
// Module Name: tb_alu
// Project Name: riscv_basys3
// Target Devices: 
// Tool Versions: 
// Description: Test bench of the module "alu.v"
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_alu();

    reg  [31:0] a, b;
    reg  [3:0]  alu_ctrl;
    wire [31:0] result;
    wire        zero;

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
    
    //Initialisation
    alu uut (.a(a), .b(b), .alu_ctrl(alu_ctrl), .result(result), .zero(zero));
    
    initial begin
        //ADD : 10 + 5 = 15
        a = 32'd10; b = 32'd5; alu_ctrl = ADD_bin;
        #10;//Pause of 10ns
        $display("ADD  : %0d + %0d = %0d (zero=%b)", a, b, result, zero);

        //SUB : 10 - 5 = 5
        a = 32'd10; b = 32'd5; alu_ctrl = SUB_bin;
        #10;
        $display("SUB  : %0d - %0d = %0d (zero=%b)", a, b, result, zero);

        //SUB (test du flag zero) : 5 - 5 = 0
        a = 32'd5; b = 32'd5; alu_ctrl = SUB_bin;
        #10;
        $display("SUB0 : %0d - %0d = %0d (zero=%b -> attendu: 1)", a, b, result, zero);

        //AND, OR, XOR
        a = 32'h0000_00F0; b = 32'h0000_003C;
        alu_ctrl = AND_bin; #10;
        $display("AND  : %h & %h = %h (attendu: 00000030)", a, b, result);

        alu_ctrl = OR_bin;  #10;
        $display("OR   : %h | %h = %h (attendu: 000000fc)", a, b, result);

        alu_ctrl = XOR_bin; #10;
        $display("XOR  : %h ^ %h = %h (attendu: 000000cc)", a, b, result);

        //SLL : 1 << 4 = 16 (0x10)
        a = 32'h0000_0001; b = 32'd4; alu_ctrl = SLL_bin;
        #10;
        $display("SLL  : %h << %0d = %h (attendu: 00000010)", a, b[4:0], result);

        //SRL (logique) : 0x80000000 >> 4 = 0x08000000
        a = 32'h8000_0000; b = 32'd4; alu_ctrl = SRL_bin;
        #10;
        $display("SRL  : %h >> %0d = %h (attendu: 08000000)", a, b[4:0], result);

        //SRA (arithmétique) : 0x80000000 >>> 4 = 0xF8000000
        a = 32'h8000_0000; b = 32'd4; alu_ctrl = SRA_bin;
        #10;
        $display("SRA  : %h >>> %0d = %h (attendu: f8000000)", a, b[4:0], result);

        //SLT (signé) : -1 < 1 -> 1
        a = -32'sd1; b = 32'd1; alu_ctrl = SLT_bin;
        #10;
        $display("SLT  : -1 < 1 = %0d (attendu: 1)", result);

        //SLTU (non-signé) : 0xFFFFFFFF < 1 -> 0
        a = 32'hFFFF_FFFF; b = 32'd1; alu_ctrl = SLTU_bin;
        #10;
        $display("SLTU : %h < %0d = %0d (attendu: 0)", a, b, result);

        $display("END");
        $finish;
    end
    
endmodule
