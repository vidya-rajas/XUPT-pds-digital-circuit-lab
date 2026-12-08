# lab2_parity_74LS139

**Experiment 2 - 3-bit parity checker (74LS139 + 74LS20 + 74LS04)**

- Device: Pango Logos **PGL22G** / speed grade **-6** / package **MBG324**
- Top module: `parity_checker`
- Project file: `lab2_parity_74LS139.pds`

## 端口与引脚

输入 A / B / C0（三位数据），输出 S（奇校验）、C1（偶校验）

引脚沿用原来的 ALLJIA.fdc 约束（见 `constr/lab2_parity_74LS139.fdc`），需要改动时
可在 User Constraint Editor 里改，或直接编辑这个 fdc 文件。

| Port | Dir | Pin | IO Standard |
|------|-----|-----|-------------|
| A | input | G13 | LVCMOS33 |
| B | input | H14 | LVCMOS33 |
| C0 | input | H13 | LVCMOS33 |
| S | output | K18 | LVCMOS33 |
| C1 | output | N15 | LVCMOS33 |

## 目录说明

```
lab2_parity_74LS139/
  lab2_parity_74LS139.pds           PDS 工程文件（双击打开）
  rtl/parity_checker.v            顶层设计（模块名 parity_checker）
  rtl/gate74LS*.v      门电路行为模型，已加入工程
  constr/lab2_parity_74LS139.fdc    引脚约束
  sim/                 门电路 testbench（未加入工程，需要时自行 Add File）
```

## 设计要点

奇校验 S  = Σm(1,2,4,7) = NAND(Y1_1, Y1_2, Y2_0, Y2_3)
偶校验 C1 = Σm(0,3,5,6) = NAND(Y1_0, Y1_3, Y2_1, Y2_2)

两个译码器的使能必须互补：G1 = C0，G2 = /C0。若把 G1 接死 0，
译码器 1 在 C0=1 时仍会输出 0，会让另一组与非门误判，导致两个校验灯同时亮。

## 使用方法

1. PDS 启动页的 Recent 列表里点 `lab2_parity_74LS139`（或 File → Open Project 选 `lab2_parity_74LS139.pds`）。
2. Design Flow 里依次跑 Compile → Synthesize → Device Map → Place & Route → Generate Bitstream。
3. 以后换设计时可以只替换 `rtl/parity_checker.v`，只要模块名保持 `parity_checker`、端口名保持上表，约束就能复用。

<!-- CHIPS-AUTO-START -->
## 芯片与引脚（本工程直接可查）

### 用到的芯片

| 型号 | 功能 | 数量 | 位号 |
|---|---|:--:|---|
| `74LS04` | 六反相器（14 脚） | 1 | U_NOT |
| `74LS139` | 双 2 线-4 线译码器（16 脚） | 1 | U_DEC |
| `74LS20` | 双 4 输入与非门（14 脚） | 1 | U_NAND |

**顶层端口**：输入 `B` `A` `C0`；输出 `S` `C1`

### 引脚图

#### 74LS04 —— 六反相器（14 脚）

![74LS04 引脚图](../../docs/chips/74LS04.png)


```
  A1 ──┤▷o├── Y1        Y = ¬A
```

| 脚号 | 名称 | 脚号 | 名称 | 脚号 | 名称 |
|:--:|---|:--:|---|:--:|---|
| 1 | 1A（入） | 3 | 2A | 5 | 3A |
| 2 | 1Y（出） | 4 | 2Y | 6 | 3Y |
| 7 | GND | 14 | VCC | | |
| 9 | 4A | 11 | 5A | 13 | 6A |
| 8 | 4Y | 10 | 5Y | 12 | 6Y |

#### 74LS139 —— 双 2 线-4 线译码器（16 脚）

![74LS139 引脚图](../../docs/chips/74LS139.png)


