// SPDX-License-Identifier: PolyForm-Noncommercial-1.0.0
// Copyright (c) 2026 vidya-rajas
// Project: https://github.com/vidya-rajas/XUPT-pds-digital-circuit-lab
// Free for non-commercial use only; commercial use requires a license.
// Licensing or billing issues: open an issue at the project URL above.
module multiplier_2x2(a1,a0,b1,b0,p3,p2,p1,p0);
  input  a1,a0,b1,b0;
  output p3,p2,p1,p0;

  wire n1,n2,n3;
  wire n1n,n2n,n3n,p0n;
  wire c4_unused;

  // 四个与项：p0=a0·b0、n1=a1·b0、n2=a0·b1、n3=a1·b1
  // 每项用两级与非：Y1 = ~(a·b)，第二级把两个输入短接到 Y1，反相还原为 a·b
  gate74LS00 U_AND1 (
    .A1(a0), .B1(b0), .Y1(p0n),      // p0n = ~(a0·b0)
    .A2(p0n),.B2(p0n),.Y2(p0),       // p0  = a0·b0
    .A3(a1), .B3(b0), .Y3(n1n),      // n1n = ~(a1·b0)
    .A4(n1n),.B4(n1n),.Y4(n1)        // n1  = a1·b0
  );

  gate74LS00 U_AND2 (
    .A1(a0), .B1(b1), .Y1(n2n),      // n2n = ~(a0·b1)
    .A2(n2n),.B2(n2n),.Y2(n2),       // n2  = a0·b1
    .A3(a1), .B3(b1), .Y3(n3n),      // n3n = ~(a1·b1)
    .A4(n3n),.B4(n3n),.Y4(n3)        // n3  = a1·b1
  );

  // 单片 283 完成高位乘积（借用内部进位，见下方推导）
  //   第 1 位：n1 + n2 → S1 = p1，进位 C1 在片内
  //   第 2 位：A2 = n3，与内部进位 C1 相加 → S2 = p2，C2 = n3·C1
  //   第 3 位：A3 = B3 = 0，S3 就是 C2 → p3
  // 合并后：P = n3·8/... 等价于 (n3 + C1)·4 + p1·2 + p0
  gate74LS283 U1 (
    .A1(n1), .A2(n3), .A3(1'b0), .A4(1'b0),
    .B1(n2), .B2(1'b0), .B3(1'b0), .B4(1'b0),
    .C0(1'b0),
    .S1(p1), .S2(p2), .S3(p3), .S4(c4_unused)
  );

endmodule
