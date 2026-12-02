`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2026 03:05:33 PM
// Design Name: 
// Module Name: buf_idex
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


module buf_idex(
    input clk, reset,
    input [31:0] pc_in,
    input [31:0] xrs_in,
    input [31:0] xrt_in,
    input [5:0] rs_in,
    input [5:0] rt_in,
    input [5:0] rd_in,
    input [31:0] imm_in,
    input [2:0] alu_ctrl_in,
    input [1:0] alu_src_in,
    input mem_read_in,
    input mem_write_in,
    input reg_write_in,
    input mem_to_reg_in,
    output reg [31:0] pc_out,
    output reg [31:0] xrs_out,
    output reg [31:0] xrt_out,
    output reg [5:0] rs_out,
    output reg [5:0] rt_out,
    output reg [5:0] rd_out,
    output reg [31:0] imm_out,
    output reg [2:0] alu_ctrl_out,
    output reg [1:0] alu_src_out,
    output reg mem_read_out,
    output reg mem_write_out,
    output reg reg_write_out,
    output reg mem_to_reg_out
    );

always @ (negedge clk) begin
    if (reset) begin
        pc_out <= 32'd0;
        xrs_out <= 32'd0;
        xrt_out <= 32'd0;
        imm_out <= 32'd0;
        rs_out <= 6'd0;
        rt_out <= 6'd0;
        rd_out <= 6'd0;
        alu_ctrl_out <= 3'd0;
        alu_src_out <= 2'd0;
        mem_read_out <= 1'b0;
        mem_write_out <= 1'b0;
        reg_write_out <= 1'b0;
        mem_to_reg_out <= 1'b0;
    end else begin
        pc_out <= pc_in;
        xrs_out <= xrs_in;
        xrt_out <= xrt_in;
        imm_out <= imm_in;
        rs_out <= rs_in;
        rt_out <= rt_in;
        rd_out <= rd_in;
        alu_ctrl_out <= alu_ctrl_in;
        alu_src_out <= alu_src_in;
        mem_read_out <= mem_read_in;
        mem_write_out <= mem_write_in;
        reg_write_out <= reg_write_in;
        mem_to_reg_out <= mem_to_reg_in;
    end
end

endmodule
