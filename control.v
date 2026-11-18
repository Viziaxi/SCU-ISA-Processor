`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/28/2026 08:26:11 PM
// Design Name: 
// Module Name: control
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


module control(instr, mem_read, mem_write, reg_write, mem_to_reg, alu_src, alu_ctrl, brj_ctrl);
    input [31:0] instr;
    output mem_read, mem_write, reg_write, mem_to_reg;
    output [1:0] alu_src;
    output [2:0] alu_ctrl;
    output [1:0] brj_ctrl;
    // THIS MODULE NEEDS A LOT OF WORK -- We need to draw out the pipeline first so we can confirm each instr works before even creating control (imm_gen is fine).

    wire [3:0] opcode;
    
    assign opcode = instr[31:28];

    assign reg_write = opcode[2];
    assign mem_to_reg = opcode == 4'b1110;
    assign mem_read = opcode == 4'b1110;
    assign mem_write = opcode == 4'b0011;

    assign alu_src[0] = opcode == 4'b1111;  // mux for PC/reg1
    assign alu_src[1] = opcode == 4'b1111 || opcode == 4'b0101;     // mux for reg2/imm

    assign alu_ctrl[2] = opcode[3:1] == 3'b010 || opcode == 4'b1111;    // add
    assign alu_ctrl[1] = opcode == 4'b0110;     // neg
    assign alu_ctrl[0] = opcode == 4'b0111;     // sub

    assign brj_ctrl[1] = opcode == 4'b1000 || opcode == 4'b1011; // upper bit if jump/brn
    assign brj_ctrl[0] = opcode[3:1] == 3'b100;                  // lower bit if jump/brz
endmodule
