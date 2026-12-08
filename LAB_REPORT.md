# 实验报告素材合集 —— 接线图 + 真值表

> 每个工程给出：**功能 → 芯片 → 接线图 → 真值表/状态表 → 引脚表**。

> 组合逻辑的真值表由 **iverilog 对 RTL 穷举仿真**生成；时序电路给状态表 / 功能表。

> 接线图由网表生成，标出「驱动 → 网络 → 负载」，可照着它手绘原理图。


---

# `lab1_and_gate`

**功能**：与门 f = a·b（74LS00 两级）

**芯片**：74LS00 × 1

**端口**：输入 `a` `b`；输出 `f`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  74LS00 U1.A1
   b        ─────────────►  74LS00 U1.B1

芯片 ──► 芯片（内部网络）
   74LS00 U1.Y1       ──► n1       ──►  74LS00 U1.A2, 74LS00 U1.B2

芯片 ──► 顶层输出
   74LS00 U1.Y2       ──►  f
```

## 真值表 / 状态表

| a | b | f |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `f` | output | `F14` | LED1 |


---

# `lab1_and_or_gate`

**功能**：与或门 f = ab+cd

**芯片**：74LS00 × 1

**端口**：输入 `a` `b` `c` `d`；输出 `f`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  74LS00 U1.A1
   b        ─────────────►  74LS00 U1.B1
   c        ─────────────►  74LS00 U1.A2
   d        ─────────────►  74LS00 U1.B2

芯片 ──► 芯片（内部网络）
   74LS00 U1.Y1       ──► t1       ──►  74LS00 U1.A3
   74LS00 U1.Y2       ──► t2       ──►  74LS00 U1.B3

芯片 ──► 顶层输出
   74LS00 U1.Y3       ──►  f
```

## 真值表 / 状态表

| a | b | c | d | f |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `c` | input | `J15` | SW3 |
| `d` | input | `H13` | SW4 |
| `f` | output | `F14` | LED1 |


---

# `lab1_nand_74LS00`

**功能**：74LS00 三路与非门功能验证

**芯片**：74LS00 × 1

**端口**：输入 `a1` `b1` `a2` `b2` `a3` `b3`；输出 `y1` `y2` `y3`

## 接线图

```
顶层输入 ──► 芯片
   a1       ─────────────►  74LS00 U1.A1
   a2       ─────────────►  74LS00 U1.A2
   a3       ─────────────►  74LS00 U1.A3
   b1       ─────────────►  74LS00 U1.B1
   b2       ─────────────►  74LS00 U1.B2
   b3       ─────────────►  74LS00 U1.B3

芯片 ──► 芯片（内部网络）

芯片 ──► 顶层输出
   74LS00 U1.Y1       ──►  y1
   74LS00 U1.Y2       ──►  y2
   74LS00 U1.Y3       ──►  y3
```

## 真值表 / 状态表

| a1 | b1 | a2 | b2 | a3 | b3 | y1 | y2 | y3 |
|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 0 | 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 |
| 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 |
| 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 0 | 1 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 | 1 | 0 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 1 | 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 | 1 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 | 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 | 0 | 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 0 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a1` | input | `K15` | SW1 |
| `b1` | input | `J14` | SW2 |
| `a2` | input | `J15` | SW3 |
| `b2` | input | `H13` | SW4 |
| `a3` | input | `H14` | SW5 |
| `b3` | input | `G13` | SW6 |
| `y1` | output | `J16` | LED6 |
| `y2` | output | `K18` | LED7 |
| `y3` | output | `N15` | LED8/数码管B |


---

# `lab1_or_gate`

**功能**：或门 f = a+b（德摩根）

**芯片**：74LS00 × 1

**端口**：输入 `a` `b`；输出 `f`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  74LS00 U1.A1, 74LS00 U1.B1
   b        ─────────────►  74LS00 U1.A2, 74LS00 U1.B2

芯片 ──► 芯片（内部网络）
   74LS00 U1.Y1       ──► na       ──►  74LS00 U1.A3
   74LS00 U1.Y2       ──► nb       ──►  74LS00 U1.B3

芯片 ──► 顶层输出
   74LS00 U1.Y3       ──►  f
```

## 真值表 / 状态表

| a | b | f |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `f` | output | `F14` | LED1 |


---

# `lab1_xor_gate`

**功能**：异或门 f = a⊕b

**芯片**：74LS00 × 1

**端口**：输入 `a` `b`；输出 `f`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  74LS00 U1.A1, 74LS00 U1.A2
   b        ─────────────►  74LS00 U1.B1, 74LS00 U1.A3

芯片 ──► 芯片（内部网络）
   74LS00 U1.Y1       ──► n1       ──►  74LS00 U1.B2, 74LS00 U1.B3
   74LS00 U1.Y2       ──► n2       ──►  74LS00 U1.A4
   74LS00 U1.Y3       ──► n3       ──►  74LS00 U1.B4

芯片 ──► 顶层输出
   74LS00 U1.Y4       ──►  f
```

## 真值表 / 状态表

| a | b | f |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `f` | output | `F14` | LED1 |


---

# `lab2_bcd_detector_74LS151`

**功能**：8421BCD 非法码检测

**芯片**：74LS151 × 1

**端口**：输入 `D` `C` `B` `A`；输出 `F`

## 接线图

```
顶层输入 ──► 芯片
   A        ─────────────►  （未连接）
   B        ─────────────►  74LS151 U_MUX.A
   C        ─────────────►  74LS151 U_MUX.B
   D        ─────────────►  74LS151 U_MUX.C

