`timescale 1ns / 1ps
module mem_instr #(parameter INIT_FILE="demo_binary.mem")(
    input clk, input [31:0] addr, output reg [31:0] instr);
    reg [31:0] data [0:255];
    integer i;
    initial begin
        instr=0;
        for(i=0;i<256;i=i+1) data[i]=0;
        $readmemb(INIT_FILE,data);
    end
    always @(posedge clk) instr <= addr<256 ? data[addr[7:0]] : 32'b0;
endmodule
