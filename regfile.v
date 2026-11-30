`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/15/2026 02:26:53 PM
// Design Name: 
// Module Name: regfile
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


module regfile(
    input clk, wrt,
    input [5:0] rs, rt, rd,
    input [31:0] data_in,
    output reg [31:0] rs_out, rt_out
    );

reg [31:0] data [63:0];

always @ (posedge clk) begin
    // write first so an instruction in ID reads the value WB is writing this cycle
    if (wrt)
        data[rd] = data_in;

    rs_out = data[rs];
    rt_out = data[rt];
end

// start with all registers zeroed so simulation has no X values
integer i;
initial begin
    for (i = 0; i < 64; i = i + 1) begin
        data[i] = 32'd0;
    end
end

endmodule