芯片 ──► 芯片（内部网络）

芯片 ──► 顶层输出
   74LS151 U_MUX.Y    ──►  F
```

## 真值表 / 状态表

| D | C | B | A | F |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 0 | 1 | 1 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `A` | input | `G13` | SW6 |
| `B` | input | `H14` | SW5 |
| `C` | input | `H13` | SW4 |
| `D` | input | `J15` | SW3 |
| `F` | output | `N15` | LED8/数码管B |


---

# `lab2_multiplier_2x2_74LS283`

**功能**：2 位二进制乘法器

**芯片**：74LS283 × 2

**端口**：输入 `a1` `a0` `b1` `b0`；输出 `p3` `p2` `p1` `p0`

## 接线图

```
顶层输入 ──► 芯片
   a0       ─────────────►  （未连接）
   a1       ─────────────►  （未连接）
   b0       ─────────────►  （未连接）
   b1       ─────────────►  （未连接）

芯片 ──► 芯片（内部网络）
   74LS283 U1.S2      ──► c1       ──►  74LS283 U2.A1

芯片 ──► 顶层输出
   —                  ──►  p0
   74LS283 U1.S1      ──►  p1
   74LS283 U2.S1      ──►  p2
   74LS283 U2.S2      ──►  p3
```

## 真值表 / 状态表

| a1 | a0 | b1 | b0 | p3 | p2 | p1 | p0 |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 |
| 0 | 1 | 1 | 1 | 0 | 0 | 1 | 1 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 1 | 0 | 0 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a1` | input | `G13` | SW6 |
| `a0` | input | `H14` | SW5 |
| `b1` | input | `H13` | SW4 |
| `b0` | input | `J15` | SW3 |
| `p0` | output | `N15` | LED8/数码管B |
| `p1` | output | `K18` | LED7 |
| `p2` | output | `J16` | LED6 |
| `p3` | output | `H16` | LED5 |


---

# `lab2_parity_74LS139`

**功能**：三输入奇偶校验

**芯片**：74LS04 × 1、74LS139 × 1、74LS20 × 1

**端口**：输入 `B` `A` `C0`；输出 `S` `C1`

## 接线图

```
顶层输入 ──► 芯片
   A        ─────────────►  74LS139 U_DEC.A1, 74LS139 U_DEC.A2
   B        ─────────────►  74LS139 U_DEC.B1, 74LS139 U_DEC.B2
   C0       ─────────────►  74LS04 U_NOT.A1, 74LS139 U_DEC.G1

芯片 ──► 芯片（内部网络）
   74LS139 U_DEC.Y1_0 ──► Y1_0     ──►  74LS20 U_NAND.A2
   74LS139 U_DEC.Y1_1 ──► Y1_1     ──►  74LS20 U_NAND.A1
   74LS139 U_DEC.Y1_2 ──► Y1_2     ──►  74LS20 U_NAND.B1
   74LS139 U_DEC.Y1_3 ──► Y1_3     ──►  74LS20 U_NAND.B2
   74LS139 U_DEC.Y2_0 ──► Y2_0     ──►  74LS20 U_NAND.C1
   74LS139 U_DEC.Y2_1 ──► Y2_1     ──►  74LS20 U_NAND.C2
   74LS139 U_DEC.Y2_2 ──► Y2_2     ──►  74LS20 U_NAND.D2
   74LS139 U_DEC.Y2_3 ──► Y2_3     ──►  74LS20 U_NAND.D1
   74LS04 U_NOT.Y2    ──► n1       ──►  （未连接）
   74LS04 U_NOT.Y3    ──► n2       ──►  （未连接）
   74LS04 U_NOT.Y4    ──► n3       ──►  （未连接）
   74LS04 U_NOT.Y5    ──► n4       ──►  （未连接）
   74LS04 U_NOT.Y6    ──► n5       ──►  （未连接）
   74LS04 U_NOT.Y1    ──► nC       ──►  74LS139 U_DEC.G2

芯片 ──► 顶层输出
   74LS20 U_NAND.Y2   ──►  C1
   74LS20 U_NAND.Y1   ──►  S
```

## 真值表 / 状态表

| B | A | C0 | S | C1 |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `A` | input | `G13` | SW6 |
| `B` | input | `H14` | SW5 |
| `C0` | input | `H13` | SW4 |
| `S` | output | `K18` | LED7 |
| `C1` | output | `N15` | LED8/数码管B |


---

# `lab2_subtractor_74LS138`

**功能**：一位全减器（A − B − C0）

**芯片**：74LS138 × 1、74LS20 × 1

**端口**：输入 `B` `A` `C0`；输出 `S` `C1`

## 接线图

```
顶层输入 ──► 芯片
   A        ─────────────►  74LS138 U1.C
   B        ─────────────►  74LS138 U1.B
   C0       ─────────────►  74LS138 U1.A

芯片 ──► 芯片（内部网络）
   74LS138 U1.Y0      ──► Y0       ──►  （未连接）
   74LS138 U1.Y1      ──► Y1       ──►  74LS20 U2.A1, 74LS20 U2.A2
   74LS138 U1.Y2      ──► Y2       ──►  74LS20 U2.B1, 74LS20 U2.B2
   74LS138 U1.Y3      ──► Y3       ──►  74LS20 U2.C2
   74LS138 U1.Y4      ──► Y4       ──►  74LS20 U2.C1
   74LS138 U1.Y5      ──► Y5       ──►  （未连接）
   74LS138 U1.Y6      ──► Y6       ──►  （未连接）
   74LS138 U1.Y7      ──► Y7       ──►  74LS20 U2.D1, 74LS20 U2.D2

芯片 ──► 顶层输出
   74LS20 U2.Y2       ──►  C1
   74LS20 U2.Y1       ──►  S
```

