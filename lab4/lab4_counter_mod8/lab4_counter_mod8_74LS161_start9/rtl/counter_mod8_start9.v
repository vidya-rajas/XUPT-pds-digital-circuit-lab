// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Copyright (c) 2026 vidya-rajas
// Project: https://github.com/vidya-rajas/XUPT-pds-digital-circuit-lab
// Free for non-commercial use only; commercial use requires a license.
// Licensing or billing issues: open an issue at the project URL above.
module counter_mod8_start9(clk,rst,q3,q2,q1,q0);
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

  // 初值 9（DCBA=1001），检测末态 0，芯片：74LS161 + 74LS20 + 74LS04
  wire detn,load_n,nq0,nq3,nrst,u;
  wire co;

  gate74LS20 U_DET (
    .A1(nq0), .B1(nq3), .C1(1'b1), .D1(1'b1), .Y1(detn),
    .A2(nrst), .B2(detn), .C2(1'b1), .D2(1'b1), .Y2(u)
  );

  gate74LS04 U_INV (
    .A1(rst), .Y1(nrst),    .A2(q0), .Y2(nq0),    .A3(q3), .Y3(nq3),    .A4(u), .Y4(load_n),    .A5(1'b0), .Y5(),    .A6(1'b0), .Y6()
  );

  gate74LS161 U_CNT (
    .Clear(1'b1), .Load(load_n), .ENP(1'b1), .ENT(1'b1),
    .D(1'b1), .C(1'b0), .B(1'b0), .A(1'b1),
    .CLK(cp), .CO(co),
    .QD(q3), .QC(q2), .QB(q1), .QA(q0)
  );

endmodule
