`timescale 1ns / 1ps

module cpu #(parameter INIT_FILE="demo_binary.mem") (
    input clk, reset
);

// === IF ===
wire [31:0] id_rs_val;  // PC <- RS during jump & branch, so these wires from ID are needed in IF
wire [31:0] id_rt_val;  // RT isnt needed this early but its nice to have them together

wire [31:0] pc_addr_in;
wire [31:0] if_pc;
wire [31:0] pc_next;
wire pc_src;
wire [31:0] if_instr;

assign pc_next = if_pc + 1;

mux2to1 pc_addr_mux(pc_addr_in, pc_src, pc_next, id_rs_val);
pc pc1(clk, reset, pc_addr_in, if_pc);
mem_instr #(.INIT_FILE(INIT_FILE)) imem(clk, if_pc, if_instr);

// === IF/ID ===
wire [31:0] id_instr;
wire [31:0] id_pc;
wire flush_ifid;
or(flush_ifid, reset, pc_src);    // flush buffer if branching or jumping (pc_src=1)
buf_ifid buf1(
    clk,
    flush_ifid,
    if_instr,
    if_pc,
    id_instr,
    id_pc
    );

// === ID ===
wire wb_reg_write;
wire id_mem_read, id_mem_write, id_reg_write, id_mem_to_reg;
wire [1:0] id_alu_src;
wire [2:0] id_alu_ctrl;
wire [1:0] id_brj_ctrl;
wire alu_z, alu_n;

control ctrl(
    id_instr,
    id_mem_read,
    id_mem_write,
    id_reg_write,
    id_mem_to_reg,
    id_alu_src,
    id_alu_ctrl,
    id_brj_ctrl
    );

mux4to1_bit pc_src_mux(
    pc_src,
    id_brj_ctrl,
    0,
    alu_z,
    alu_n,
    1
);

wire [31:0] reg_data_in;
wire [31:0] id_imm_out;
wire [5:0] wb_rd;

regfile rf1(
    clk,
    wb_reg_write,
    id_instr[21:16],
    id_instr[15:10],
    wb_rd,
    reg_data_in,
    id_rs_val,
    id_rt_val
    );
imm_gen immgen1(id_instr, id_imm_out);

// === ID/EX+MEM ===
wire ex_mem_read, ex_mem_write, ex_reg_write, ex_mem_to_reg;
wire [1:0] ex_alu_src;
wire [2:0] ex_alu_ctrl;
wire [5:0] ex_rs;
wire [5:0] ex_rt;
wire [5:0] ex_rd;
wire [31:0] ex_imm;
wire [31:0] ex_rs_val;
wire [31:0] ex_rt_val;
wire [31:0] ex_pc;
buf_idex buf2(
    clk,
    reset,
    id_pc,
    id_rs_val,
    id_rt_val,
    id_instr[21:16],
    id_instr[15:10],
    id_instr[27:22],
    id_imm_out,
    id_alu_ctrl,
    id_alu_src,
    id_mem_read,
    id_mem_write,
    id_reg_write,
    id_mem_to_reg,
    ex_pc,
    ex_rs_val,
    ex_rt_val,
    ex_rs,
    ex_rt,
    ex_rd,
    ex_imm,
    ex_alu_ctrl,
    ex_alu_src,
    ex_mem_read,
    ex_mem_write,
    ex_reg_write,
    ex_mem_to_reg
    );

// === EX + MEM ===
wire fwd_a, fwd_b;
wire [31:0] eff_rs_val;
wire [31:0] eff_rt_val;

fwd_unit fwd1(wb_reg_write, wb_rd, ex_rs, ex_rt, fwd_a, fwd_b);
mux2to1 eff_rs_mux(eff_rs_val, fwd_a, ex_rs_val, reg_data_in);
mux2to1 eff_rt_mux(eff_rt_val, fwd_b, ex_rt_val, reg_data_in);

wire [31:0] alu_in1;
wire [31:0] alu_in2;
mux2to1 alu_mux1(alu_in1, ex_alu_src[0], eff_rs_val, ex_pc);
mux2to1 alu_mux2(alu_in2, ex_alu_src[1], eff_rt_val, ex_imm);

wire [31:0] ex_alu_out;
alu alu_ex(
    alu_in1,
    alu_in2,
    ex_alu_ctrl[2],
    ex_alu_ctrl[1],
    ex_alu_ctrl[0],
    ex_alu_out,
    alu_z,
    alu_n
    );

wire [31:0] ex_mem_out;
mem_data dmem(
    clk,
    ex_mem_read,
    ex_mem_write,
    eff_rs_val,
    eff_rt_val,
    ex_mem_out
    );

// === EX+MEM/WB ===
wire wb_mem_to_reg;
wire [31:0] wb_alu_val;
wire [31:0] wb_mem_val;
buf_exwb buf3(
    clk,
    reset,
    ex_mem_out,
    ex_alu_out,
    ex_rd,
    ex_reg_write,
    ex_mem_to_reg,
    wb_mem_val,
    wb_alu_val,
    wb_rd,
    wb_reg_write,
    wb_mem_to_reg
    );

// === WB ===
mux2to1 wb_mux(reg_data_in, wb_mem_to_reg, wb_alu_val, wb_mem_val);

endmodule
