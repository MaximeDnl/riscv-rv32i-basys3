`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Himself B)
// Engineer: Maxime Daniel
// 
// Create Date: 12/21/2026 05:34:30 AM
// Design Name: 
// Module Name: imem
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


module imem(//Contain the code of the program, in reading only (ROM)
    input [31:0] addr,
    output [31:0] instr
    );
    
    reg [31:0] mem [0:255];//Memory
    
    initial begin //Initiate the memory with what's inside the file program.mem
        $readmemh("program.mem", mem);
    end
    
    assign instr = mem[addr[9:2]];//addr[9:2] due to the nature of pc
    
endmodule
