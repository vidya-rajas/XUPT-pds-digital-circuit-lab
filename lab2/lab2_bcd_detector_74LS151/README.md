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

### 本工程的连接

| 网络 | 驱动端 | 负载端 | 类型 |
|---|---|---|---|
| `{1'b1, 1'b1, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}` | — | `U_MUX.Din` |  |
| `D` | — | `U_MUX.C` | **顶层输入** |
| `C` | — | `U_MUX.B` | **顶层输入** |
| `B` | — | `U_MUX.A` | **顶层输入** |
| `F` | `U_MUX.Y` | — | **顶层输出** |

**每片芯片的引脚连接**

- `74LS151 U_MUX`：`Din`={1'b1, 1'b1, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}　`C`=D　`B`=C　`A`=B　`Y`=F

<!-- CHIPS-AUTO-END -->
