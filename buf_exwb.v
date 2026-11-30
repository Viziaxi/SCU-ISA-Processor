`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2026 03:09:26 PM
// Design Name: 
// Module Name: buf_exmem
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


module buf_exwb(
    input clk, reset,
    input [31:0] mem_in,
    input [31:0] alu_res_in,
    input [5:0] rd_in,
    input reg_write_in,
    input mem_to_reg_in,
    output reg [31:0] mem_out,
    output reg [31:0] alu_res_out,
    output reg [5:0] rd_out,
    output reg reg_write_out,
    output reg mem_to_reg_out
    );

always @ (negedge clk) begin
    if (reset) begin
        mem_out <= 32'd0;
        alu_res_out <= 32'd0;
        rd_out <= 6'd0;
        reg_write_out <= 1'b0;
        mem_to_reg_out <= 1'b0;
    end else begin
        mem_out <= mem_in;
        alu_res_out <= alu_res_in;
        rd_out <= rd_in;
        reg_write_out <= reg_write_in;
        mem_to_reg_out <= mem_to_reg_in;
    end
end

endmodule
