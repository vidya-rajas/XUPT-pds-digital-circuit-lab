# lab1_and_gate

**与门演示：AND gate demo (switch + LED)**

- Device: Pango Logos **PGL22G** / speed grade **-6** / package **MBG324**
- Top module: `and_gate`
- Project file: `lab1_and_gate.pds`

## 逻辑

```
f = a & b
```

## 端口与引脚

| Port | Dir | Pin | 说明 |
|------|-----|-----|------|
| a | input | K15 | 开关 |
| b | input | J14 | 开关 |
| f | output | F14 | LED |

## 真值表

| a | b | f |
|---|---|---|
| 0 | 0 | **0** |
| 0 | 1 | **0** |
| 1 | 0 | **0** |
| 1 | 1 | **1** |

两个开关都拨到 1 灯才亮，其余情况灯灭。

## 实现说明

课程包中没有 74LS08（与门）模型，因此用 **74LS00 与非门** 搭出与门：

```
n1 = ~(a & b)      第 1 个门
f  = ~(n1 & n1)    第 2 个门，把 n1 反相
```

工程源文件为 `rtl/and_gate.v` + `rtl/gate74LS00.v`，两个都已登记在 `.pds` 里。
芯片第 3、4 个门未使用，输入已在代码中接地。

## 使用方法

PDS 启动页 Recent 里点本工程，或 File → Open Project 选 `.pds`，
然后 Compile → Synthesize → Device Map → Place & Route → Generate Bitstream。

<!-- CHIPS-AUTO-START -->
## 芯片与引脚（本工程直接可查）

### 用到的芯片

| 型号 | 功能 | 数量 | 位号 |
|---|---|:--:|---|
| `74LS00` | 四 2 输入与非门（14 脚） | 1 | U1 |

**顶层端口**：输入 `a` `b`；输出 `f`

### 引脚图

#### 74LS00 —— 四 2 输入与非门（14 脚）

![74LS00 引脚图](../../docs/chips/74LS00.png)

| 脚号 | 名称 | 方向 | 脚号 | 名称 | 方向 |
|:--:|---|---|:--:|---|---|
| 1 | 1A | 入 | 14 | VCC | 电源 |
| 2 | 1B | 入 | 13 | 4B | 入 |
| 3 | 1Y | 出 | 12 | 4A | 入 |
| 4 | 2A | 入 | 11 | 4Y | 出 |
| 5 | 2B | 入 | 10 | 3B | 入 |
| 6 | 2Y | 出 | 9 | 3A | 入 |
| 7 | GND | 地 | 8 | 3Y | 出 |

### 连线图

![lab1_and_gate 连线图](../../docs/wiring/lab1_and_gate.png)

> 自动分层布线生成：74LS00/02/04/20 画成标准逻辑符号，其余芯片画成矩形；未使用的门已隐藏。

### 接线表

| 网络 | 驱动（输出脚） | 负载（输入脚） | 类型 |
|---|---|---|---|
| `a` | — | 74LS00 U1.A1 | **顶层输入** |
| `b` | — | 74LS00 U1.B1 | **顶层输入** |
| `f` | 74LS00 U1.Y2 | — | **顶层输出** |
| `n1` | 74LS00 U1.Y1 | 74LS00 U1.A2、74LS00 U1.B2 |  |

<!-- CHIPS-AUTO-END -->
