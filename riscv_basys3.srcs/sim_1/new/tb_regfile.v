`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 04:57:39 AM
// Design Name: 
// Module Name: tb_regfile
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


module tb_regfile();
    
    //Initialisation of each variable
    reg clk;
    reg we; //Write Enable
    reg [4:0] reg1, reg2; //Registers to read
    reg [4:0] regd; //Destination register
    reg [31:0] wd; //Write data, that have to be writed in regd
    wire [31:0] rd1, rd2; //Readed value in reg1 & reg2
    
    regfile tb (.clk(clk), .we(we), .reg1(reg1), .reg2(reg2), .regd(regd), .wd(wd), .rd1(rd1), .rd2(rd2));
    
    //Creation of a clk for the testbench
    initial clk = 1'b0;
    always #5
        clk = ~clk;
    
    
    initial begin //Tests
        //Normal writing (write 42 in x1)
        we = 1'b1; regd = 5'b00001; wd = 32'd42;
        #10; //Wait 1 posedge
        reg1 = 5'b00001;
        #10;
        $display("Normal Writing : value in x1 -> %0d (normally 42)", rd1);
        
        //Write in x0 (ignore it)
        we = 1'b1; regd = 5'b00000; wd = 32'd99;
        #10; //Wait 1 posedge
        reg1 = 5'b00000;
        #10;
        $display("Write in x0 : value in x0 -> %0d (normally 0)", rd1);
        
        // Write disabled (x1 must stay 42)
        we = 1'b0; regd = 5'b00001; wd = 32'd123;
        #10; // Wait 1 posedge
        reg1 = 5'b00001;
        #10;
        $display("Write disabled : value in x1 -> %0d (normally 42)", rd1);

        // Double simultaneous read (write 7 in x2, then read x1 and x2)
        we = 1'b1; regd = 5'b00010; wd = 32'd7;
        #10; // Wait 1 posedge
        we = 1'b0; reg1 = 5'b00001; reg2 = 5'b00010;
        #10;
        $display("Double read : x1 -> %0d (42) | x2 -> %0d (7)", rd1, rd2);

        $display("END");
        $finish;
    
    end
    
endmodule