## 真值表 / 状态表

| B | A | C0 | S | C1 |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `A` | input | `G13` | SW6 |
| `B` | input | `H14` | SW5 |
| `C0` | input | `H13` | SW4 |
| `S` | output | `K18` | LED7 |
| `C1` | output | `N15` | LED8/数码管B |


---

# `lab3_johnson_counter_74LS74`

**功能**：4 位扭环计数器

**芯片**：74LS02 × 1、74LS74 × 2

**端口**：输入 `exclk` `rst`；输出 `q3` `q2` `q1` `q0` `clkout`

## 接线图

```
顶层输入 ──► 芯片
   exclk    ─────────────►  （未连接）
   rst      ─────────────►  74LS02 U_NOR.A2, 74LS02 U_NOR.B2

芯片 ──► 芯片（内部网络）
   74LS02 U_NOR.Y1    ──► nq3      ──►  74LS74 U_FF1.D1
   74LS02 U_NOR.Y2    ──► nrst     ──►  74LS74 U_FF1.CLR1, 74LS74 U_FF1.CLR2, 74LS74 U_FF2.CLR1, 74LS74 U_FF2.CLR2
   74LS74 U_FF1.Q1n   ──► q0_n     ──►  （未连接）
   74LS74 U_FF1.Q2n   ──► q1_n     ──►  （未连接）
   74LS74 U_FF2.Q1n   ──► q2_n     ──►  （未连接）
   74LS74 U_FF2.Q2n   ──► q3_n     ──►  （未连接）

芯片 ──► 顶层输出
   —                  ──►  clkout
   74LS74 U_FF1.Q1    ──►  q0
   74LS74 U_FF1.Q2    ──►  q1
   74LS74 U_FF2.Q1    ──►  q2
   74LS74 U_FF2.Q2    ──►  q3
```

## 真值表 / 状态表

| 时钟数 | q3 q2 q1 q0 | LED 显示 |
|---|---|---|
| 0 | 0 0 0 0 | ○○○○ |
| 1 | 0 0 0 1 | ○○○● |
| 2 | 0 0 1 1 | ○○●● |
| 3 | 0 1 1 1 | ○●●● |
| 4 | 1 1 1 1 | ●●●● |
| 5 | 1 1 1 0 | ●●●○ |
| 6 | 1 1 0 0 | ●●○○ |
| 7 | 1 0 0 0 | ●○○○ |
| 回到 0 | 0 0 0 0 | ○○○○ |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `rst` | input | `K15` | SW1 |
| `exclk` | input | `H18` | 27MHz |
| `q0` | output | `N15` | LED8/数码管B |
| `q1` | output | `K18` | LED7 |
| `q2` | output | `J16` | LED6 |
| `q3` | output | `H16` | LED5 |
| `clkout` | output | `F14` | LED1 |


---

# `lab3_serial_comparator_74LS112`

**功能**：串行数值比较器

**芯片**：74LS02 × 2、74LS112 × 1、74LS20 × 1

**端口**：输入 `a` `b` `cp` `rst`；输出 `g` `l` `e` `cpled`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  74LS02 U_NOR1.A1, 74LS02 U_NOR1.B1, 74LS20 U_NAND.A1
   b        ─────────────►  74LS02 U_NOR1.A2, 74LS02 U_NOR1.B2, 74LS20 U_NAND.B2
   cp       ─────────────►  74LS112 U_FF.CLK1, 74LS112 U_FF.CLK2
   rst      ─────────────►  74LS02 U_NOR2.A4, 74LS02 U_NOR2.B4

芯片 ──► 芯片（内部网络）
   74LS02 U_NOR2.Y1   ──► jg       ──►  74LS112 U_FF.J1
   74LS02 U_NOR2.Y2   ──► jl       ──►  74LS112 U_FF.J2
   74LS02 U_NOR1.Y1   ──► na       ──►  74LS20 U_NAND.A2
   74LS02 U_NOR1.Y2   ──► nb       ──►  74LS20 U_NAND.B1
   74LS02 U_NOR1.Y3   ──► ng       ──►  74LS20 U_NAND.C2
   74LS20 U_NAND.Y1   ──► njg      ──►  74LS02 U_NOR2.A1, 74LS02 U_NOR2.B1
   74LS20 U_NAND.Y2   ──► njl      ──►  74LS02 U_NOR2.A2, 74LS02 U_NOR2.B2
   74LS02 U_NOR1.Y4   ──► nl       ──►  74LS20 U_NAND.C1
   74LS02 U_NOR2.Y4   ──► nrst     ──►  74LS112 U_FF.CLR1, 74LS112 U_FF.CLR2
   74LS112 U_FF.Q1n   ──► qg_n     ──►  （未连接）
   74LS112 U_FF.Q2n   ──► ql_n     ──►  （未连接）

芯片 ──► 顶层输出
   —                  ──►  cpled
   74LS02 U_NOR2.Y3   ──►  e
   74LS112 U_FF.Q1    ──►  g
   74LS112 U_FF.Q2    ──►  l