| 脚号 | 名称 | 方向 | 脚号 | 名称 | 方向 |
|:--:|---|---|:--:|---|---|
| 1 | 1G（低有效使能） | 入 | 16 | VCC | 电源 |
| 2 | 1A | 入 | 15 | 2G | 入 |
| 3 | 1B | 入 | 14 | 2A | 入 |
| 4 | 1Y0 | 出 | 13 | 2B | 入 |
| 5 | 1Y1 | 出 | 12 | 2Y0 | 出 |
| 6 | 1Y2 | 出 | 11 | 2Y1 | 出 |
| 7 | 1Y3 | 出 | 10 | 2Y2 | 出 |
| 8 | GND | 地 | 9 | 2Y3 | 出 |

#### 74LS20 —— 双 4 输入与非门（14 脚）

![74LS20 引脚图](../../docs/chips/74LS20.png)


Y = ¬(A·B·C·D)，两个门互相独立。

| 脚号 | 名称 | 方向 | 脚号 | 名称 | 方向 |
|:--:|---|---|:--:|---|---|
| 1 | 1A | 入 | 14 | VCC | 电源 |
| 2 | 1B | 入 | 13 | 2D | 入 |
| 3 | NC | — | 12 | 2C | 入 |
| 4 | 1C | 入 | 11 | NC | — |
| 5 | 1D | 入 | 10 | 2B | 入 |
| 6 | 1Y | 出 | 9 | 2A | 入 |
| 7 | GND | 地 | 8 | 2Y | 出 |

### 本工程的连接

| 网络 | 驱动端 | 负载端 | 类型 |
|---|---|---|---|
| `C0` | — | `U_NOT.A1`、`U_DEC.G1` | **顶层输入** |
| `nC` | `U_NOT.Y1` | `U_DEC.G2` |  |
| `n1` | `U_NOT.Y2` | — |  |
| `n2` | `U_NOT.Y3` | — |  |
| `n3` | `U_NOT.Y4` | — |  |
| `n4` | `U_NOT.Y5` | — |  |
| `n5` | `U_NOT.Y6` | — |  |
| `B` | — | `U_DEC.B1`、`U_DEC.B2` | **顶层输入** |
| `A` | — | `U_DEC.A1`、`U_DEC.A2` | **顶层输入** |
| `Y1_3` | `U_DEC.Y1_3` | `U_NAND.B2` |  |
| `Y1_2` | `U_DEC.Y1_2` | `U_NAND.B1` |  |
| `Y1_1` | `U_DEC.Y1_1` | `U_NAND.A1` |  |
| `Y1_0` | `U_DEC.Y1_0` | `U_NAND.A2` |  |
| `Y2_3` | `U_DEC.Y2_3` | `U_NAND.D1` |  |
| `Y2_2` | `U_DEC.Y2_2` | `U_NAND.D2` |  |
| `Y2_1` | `U_DEC.Y2_1` | `U_NAND.C2` |  |
| `Y2_0` | `U_DEC.Y2_0` | `U_NAND.C1` |  |
| `S` | `U_NAND.Y1` | — | **顶层输出** |
| `C1` | `U_NAND.Y2` | — | **顶层输出** |

**每片芯片的引脚连接**

- `74LS04 U_NOT`：`A1`=C0　`Y1`=nC　`Y2`=n1　`Y3`=n2　`Y4`=n3　`Y5`=n4　`Y6`=n5
- `74LS139 U_DEC`：`G1`=C0　`B1`=B　`A1`=A　`Y1_3`=Y1_3　`Y1_2`=Y1_2　`Y1_1`=Y1_1　`Y1_0`=Y1_0　`G2`=nC　`B2`=B　`A2`=A　`Y2_3`=Y2_3　`Y2_2`=Y2_2　`Y2_1`=Y2_1　`Y2_0`=Y2_0
- `74LS20 U_NAND`：`A1`=Y1_1　`B1`=Y1_2　`C1`=Y2_0　`D1`=Y2_3　`Y1`=S　`A2`=Y1_0　`B2`=Y1_3　`C2`=Y2_1　`D2`=Y2_2　`Y2`=C1

<!-- CHIPS-AUTO-END -->
