# 全部工程的接线（FPGA 引脚 ↔ 板载资源）

> 这里的"接线"不是跳线，而是**约束文件里把哪个信号分配到哪个物理引脚**。
> 烧录后开关、LED、数码管自然连到对应信号，不需要任何实物连接。

## 板载资源对照

| 资源 | 从左到右 | 引脚 |
|---|---|---|
| 拨码开关 | SW1 SW2 SW3 SW4 SW5 SW6 | `K15` `J14` `J15` `H13` `H14` `G13` |
| LED | LED1 … LED8 | `F14` `F13` `F16` `G16` `H16` `J16` `K18` `N15` |
| 瞬时按键 | KEY | `G14` |
| 数码管段 | A B C D E F G DP | `M14` `N15` `J17` `L17` `L16` `M13` `H17` `L18` |
| 数码管位选 | DIG1 DIG2 DIG3 DIG4 | `M16` `K17` `N17` `N18` |
| 晶振 | 27MHz / 50MHz | `H18` / `J18` |

⚠️ **`N15` 是复用脚**：它既是 LED8，又是数码管的 B 段。用到数码管的工程（lab5 全部）里，
`N15` 被数码管占用，不能再当 LED8 用。

---

## lab1 门电路（5 个）

| 工程 | 输入 | 输出 |
|---|---|---|
| `lab1_and_gate` | a=K15(SW1)　b=J14(SW2) | f=F14(LED1) |
| `lab1_or_gate` | a=K15(SW1)　b=J14(SW2) | f=F14(LED1) |
| `lab1_xor_gate` | a=K15(SW1)　b=J14(SW2) | f=F14(LED1) |
| `lab1_and_or_gate` | a=K15(SW1) b=J14(SW2) c=J15(SW3) d=H13(SW4) | f=F14(LED1) |
| `lab1_nand_74LS00` | a1=K15 b1=J14　a2=J15 b2=H13　a3=H14 b3=G13 | y1=J16(LED6)　y2=K18(LED7)　y3=N15(LED8) |

前四个都是「两个/四个开关进、一颗灯出」，只有 `lab1_nand` 用满 6 个开关、输出 3 颗灯。

## lab2 组合逻辑（4 个）

| 工程 | 输入 | 输出 |
|---|---|---|
| `lab2_parity_74LS139` | A=G13(SW6)　B=H14(SW5)　C0=H13(SW4) | S=K18(LED7)　C1=N15(LED8) |
| `lab2_subtractor_74LS138` | A=G13(SW6)　B=H14(SW5)　C0=H13(SW4) | S=K18(LED7)　C1=N15(LED8) |
| `lab2_bcd_detector_74LS151` | A=G13 B=H14 C=H13 D=J15(SW3) | F=N15(LED8) |
| `lab2_multiplier_2x2_74LS283` | a1=G13 a0=H14　b1=H13 b0=J15 | p0=N15 p1=K18 p2=J16 p3=H16(LED5~8) |

注意 lab2 的开关是从**右边**开始用的（SW6、SW5、SW4…），和 lab1 相反。

## lab3 时序（2 个）

| 工程 | 输入 | 输出 |
|---|---|---|
| `lab3_johnson_counter_74LS74` | rst=K15(SW1)　**exclk=H18(27MHz)** | q3=H16(LED5) q2=J16(LED6) q1=K18(LED7) q0=N15(LED8)　clkout=F14(LED1) |
| `lab3_serial_comparator_74LS112` | a=K15(SW1) b=J14(SW2) **cp=J15(SW3)** rst=H13(SW4) | g=N15(LED8) l=K18(LED7) e=J16(LED6)　cpled=F14(LED1) |

`lab3_johnson` 的时钟走板载 27MHz（自动），`lab3_serial` 的 CP 是**手动开关 J15**。

## lab4 计数器与移位寄存器（19 个）

| 工程 | 输入 | 输出 |
|---|---|---|
| `lab4_counter_mod8_74LS161` + 16 个变体 | clk=J18(50MHz)　rst=J14(SW2) | q3=H16(LED5) q2=J16(LED6) q1=K18(LED7) q0=N15(LED8) |
| `lab4_counter_mod36_74LS161_163` | clk=J18(50MHz)　rst=J14(SW2) | t1=F14(LED1) t0=F13(LED2)　u3=F16(LED3) u2=G16(LED4) u1=H16(LED5) u0=J16(LED6) |
| `lab4_ring_counter_mod8_74LS194` | clk=J18(50MHz)　clr_n=K15(SW1) | qa=G16(LED4) qb=H16(LED5) qc=J16(LED6) qd=K18(LED7) |