```

## 真值表 / 状态表

| 当前状态 | g | l | e（相等灯） | 次态 a b=00 | 01 | 10 | 11 |
|---|---|---|---|---|---|---|---|
| EQ（相等） | 0 | 0 | 1 | EQ | LT | GT | EQ |
| GT（A>B） | 1 | 0 | 0 | GT | GT | GT | GT |
| LT（A<B） | 0 | 1 | 0 | LT | LT | LT | LT |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `cp` | input | `J15` | SW3 |
| `rst` | input | `H13` | SW4 |
| `g` | output | `N15` | LED8/数码管B |
| `l` | output | `K18` | LED7 |
| `e` | output | `J16` | LED6 |
| `cpled` | output | `F14` | LED1 |


---

# `lab4_counter_mod36_74LS161_163`

**功能**：十进制模 36 加法计数器

**芯片**：74LS00 × 2、74LS161 × 1、74LS163 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `t1` `t0` `u3` `u2` `u1` `u0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV.A4, 74LS00 U_INV.B4

芯片 ──► 芯片（内部网络）
   74LS00 U_AND.Y1    ──► and_n    ──►  74LS00 U_AND.A2, 74LS00 U_AND.B2
   74LS00 U_INV.Y3    ──► carry    ──►  74LS161 U_TENS.ENP, 74LS161 U_TENS.ENT
   74LS00 U_AND.Y2    ──► clear_u  ──►  74LS163 U_UNIT.Clear
   74LS20 U_NAND.Y1   ──► clear_u_n ──►  74LS00 U_INV.A3, 74LS00 U_INV.B3, 74LS00 U_AND.A1
   74LS161 U_TENS.CO  ──► co_t     ──►  （未连接）
   74LS163 U_UNIT.CO  ──► co_u     ──►  （未连接）
   74LS20 U_NAND.Y2   ──► load_n   ──►  74LS163 U_UNIT.Load, 74LS161 U_TENS.Load
   74LS00 U_INV.Y2    ──► nu1      ──►  74LS20 U_NAND.C1
   74LS00 U_INV.Y1    ──► nu2      ──►  74LS20 U_NAND.B1
   74LS00 U_INV.Y4    ──► rst_n    ──►  74LS00 U_AND.B1, 74LS161 U_TENS.Clear

芯片 ──► 顶层输出
   74LS161 U_TENS.QA  ──►  t0
   74LS161 U_TENS.QB  ──►  t1
   74LS163 U_UNIT.QA  ──►  u0
   74LS163 U_UNIT.QB  ──►  u1
   74LS163 U_UNIT.QC  ──►  u2
   74LS163 U_UNIT.QD  ──►  u3
```

## 真值表 / 状态表

| 十进制 | t1 t0（十位） | u3 u2 u1 u0（个位） | LED1~LED6 |
|---|---|---|---|
| 00 | 0 0 | 0 0 0 0 | ○○○○○○ |
| 09 | 0 0 | 1 0 0 1 | ○○●○○● |
| 10 | 0 1 | 0 0 0 0 | ○●○○○○ |
| 19 | 0 1 | 1 0 0 1 | ○●○●○○ |
| 20 | 1 0 | 0 0 0 0 | ●○○○○○ |
| 29 | 1 0 | 1 0 0 1 | ●○●○○● |
| 30 | 1 1 | 0 0 0 0 | ●●○○○○ |
| 35 | 1 1 | 0 1 0 1 | ●●○●○● |
| 00 | 0 0 | 0 0 0 0 | ○○○○○○ |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `t1` | output | `F14` | LED1 |
| `t0` | output | `F13` | LED2 |
| `u3` | output | `F16` | LED3 |
| `u2` | output | `G16` | LED4 |
| `u1` | output | `H16` | LED5 |
| `u0` | output | `J16` | LED6 |


---

# `lab4_counter_mod8_74LS161`

**功能**：反馈置数法模 8 计数器（起始 5）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV.A3, 74LS00 U_INV.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV.A4, 74LS00 U_INV.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV.Y4    ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV.Y2    ──► nq0      ──►  74LS20 U_NAND.D1
   74LS00 U_INV.Y1    ──► nq1      ──►  74LS20 U_NAND.C1
   74LS00 U_INV.Y3    ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

| 时钟 | q3 q2 q1 q0 | 十进制 | LED5~LED8 |
|---|---|---|---|
| 复位 | 0 1 0 1 | 5 | ○●○● |
| 1 | 0 1 1 0 | 6 | ○●●○ |
| 2 | 0 1 1 1 | 7 | ○●●● |
| 3 | 1 0 0 0 | 8 | ●○○○ |
| 4 | 1 0 0 1 | 9 | ●○○● |
| 5 | 1 0 1 0 | 10 | ●○●○ |
| 6 | 1 0 1 1 | 11 | ●○●● |
| 7 | 1 1 0 0 | 12 | ●●○○ |
| 8 | 0 1 0 1 | 5 | ○●○● |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start0`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A2, 74LS00 U_INV1.B2

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y3   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV1.Y4   ──► y4u0     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start1`

**功能**：（见工程 README）

**芯片**：74LS00 × 2、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV2.A1, 74LS00 U_INV2.B1
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV2.Y1   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y2   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y3   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y4   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV2.Y2   ──► y2u1     ──►  （未连接）
   74LS00 U_INV2.Y3   ──► y3u1     ──►  （未连接）
   74LS00 U_INV2.Y4   ──► y4u1     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start10`

**功能**：（见工程 README）

