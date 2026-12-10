// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Copyright (c) 2026 vidya-rajas
// Project: https://github.com/vidya-rajas/XUPT-pds-digital-circuit-lab
// Free for non-commercial use only; commercial use requires a license.
// Licensing or billing issues: open an issue at the project URL above.
module counter_mod8(clk,rst,q3,q2,q1,q0);
  input  clk,rst;
  output q3,q2,q1,q0;

  // 时钟分频：27MHz -> 1Hz（行为级）
  reg [24:0] cnt;
  reg        cp;
  initial
    begin
      cnt = 25'd0;
      cp  = 1'b0;
    end

  always @(posedge clk)
    begin
      if (cnt == 25'd24999999)
        begin
          cnt <= 25'd0;
          cp  <= ~cp;
        end
      else
        cnt <= cnt + 1'b1;
    end

  // 初值 0101（5），检测末态 1100（12）
  // 只用一片 74LS00 的四只门：
  //   门1  ~rst          → rst_n
  //   门2  ~(q3·q2)      → detn    （5~12 循环里只有 12 满足 q3·q2=1）
  //   门3  ~(rst_n·detn) → and_n
  //   门4  ~(and_n²)     → load_n = rst_n·detn（复位或到 12 都置数）
  wire rst_n,detn,and_n,load_n,co,u_unused;

  gate74LS00 U_G (
    .A1(rst),   .B1(rst),   .Y1(rst_n),
    .A2(q3),    .B2(q2),    .Y2(detn),
    .A3(rst_n), .B3(detn),  .Y3(and_n),
    .A4(and_n), .B4(and_n), .Y4(load_n)
  );

  gate74LS161 U_CNT (
    .Clear(1'b1), .Load(load_n), .ENP(1'b1), .ENT(1'b1),
    .D(1'b0), .C(1'b1), .B(1'b0), .A(1'b1),
    .CLK(cp), .CO(co),
    .QD(q3), .QC(q2), .QB(q1), .QA(q0)
  );

endmodule
