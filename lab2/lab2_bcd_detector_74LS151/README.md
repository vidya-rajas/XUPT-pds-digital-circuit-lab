# lab2_bcd_detector_74LS151

**Experiment 2 - 8421 BCD illegal-code detector (74LS151)**

- Device: Pango Logos **PGL22G** / speed grade **-6** / package **MBG324**
- Top module: `bcd_detector`
- Project file: `lab2_bcd_detector_74LS151.pds`

## 端口与引脚

输入 D C B A（8421BCD 码），输出 F（1 = 非法码，0 = 合法码）

引脚沿用原来的 ALLJIA.fdc 约束（见 `constr/lab2_bcd_detector_74LS151.fdc`），需要改动时
可在 User Constraint Editor 里改，或直接编辑这个 fdc 文件。

| Port | Dir | Pin | IO Standard |
|------|-----|-----|-------------|
| A | input | G13 | LVCMOS33 |
| B | input | H14 | LVCMOS33 |
| C | input | H13 | LVCMOS33 |
| D | input | J15 | LVCMOS33 |
| F | output | N15 | LVCMOS33 |

## 目录说明

```
lab2_bcd_detector_74LS151/
  lab2_bcd_detector_74LS151.pds           PDS 工程文件（双击打开）
  rtl/bcd_detector.v            顶层设计（模块名 bcd_detector）
  rtl/gate74LS*.v      门电路行为模型，已加入工程
  constr/lab2_bcd_detector_74LS151.fdc    引脚约束
  sim/                 门电路 testbench（未加入工程，需要时自行 Add File）
```

## 设计要点

数据端 D7..D0 = 1110_0000，地址端 C=D, B=C, A=B，STROBE 接 0。
F = 1 表示非法码（10~15），F = 0 表示合法码（0~9）。

## 使用方法

1. PDS 启动页的 Recent 列表里点 `lab2_bcd_detector_74LS151`（或 File → Open Project 选 `lab2_bcd_detector_74LS151.pds`）。
2. Design Flow 里依次跑 Compile → Synthesize → Device Map → Place & Route → Generate Bitstream。
3. 以后换设计时可以只替换 `rtl/bcd_detector.v`，只要模块名保持 `bcd_detector`、端口名保持上表，约束就能复用。

<!-- CHIPS-AUTO-START -->
## 芯片与引脚（本工程直接可查）

### 用到的芯片

| 型号 | 功能 | 数量 | 位号 |
|---|---|:--:|---|
| `74LS151` | 8 选 1 数据选择器（16 脚） | 1 | U_MUX |

**顶层端口**：输入 `D` `C` `B` `A`；输出 `F`

### 引脚图

#### 74LS151 —— 8 选 1 数据选择器（16 脚）

![74LS151 引脚图](../../docs/chips/74LS151.png)

| 脚号 | 名称 | 方向 | 脚号 | 名称 | 方向 |
|:--:|---|---|:--:|---|---|
| 1 | D4 | 入 | 16 | VCC | 电源 |
| 2 | D5 | 入 | 15 | STROBE（低有效使能） | 入 |
| 3 | D6 | 入 | 14 | W（反相输出） | 出 |
| 4 | D7 | 入 | 13 | Y | 出 |
| 5 | A（地址低位） | 入 | 12 | D0 | 入 |
| 6 | B | 入 | 11 | D1 | 入 |
| 7 | C（地址高位） | 入 | 10 | D2 | 入 |
| 8 | GND | 地 | 9 | D3 | 入 |

### 连线图

![lab2_bcd_detector_74LS151 连线图](../../docs/wiring/lab2_bcd_detector_74LS151.png)

> 自动分层布线生成：74LS00/02/04/20 画成标准逻辑符号，其余芯片画成矩形；未使用的门已隐藏。

### 接线表

| 网络 | 驱动（输出脚） | 负载（输入脚） | 类型 |
|---|---|---|---|
| `B` | — | 74LS151 U_MUX.A | **顶层输入** |
| `C` | — | 74LS151 U_MUX.B | **顶层输入** |
| `D` | — | 74LS151 U_MUX.C | **顶层输入** |
| `F` | 74LS151 U_MUX.Y | — | **顶层输出** |

<!-- CHIPS-AUTO-END -->

## 连线图怎么读

![连线图](../../docs/wiring/lab2_bcd_detector_74LS151.png)

| 图中的标注 | 含义 |
|---|---|
| `Din[7..0] = 1110 0000` | 数据端接常量：D7=1、D6=1、D5=1，其余为 0 |
| `C←D、B←C、A←B` | 地址端接输入的高三位，组成 0~7 的地址 |
| `A`（最上面的输入）**未接** | 8421 码的非法码是 101x、11xx，只由 D、C、B 决定，**A 是无关项** |
| `STROBE = 0` | 使能有效（低电平选通） |

于是：地址 5（D=1,C=0,B=1）、6（1,1,0）、7（1,1,1）时输出 1，对应十进制 10~15；
地址 0~4 时输出 0，对应 0~9。这正是"8421BCD 非法码检测"。

> 这也解释了为什么四个输入里只用了 D、C、B 三个：A 取 0 或 1 不影响结果。