**芯片**：74LS00 × 2、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV2.A1, 74LS00 U_INV2.B1
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV2.Y1   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y3   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y4   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV2.Y2   ──► y2u1     ──►  （未连接）
   74LS00 U_INV2.Y3   ──► y3u1     ──►  （未连接）
   74LS00 U_INV2.Y4   ──► y4u1     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start11`

**功能**：（见工程 README）

**芯片**：74LS00 × 2、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV2.A1, 74LS00 U_INV2.B1
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV2.Y1   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y3   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y4   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV2.Y2   ──► y2u1     ──►  （未连接）
   74LS00 U_INV2.Y3   ──► y3u1     ──►  （未连接）
   74LS00 U_INV2.Y4   ──► y4u1     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start12`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start13`

**功能**：（见工程 README）

**芯片**：74LS00 × 2、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV2.A1, 74LS00 U_INV2.B1
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV2.Y1   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y3   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y4   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV2.Y2   ──► y2u1     ──►  （未连接）
   74LS00 U_INV2.Y3   ──► y3u1     ──►  （未连接）
   74LS00 U_INV2.Y4   ──► y4u1     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start14`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start15`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

| 状态序 | q3 q2 q1 q0 | 十进制 |
|---|---|---|
| 0 | 1 1 1 1 | 15 |
| 1 | 0 0 0 0 | 0 |
| 2 | 0 0 0 1 | 1 |
| 3 | 0 0 1 0 | 2 |
| 4 | 0 0 1 1 | 3 |
| 5 | 0 1 0 0 | 4 |
| 6 | 0 1 0 1 | 5 |
| 7 | 0 1 1 0 | 6 |
| 8 | 1 1 1 1 | 15 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start2`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y2   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start3`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y2   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start4`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A2, 74LS00 U_INV1.B2

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y3   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y2   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV1.Y4   ──► y4u0     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start5`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A4, 74LS00 U_INV1.B4
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y4   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y2   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y3   ──► rst_n    ──►  74LS20 U_NAND.A2

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

| 状态序 | q3 q2 q1 q0 | 十进制 |
|---|---|---|
| 0 | 0 1 0 1 | 5 |
| 1 | 0 1 1 0 | 6 |
| 2 | 0 1 1 1 | 7 |
| 3 | 1 0 0 0 | 8 |
| 4 | 1 0 0 1 | 9 |
| 5 | 1 0 1 0 | 10 |
| 6 | 1 0 1 1 | 11 |
| 7 | 1 1 0 0 | 12 |
| 8 | 0 1 0 1 | 5 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start6`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A2, 74LS00 U_INV1.B2

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y3   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y2   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV1.Y4   ──► y4u0     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start7`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A2, 74LS00 U_INV1.B2

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A3, 74LS00 U_INV1.B3
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y3   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV1.Y2   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV1.Y4   ──► y4u0     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start8`

**功能**：（见工程 README）

**芯片**：74LS00 × 1、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV1.A1, 74LS00 U_INV1.B1

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV1.A2, 74LS00 U_INV1.B2
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV1.Y2   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV1.Y3   ──► y3u0     ──►  （未连接）
   74LS00 U_INV1.Y4   ──► y4u0     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_counter_mod8_74LS161_start9`

**功能**：（见工程 README）

**芯片**：74LS00 × 2、74LS161 × 1、74LS20 × 1

**端口**：输入 `clk` `rst`；输出 `q3` `q2` `q1` `q0`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   rst      ─────────────►  74LS00 U_INV2.A1, 74LS00 U_INV2.B1

芯片 ──► 芯片（内部网络）
   74LS20 U_NAND.Y2   ──► and_n    ──►  74LS00 U_INV2.A2, 74LS00 U_INV2.B2
   74LS161 U_CNT.CO   ──► co       ──►  （未连接）
   74LS20 U_NAND.Y1   ──► det      ──►  74LS20 U_NAND.B2
   74LS00 U_INV2.Y2   ──► load_n   ──►  74LS161 U_CNT.Load
   74LS00 U_INV1.Y1   ──► nq0      ──►  74LS20 U_NAND.A1
   74LS00 U_INV1.Y2   ──► nq1      ──►  74LS20 U_NAND.B1
   74LS00 U_INV1.Y3   ──► nq2      ──►  74LS20 U_NAND.C1
   74LS00 U_INV1.Y4   ──► nq3      ──►  74LS20 U_NAND.D1
   74LS00 U_INV2.Y1   ──► rst_n    ──►  74LS20 U_NAND.A2
   74LS00 U_INV2.Y3   ──► y3u1     ──►  （未连接）
   74LS00 U_INV2.Y4   ──► y4u1     ──►  （未连接）

芯片 ──► 顶层输出
   74LS161 U_CNT.QA   ──►  q0
   74LS161 U_CNT.QB   ──►  q1
   74LS161 U_CNT.QC   ──►  q2
   74LS161 U_CNT.QD   ──►  q3
```

## 真值表 / 状态表

> 见 `lab4_counter_mod8_74LS161` 状态表；本变体只是 74LS161 初值不同。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `rst` | input | `J14` | SW2 |
| `q3` | output | `H16` | LED5 |
| `q2` | output | `J16` | LED6 |
| `q1` | output | `K18` | LED7 |
| `q0` | output | `N15` | LED8/数码管B |


---

# `lab4_ring_counter_mod8_74LS194`

**功能**：自启动扭环模 8 计数器