**17 个模 8 工程（基础 + start0~start15）接线完全相同**，只有初值不同。

## lab5 综合设计（8 个）

### 5.12.1 多功能运算电路

| 信号 | 引脚 |
|---|---|
| 输入 | a=K15(SW1) b=J14(SW2)　c1=J15(SW3) c0=H13(SW4)　d1=H14(SW5) d0=G13(SW6) |
| 运算指示灯 | led_add=F14(LED1)　led_sub=F13(LED2)　led_mul=F16(LED3) |
| 符号灯 | sign=G16(LED4) |
| 数码管 | seg_a=M14 seg_b=N15 seg_c=J17 seg_d=L17 seg_e=L16 seg_f=M13 seg_g=H17 seg_dp=L18　dig1=M16 dig2=K17 dig3=N17 dig4=N18 |

### 5.12.2 拔河游戏机

| 信号 | 引脚 |
|---|---|
| 输入 | clk=J18 btn_a=K15(SW1) btn_b=J14(SW2) btn_rst=J15(SW3) |
| 7 颗拔河灯 | led0=F14 led1=F13 led2=F16 led3=G16（中心） led4=H16 led5=J16 led6=K18 |
| 数码管 | 同 5.12.1（seg_a…dig4） |

### 5.12.3 循环彩灯

| 信号 | 引脚 |
|---|---|
| 输入 | clk=J18 |
| 8 颗灯 | led0=F14 led1=F13 led2=F16 led3=G16 led4=H16 led5=J16 led6=K18 led7=N15 |

唯一一个用满 8 颗 LED、且不用数码管的工程。

### 5.12.4 数字频率计

| 信号 | 引脚 |
|---|---|
| 输入 | clk=J18　**sig=H14(SW5 位置，被测信号从这里进)**　g1=K15(SW1) g0=J14(SW2) |
| 数码管 | 同 5.12.1 |

### 5.12.5 数字时钟

| 信号 | 引脚 |
|---|---|
| 输入 | clk=J18　run=K15(SW1) sel=J14(SW2) set_h=J15(SW3) set_m=H13(SW4) |
| 报时灯 | chime=K18(LED7) |
| 数码管 | 同 5.12.1 |

### 5.12.6 多路呼叫器

| 信号 | 引脚 |
|---|---|
| 呼叫键 | k1=K15(SW1) k2=J14(SW2) k3=J15(SW3) k4=H13(SW4) k5=H14(SW5) k6=G13(SW6) |
| 应答键 | ack=**G14（板载瞬时按键）** |
| 呼叫指示 | led1=F14 led2=F13 led3=F16 led4=G16 led5=H16 led6=J16（LED1~6） |
| 报警/闪烁 | alarm=K18(LED7) |
| 数码管 | 同 5.12.1 |

### 5.12.7 交通灯控制器

| 信号 | 引脚 |
|---|---|
| 输入 | clk=J18　ts1=K15(SW1) ts0=J14(SW2) |
| 主干道灯 | mr=F14(LED1) my=F13(LED2) mg=F16(LED3) |
| 次干道灯 | sr=G16(LED4) sy=H16(LED5) sg=J16(LED6) |
| 数码管 | 同 5.12.1（DIG1-2 主干道、DIG3-4 次干道） |

### 5.12.8 多路抢答器

| 信号 | 引脚 |
|---|---|
| 选手键 | k1=K15(SW1) … k6=G13(SW6) |
| 主持人键 | host=**G14（板载按键）** |
| 倒计时灯 | led1=F14 led2=F13 led3=F16 led4=G16 |
| 数码管 | 同 5.12.1（DIG1 显示选手号、DIG4 显示倒计时） |

---

## 演示时最该讲清的三件事

1. **输入在哪**：哪个开关是 A、哪个是 B；时钟是板载晶振还是手动开关；
2. **输出在哪**：哪颗灯对应哪个信号；数码管哪位显示什么；
3. **为什么这样接**：例如 lab4 时钟必须走 J18（专用时钟脚），用开关当时钟会报 `Place-0084`。