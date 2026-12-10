// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Copyright (c) 2026 vidya-rajas
// Project: https://github.com/vidya-rajas/XUPT-pds-digital-circuit-lab
// Free for non-commercial use only; commercial use requires a license.
// Licensing or billing issues: open an issue at the project URL above.
module counter_mod8_start3(clk,rst,q3,q2,q1,q0);
  input  clk,rst;
  output q3,q2,q1,q0;

  // 时钟分频：27MHz -> 1Hz（行为级）
  reg [24:0] cnt;
  reg        cp;
  initial begin cnt = 25'd0; cp = 1'b0; end
  always @(posedge clk)
    begin
      if (cnt == 25'd24999999) begin cnt <= 25'd0; cp <= ~cp; end
      else cnt <= cnt + 1'b1;
    end

  // 初值 3（DCBA=0011），检测末态 10，芯片：74LS161 + 74LS00
  wire and_n,detn,load_n,q1,q3,rst,rst_n;
  wire co;

  gate74LS00 U_G (
    .A1(rst), .B1(rst), .Y1(rst_n),
    .A2(q1), .B2(q3), .Y2(detn),
    .A3(rst_n), .B3(detn), .Y3(and_n),
    .A4(and_n), .B4(and_n), .Y4(load_n)
  );

  gate74LS161 U_CNT (
    .Clear(1'b1), .Load(load_n), .ENP(1'b1), .ENT(1'b1),
    .D(1'b0), .C(1'b0), .B(1'b1), .A(1'b1),
    .CLK(cp), .CO(co),
    .QD(q3), .QC(q2), .QB(q1), .QA(q0)
  );

endmodule
