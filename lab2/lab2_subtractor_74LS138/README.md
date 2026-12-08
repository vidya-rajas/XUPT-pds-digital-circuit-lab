# lab2_subtractor_74LS138

**Experiment 2 - Full subtractor (74LS138 + 74LS20)**

- Device: Pango Logos **PGL22G** / speed grade **-6** / package **MBG324**
- Top module: `subtractor`
- Project file: `lab2_subtractor_74LS138.pds`

## 端口与引脚

输入 A / B / C0（被减数、减数、低位借位），输出 S（差）、C1（借位）

引脚沿用原来的 ALLJIA.fdc 约束（见 `constr/lab2_subtractor_74LS138.fdc`），需要改动时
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
lab2_subtractor_74LS138/
  lab2_subtractor_74LS138.pds           PDS 工程文件（双击打开）
  rtl/subtractor.v            顶层设计（模块名 subtractor）
  rtl/gate74LS*.v      门电路行为模型，已加入工程
  constr/lab2_subtractor_74LS138.fdc    引脚约束
  sim/                 门电路 testbench（未加入工程，需要时自行 Add File）
```

## 设计要点

差   S  = Σm(1,2,4,7) = NAND(Y1,Y2,Y4,Y7)
借位 C1 = Σm(1,2,3,7) = NAND(Y1,Y2,Y3,Y7)

## 使用方法

1. PDS 启动页的 Recent 列表里点 `lab2_subtractor_74LS138`（或 File → Open Project 选 `lab2_subtractor_74LS138.pds`）。
2. Design Flow 里依次跑 Compile → Synthesize → Device Map → Place & Route → Generate Bitstream。
3. 以后换设计时可以只替换 `rtl/subtractor.v`，只要模块名保持 `subtractor`、端口名保持上表，约束就能复用。

<!-- CHIPS-AUTO-START -->
## 芯片与引脚（本工程直接可查）

### 用到的芯片

| 型号 | 功能 | 数量 | 位号 |
|---|---|:--:|---|
| `74LS138` | 3 线-8 线译码器（16 脚） | 1 | U1 |
| `74LS20` | 双 4 输入与非门（14 脚） | 1 | U2 |

**顶层端口**：输入 `B` `A` `C0`；输出 `S` `C1`

### 引脚图

#### 74LS138 —— 3 线-8 线译码器（16 脚）

![74LS138 引脚图](../../docs/chips/74LS138.png)


```
  A ──┤A        │
  B ──┤B   Y0   ├── Y0（低有效）
  C ──┤C   Y1   ├── Y1
 G2A ─┤G2A ...  │        G1=1 且 G2A=G2B=0 时选通
 G2B ─┤G2B Y7   ├── Y7
  G1 ─┤G1       │
       └────────┘
```

| 脚号 | 名称 | 方向 | 脚号 | 名称 | 方向 |
|:--:|---|---|:--:|---|---|
| 1 | A（低位地址） | 入 | 16 | VCC | 电源 |
| 2 | B | 入 | 15 | Y0 | 出 |
| 3 | C（高位地址） | 入 | 14 | Y1 | 出 |
| 4 | G2A（低有效使能） | 入 | 13 | Y2 | 出 |
| 5 | G2B（低有效使能） | 入 | 12 | Y3 | 出 |
| 6 | G1（高有效使能） | 入 | 11 | Y4 | 出 |
| 7 | Y7 | 出 | 10 | Y5 | 出 |
| 8 | GND | 地 | 9 | Y6 | 出 |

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
| `A` | — | `U1.C` | **顶层输入** |
| `B` | — | `U1.B` | **顶层输入** |
| `C0` | — | `U1.A` | **顶层输入** |
| `Y7` | `U1.Y7` | `U2.D1`、`U2.D2` |  |
| `Y6` | `U1.Y6` | — |  |
| `Y5` | `U1.Y5` | — |  |
| `Y4` | `U1.Y4` | `U2.C1` |  |
| `Y3` | `U1.Y3` | `U2.C2` |  |
| `Y2` | `U1.Y2` | `U2.B1`、`U2.B2` |  |
| `Y1` | `U1.Y1` | `U2.A1`、`U2.A2` |  |
| `Y0` | `U1.Y0` | — |  |
| `S` | `U2.Y1` | — | **顶层输出** |
| `C1` | `U2.Y2` | — | **顶层输出** |

**每片芯片的引脚连接**

- `74LS138 U1`：`C`=A　`B`=B　`A`=C0　`Y7`=Y7　`Y6`=Y6　`Y5`=Y5　`Y4`=Y4　`Y3`=Y3　`Y2`=Y2　`Y1`=Y1　`Y0`=Y0
- `74LS20 U2`：`A1`=Y1　`B1`=Y2　`C1`=Y4　`D1`=Y7　`Y1`=S　`A2`=Y1　`B2`=Y2　`C2`=Y3　`D2`=Y7　`Y2`=C1

<!-- CHIPS-AUTO-END -->