**芯片**：74LS00 × 1、74LS194 × 1、74LS20 × 1

**端口**：输入 `clk` `clr_n`；输出 `qa` `qb` `qc` `qd`

## 接线图

```
顶层输入 ──► 芯片
   clk      ─────────────►  （未连接）
   clr_n    ─────────────►  74LS194 U_SR.Clear

芯片 ──► 芯片（内部网络）
   74LS20 U_DEC.Y1    ──► illegal_n ──►  74LS00 U_INV.A4, 74LS00 U_INV.B4, 74LS194 U_SR.S0
   74LS00 U_INV.Y1    ──► na       ──►  74LS20 U_DEC.A1
   74LS00 U_INV.Y2    ──► nc       ──►  74LS20 U_DEC.C1
   74LS00 U_INV.Y3    ──► nd       ──►  74LS20 U_DEC.D1, 74LS194 U_SR.Right
   74LS00 U_INV.Y4    ──► s1       ──►  74LS194 U_SR.S1, 74LS194 U_SR.A

芯片 ──► 顶层输出
   74LS194 U_SR.QA    ──►  qa
   74LS194 U_SR.QB    ──►  qb
   74LS194 U_SR.QC    ──►  qc
   74LS194 U_SR.QD    ──►  qd
```

## 真值表 / 状态表

| 拍 | qa qb qc qd | LED4~LED7 |
|---|---|---|
| 0 | 0 0 0 0 | ○○○○ |
| 1 | 1 0 0 0 | ●○○○ |
| 2 | 1 1 0 0 | ●●○○ |
| 3 | 1 1 1 0 | ●●●○ |
| 4 | 1 1 1 1 | ●●●● |
| 5 | 0 1 1 1 | ○●●● |
| 6 | 0 0 1 1 | ○○●● |
| 7 | 0 0 0 1 | ○○○● |
| 8 | 0 0 0 0 | ○○○○ |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `clr_n` | input | `K15` | SW1 |
| `qa` | output | `G16` | LED4 |
| `qb` | output | `H16` | LED5 |
| `qc` | output | `J16` | LED6 |
| `qd` | output | `K18` | LED7 |


---

# `lab5_5.12.1_multifunc_alu`

**功能**：多功能运算电路（A/B 选加/减/乘）

**芯片**：74LS283 × 5

**端口**：输入 `a` `b` `c1` `c0` `d1` `d0`；输出 `led_add` `led_sub` `led_mul` `sign` `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

```
顶层输入 ──► 芯片
   a        ─────────────►  （未连接）
   b        ─────────────►  （未连接）
   c0       ─────────────►  74LS283 U_SUM.A1, 74LS283 U_DIF.A1
   c1       ─────────────►  74LS283 U_SUM.A2, 74LS283 U_DIF.A2
   d0       ─────────────►  74LS283 U_SUM.B1
   d1       ─────────────►  74LS283 U_SUM.B2

芯片 ──► 芯片（内部网络）
   74LS283 U_M1.S2    ──► carry1   ──►  74LS283 U_M2.A1
   74LS283 U_SUM.C4   ──► co1      ──►  （未连接）
   74LS283 U_DIF.C4   ──► co2      ──►  （未连接）
   74LS283 U_ABS.C4   ──► co3      ──►  （未连接）
   74LS283 U_DIF.S1   ──► dif[0]   ──►  （未连接）
   74LS283 U_DIF.S2   ──► dif[1]   ──►  （未连接）
   74LS283 U_DIF.S3   ──► dif[2]   ──►  （未连接）
   74LS283 U_DIF.S4   ──► dif[3]   ──►  （未连接）
   74LS283 U_ABS.S1   ──► mag[0]   ──►  （未连接）
   74LS283 U_ABS.S2   ──► mag[1]   ──►  （未连接）
   74LS283 U_ABS.S3   ──► mag[2]   ──►  （未连接）
   74LS283 U_ABS.S4   ──► mag[3]   ──►  （未连接）
   74LS283 U_M1.S1    ──► prod[1]  ──►  （未连接）
   74LS283 U_M2.S1    ──► prod[2]  ──►  （未连接）
   74LS283 U_M2.S2    ──► prod[3]  ──►  （未连接）
   74LS283 U_SUM.S1   ──► sum[0]   ──►  （未连接）
   74LS283 U_SUM.S2   ──► sum[1]   ──►  （未连接）
   74LS283 U_SUM.S3   ──► sum[2]   ──►  （未连接）
   74LS283 U_SUM.S4   ──► sum[3]   ──►  （未连接）

芯片 ──► 顶层输出
   —                  ──►  dig1
   —                  ──►  dig2
   —                  ──►  dig3
   —                  ──►  dig4
   —                  ──►  led_add
   —                  ──►  led_mul
   —                  ──►  led_sub
   —                  ──►  seg_a
   —                  ──►  seg_b
   —                  ──►  seg_c
   —                  ──►  seg_d
   —                  ──►  seg_dp
   —                  ──►  seg_e
   —                  ──►  seg_f
   —                  ──►  seg_g
   —                  ──►  sign
