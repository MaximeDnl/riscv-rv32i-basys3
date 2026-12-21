`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/20/2026 02:50:07 PM
// Design Name: 
// Module Name: alu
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


module alu( //Implement all the operators
    input [31:0] a, b,
    input [3:0] alu_ctrl, //To select the operator
    output reg [31:0] result,
    output zero //Equals 1 if result = 0, 1 else
    );
    
    //Definition of the binary code of each operator
    localparam ADD_bin = 4'b0000; // a + b
    localparam SUB_bin = 4'b0001; // a - b
    localparam AND_bin = 4'b0010; // a & b
    localparam OR_bin = 4'b0011; // a | b
    localparam XOR_bin = 4'b0100; // a ^ b
    localparam SLL_bin = 4'b0101; // shift a on b[4:0] bits on the left
    localparam SRL_bin = 4'b0110; // shift a on b[4:0] bits on the right
    localparam SRA_bin = 4'b0111; // shift a on b[4:0] bits on the right keeping the signed bit
    localparam SLT_bin = 4'b1000; // result = (a < b) (with signed numbers)
    localparam SLTU_bin = 4'b1001; // result = (a < b) (with unsigned numbers)
    
    assign zero = (result == 32'b0) ? 1'b1 : 1'b0;
    
    always @(*) begin
        case (alu_ctrl)
            ADD_bin : result = a + b;
            SUB_bin : result = a - b;
            AND_bin : result = a & b;
            OR_bin : result = a | b;
            XOR_bin : result = a ^ b;
            SLL_bin : result = a << b[4:0];
            SRL_bin : result = a >> b[4:0];
            SRA_bin : result = $signed(a) >>> b[4:0];
            SLT_bin : result = {31'b0, ($signed(a) < $signed(b))};
            SLTU_bin : result = {31'b0, (a < b)};
            default : result = 32'b0;
        endcase 
    end
    
endmodule
