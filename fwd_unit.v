`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: fwd_unit
// Description: WB -> EX/MEM forwarding unit for the 4-stage SCU ISA pipeline
//              (IF | ID | EX/MEM | WB).
//
//   Hazard: the instruction in EX/MEM reads a register that the instruction
//   one ahead of it (now in WB) is about to write.
//
//   fwd_a = EX/WB.RegWrt & (EX/WB.rd == ID/EX.rs)
//   fwd_b = EX/WB.RegWrt & (EX/WB.rd == ID/EX.rt)
//
//   fwd_a / fwd_b drive 2:1 muxes placed right after the ID/EX buffer:
//     0 -> keep xrs / xrt read from the register file (ID/EX rd1 / rd2)
//     1 -> take the WB mux output (the value going into RegFile wd)
//
//   No "rd != 0" check: unlike RISC-V x0, the SCU ISA has no hardwired
//   zero register, so a write to register 0 is a real write.
//////////////////////////////////////////////////////////////////////////////////


module fwd_unit(
    input        exwb_reg_wrt,  // RegWrt from the EX/WB buffer
    input  [5:0] exwb_rd,       // destination register # from the EX/WB buffer
    input  [5:0] idex_rs,       // rs register # (rs1) from the ID/EX buffer
    input  [5:0] idex_rt,       // rt register # (rs2) from the ID/EX buffer
    output       fwd_a,         // 1 = forward WB data in place of xrs (rd1)
    output       fwd_b          // 1 = forward WB data in place of xrt (rd2)
    );

wire [5:0] eq_a;    // eq_a[i] = 1 when bit i of rd and rs match
wire [5:0] eq_b;    // eq_b[i] = 1 when bit i of rd and rt match

// 6-bit equality comparators: XNOR each bit pair
genvar i;
generate
    for (i = 0; i < 6; i = i + 1) begin
        xnor(eq_a[i], exwb_rd[i], idex_rs[i]);
        xnor(eq_b[i], exwb_rd[i], idex_rt[i]);
    end
endgenerate

// Forward only if every bit matches AND the WB instruction actually writes
and(fwd_a, exwb_reg_wrt, eq_a[0], eq_a[1], eq_a[2], eq_a[3], eq_a[4], eq_a[5]);
and(fwd_b, exwb_reg_wrt, eq_b[0], eq_b[1], eq_b[2], eq_b[3], eq_b[4], eq_b[5]);

endmodule