```

## 真值表 / 状态表

| a | b | c1 | c0 | d1 | d0 | led_add | led_sub | led_mul | sign | seg_a | seg_b | seg_c | seg_d | seg_e | seg_f | seg_g | seg_dp | dig1 | dig2 | dig3 | dig4 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 | 1 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 0 | 1 | 1 | 1 | 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 1 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 |

> 穷举仿真生成，与 RTL 实际行为一致。

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `a` | input | `K15` | SW1 |
| `b` | input | `J14` | SW2 |
| `c1` | input | `J15` | SW3 |
| `c0` | input | `H13` | SW4 |
| `d1` | input | `H14` | SW5 |
| `d0` | input | `G13` | SW6 |
| `led_add` | output | `F14` | LED1 |
| `led_sub` | output | `F13` | LED2 |
| `led_mul` | output | `F16` | LED3 |
| `sign` | output | `G16` | LED4 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.2_tug_of_war`

**功能**：拔河游戏机

**芯片**：无（行为级实现）

**端口**：输入 `clk` `btn_a` `btn_b` `btn_rst`；输出 `led0` `led1` `led2` `led3` `led4` `led5` `led6` `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 位置 pos | 点亮的灯 | 含义 | A 再按 | B 再按 |
|---|---|---|---|---|
| 0 | LED1（F14） | A 胜（锁定） | 无效 | 无效 |
| 1 | LED2（F13） | A 领先 | → 0，A 胜 | → 2 |
| 2 | LED3（F16） | A 领先 | → 1 | → 3 |
| 3 | LED4（G16） | 中心（开局） | → 2 | → 4 |
| 4 | LED5（H16） | B 领先 | → 3 | → 5 |
| 5 | LED6（J16） | B 领先 | → 4 | → 6，B 胜 |
| 6 | LED7（K18） | B 胜（锁定） | 无效 | 无效 |
| 数码管时段 | DIG1 | DIG2 | DIG3 | DIG4 |
|---|---|---|---|---|
| 前 1 秒 | A 次数十位 | A 次数个位 | B 次数十位 | B 次数个位 |
| 后 1 秒 | pos（0~6） | 灭 | 灭 | 灭 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `btn_a` | input | `K15` | SW1 |
| `btn_b` | input | `J14` | SW2 |
| `btn_rst` | input | `J15` | SW3 |
| `led0` | output | `F14` | LED1 |
| `led1` | output | `F13` | LED2 |
| `led2` | output | `F16` | LED3 |
| `led3` | output | `G16` | LED4 |
| `led4` | output | `H16` | LED5 |
| `led5` | output | `J16` | LED6 |
| `led6` | output | `K18` | LED7 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.3_cyclic_light`

**功能**：8 路循环彩灯

**芯片**：无（行为级实现）

**端口**：输入 `clk`；输出 `led0` `led1` `led2` `led3` `led4` `led5` `led6` `led7`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 步 | 8 位码 | LED1~LED8 | 阶段 |
|---|---|---|---|
| 0 | 10000000 | ●○○○○○○○ | ①单灯 |
| 1 | 01000000 | ○●○○○○○○ | ①单灯 |
| 2 | 00100000 | ○○●○○○○○ | ①单灯 |
| 3 | 00010000 | ○○○●○○○○ | ①单灯 |
| 4 | 00001000 | ○○○○●○○○ | ①单灯 |
| 5 | 00000100 | ○○○○○●○○ | ①单灯 |
| 6 | 00000010 | ○○○○○○●○ | ①单灯 |
| 7 | 00000001 | ○○○○○○○● | ①单灯 |
| 8 | 11000000 | ●●○○○○○○ | ②双灯 |
| 9 | 01100000 | ○●●○○○○○ | ②双灯 |
| 10 | 00110000 | ○○●●○○○○ | ②双灯 |
| 11 | 00011000 | ○○○●●○○○ | ②双灯 |
| 12 | 00001100 | ○○○○●●○○ | ②双灯 |
| 13 | 00000110 | ○○○○○●●○ | ②双灯 |
| 14 | 00000011 | ○○○○○○●● | ②双灯 |
| 15 | 00000110 | ○○○○○●●○ | ②双灯 |
| 16 | 00001100 | ○○○○●●○○ | ②双灯 |
| 17 | 00011000 | ○○○●●○○○ | ②双灯 |
| 18 | 00110000 | ○○●●○○○○ | ②双灯 |
| 19 | 01100000 | ○●●○○○○○ | ②双灯 |
| 20 | 11000000 | ●●○○○○○○ | ②双灯 |
| 21 | 00110000 | ○○●●○○○○ | ③扩展 |
| 22 | 10000001 | ●○○○○○○● | ③扩展 |
| 23 | 01000010 | ○●○○○○●○ | ③扩展 |
| 24 | 00100100 | ○○●○○●○○ | ③扩展 |
| 25 | 00011000 | ○○○●●○○○ | ③扩展 |
| 26 | 00100100 | ○○●○○●○○ | ③扩展 |
| 27 | 01000010 | ○●○○○○●○ | ③扩展 |
| 28 | 10000001 | ●○○○○○○● | ③扩展 |
| 29 | 00110000 | ○○●●○○○○ | ③扩展 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `led0` | output | `F14` | LED1 |
| `led1` | output | `F13` | LED2 |
| `led2` | output | `F16` | LED3 |
| `led3` | output | `G16` | LED4 |
| `led4` | output | `H16` | LED5 |
| `led5` | output | `J16` | LED6 |
| `led6` | output | `K18` | LED7 |
| `led7` | output | `N15` | LED8/数码管B |


---

# `lab5_5.12.4_freq_meter`

**功能**：4 位数字频率计

**芯片**：无（行为级实现）

**端口**：输入 `clk` `sig` `g1` `g0`；输出 `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 闸门 | 计数含义 | 显示（kHz） |
|---|---|---|
| 1ms | f/1000 | `1234` |
| 10ms | kHz×10 | `123.4` |
| 100ms | kHz×100 | `12.34` |
| 1s | f（Hz） | `1.234` |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `sig` | input | `H14` | SW5 |
| `g1` | input | `K15` | SW1 |
| `g0` | input | `J14` | SW2 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.5_digital_clock`

**功能**：24 小时数字钟

**芯片**：无（行为级实现）

**端口**：输入 `clk` `run` `sel` `set_h` `set_m`；输出 `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4` `chime`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| sel | DIG1 | DIG2 | DIG3 | DIG4 |
|---|---|---|---|---|
| 0 | 分十位 | 分个位 | 秒十位 | 秒个位 |
| 1 | 时十位 | 时个位 | 分十位 | 分个位 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `run` | input | `K15` | SW1 |
| `sel` | input | `J14` | SW2 |
| `set_h` | input | `J15` | SW3 |
| `set_m` | input | `H13` | SW4 |
| `chime` | output | `K18` | LED7 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.6_call_6way`

**功能**：6 路呼叫器

**芯片**：无（行为级实现）

**端口**：输入 `clk` `k1` `k2` `k3` `k4` `k5` `k6` `ack`；输出 `led1` `led2` `led3` `led4` `led5` `led6` `alarm` `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 事件 | 现象 |
|---|---|
| 按 i 号呼叫 | LEDi 亮，数码管显示 i，报警灯亮 2 秒 |
| 再按 j 号 | 数码管变 j，先前各路灯保持 |
| 按应答键 | 当前显示那一路灯灭 |
| 倒计时 ≤5 秒 | 报警灯 1Hz 闪烁 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `k1` | input | `K15` | SW1 |
| `k2` | input | `J14` | SW2 |
| `k3` | input | `J15` | SW3 |
| `k4` | input | `H13` | SW4 |
| `k5` | input | `H14` | SW5 |
| `k6` | input | `G13` | SW6 |
| `ack` | input | `G14` | KEY |
| `led1` | output | `F14` | LED1 |
| `led2` | output | `F13` | LED2 |
| `led3` | output | `F16` | LED3 |
| `led4` | output | `G16` | LED4 |
| `led5` | output | `H16` | LED5 |
| `led6` | output | `J16` | LED6 |
| `alarm` | output | `K18` | LED7 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.7_traffic_light`

**功能**：交通灯控制器

**芯片**：无（行为级实现）

**端口**：输入 `clk` `ts1` `ts0`；输出 `mr` `my` `mg` `sr` `sy` `sg` `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 状态 | 主干道 | 次干道 | 时长 |
|---|---|---|---|
| 0 | 绿 | 红 | T1（15/20/30/45s） |
| 1 | 黄 | 红 | 5s |
| 2 | 红 | 绿 | T1 |
| 3 | 红 | 黄 | 5s |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `ts1` | input | `K15` | SW1 |
| `ts0` | input | `J14` | SW2 |
| `mr` | output | `F14` | LED1 |
| `my` | output | `F13` | LED2 |
| `mg` | output | `F16` | LED3 |
| `sr` | output | `G16` | LED4 |
| `sy` | output | `H16` | LED5 |
| `sg` | output | `J16` | LED6 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |


---

# `lab5_5.12.8_quiz_buzzer`

**功能**：6 路抢答器

**芯片**：无（行为级实现）

**端口**：输入 `clk` `k1` `k2` `k3` `k4` `k5` `k6` `host`；输出 `led1` `led2` `led3` `led4` `seg_a` `seg_b` `seg_c` `seg_d` `seg_e` `seg_f` `seg_g` `seg_dp` `dig1` `dig2` `dig3` `dig4`

## 接线图

（无芯片，行为级实现）

## 真值表 / 状态表

| 事件 | 现象 |
|---|---|
| 主持人短按 | 4 灯亮，开始 10 秒倒计时 |
| 选手 i 抢答 | 数码管显示 i，倒计时停止 |
| 10 秒无人 | 灯灭，显示 0 |
| 剩 5 秒 | 4 灯 1Hz 闪烁 |
| 长按主持人键 | 复位 |

## 引脚表

| 端口 | 方向 | 引脚 | 板载 |
|---|---|---|---|
| `clk` | input | `J18` | 50MHz |
| `k1` | input | `K15` | SW1 |
| `k2` | input | `J14` | SW2 |
| `k3` | input | `J15` | SW3 |
| `k4` | input | `H13` | SW4 |
| `k5` | input | `H14` | SW5 |
| `k6` | input | `G13` | SW6 |
| `host` | input | `G14` | KEY |
| `led1` | output | `F14` | LED1 |
| `led2` | output | `F13` | LED2 |
| `led3` | output | `F16` | LED3 |
| `led4` | output | `G16` | LED4 |
| `seg_a` | output | `M14` | 数码管A |
| `seg_b` | output | `N15` | LED8/数码管B |
| `seg_c` | output | `J17` | 数码管C |
| `seg_d` | output | `L17` | 数码管D |
| `seg_e` | output | `L16` | 数码管E |
| `seg_f` | output | `M13` | 数码管F |
| `seg_g` | output | `H17` | 数码管G |
| `seg_dp` | output | `L18` | DP |
| `dig1` | output | `M16` | DIG1 |
| `dig2` | output | `K17` | DIG2 |
| `dig3` | output | `N17` | DIG3 |
| `dig4` | output | `N18` | DIG4 |
