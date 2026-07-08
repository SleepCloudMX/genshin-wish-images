<h1 align="left">genshin-wish 图表</h1>

> [genshin-wish](https://github.com/SleepCloudMX/genshin-wish) 生成的全部图表。所有图像由解析计算（非蒙特卡洛）生成，展示原神抽卡的概率分布。

[TOC]

## 角色池

### 累积分布函数 (CDF)

> 全部图像见 [character/cdf/](character/cdf/)。

#### CDF 曲线

满命（7 UP）在不同连歪次数下的达成概率曲线。

<img src="character/cdf/n=7/n=7,miss=0.png" width="720" alt="满命 CDF miss=0">

#### 常用分位数表格

<img src="character/cdf/n=7/n=7-heatmap.png" alt="n=7-heatmap" style="zoom:50%;" />



### 每命座抽数分布

#### 幸运扇形图

> 全部图像（非稳态情况）见 [character/fan-5interval/](character/fan-5interval/) 或 [character/fan-3interval/](character/fan-3interval/)。
>
> 与 [长期欧非演变](# 长期欧非演变) 的区别在于，起点不必为 k_miss = 0，更适合单角色的概率可视化。

平均每 UP 消耗的欧非区间分布，区间越宽越欧/非。

<img src="character/fan-5interval/stable.png" width="720" alt="Fan chart stable">



#### 达成概率柱状图

> 全部图像见 [character/column/](character/column/)。

给定抽数内达成 n_up 的概率。

<img src="character/column/miss0.png" width="720" alt="Success column miss=0">



### 固定抽数下的限定数

#### 限定数分布

> 全部图像见 [character/rolls2gold/stack/](character/rolls2gold/stack/) 和 [character/rolls2gold/multi-cdf/](character/rolls2gold/multi-cdf/)。

以下两张图的含义本质上是相同的。

（1）某个抽数对应的垂线上，颜色的长度对应持有 UP 数的概率。

<img src="character/rolls2gold/stack/miss0.png" width="720" alt="Stacked rolls2gold miss=0">

（2）至少获得某限定数的 CDF

<img src="character/rolls2gold/multi-cdf/stable.png" alt="stable" style="zoom:50%;" />



#### 限定数期望

> 全部图像见 [character/rolls2gold/staircase/](character/rolls2gold/staircase/)。

（1）稳态下抽数对应的 UP 数

<img src="character/rolls2gold/staircase/stable.png" alt="stable" style="zoom:50%;" />

（2）已连歪 0 次时，抽到满命就停滞，抽数对应的期望限定数

<img src="character/rolls2gold/staircase/miss0.png" alt="miss0" style="zoom:50%;" />



### 长期欧非演变

#### 5.0 之后（含捕获明光）

> 全部图像见 [character/long-term/N1=0,N2=500](character/long-term/N1=0,N2=500)。

500 个 UP 的累计抽数分位区间，随 UP 数收敛。

（1）完整图

<img src="character/long-term/N1=0,N2=500/long-term.png" width="720" alt="Long term luck 500 UP">

（2）前 100 限定

<img src="character/long-term/N1=0,N2=500/100.png" alt="100" style="zoom:50%;" />

（3）101 - 200 限定

<img src="character/long-term/N1=0,N2=500/200.png" alt="200" style="zoom:50%;" />



#### 5.0 之前（不含捕获明光）

> 全部图像见 [character/long-term/N1=500,N2=0](character/long-term/N1=500,N2=0)。

<img src="character/long-term/N1=500,N2=0/100.png" alt="100" style="zoom:50%;" />



### 限定数 + 常驻角色数

#### 某限定数下常驻数量分布

> 全部图像见 [character/std/std-dist/](character/std/std-dist/)。

满命（7 UP）时歪出常驻数量的概率分布。

<img src="character/std/std-dist/n_up=7/n7-k0.png" width="720" alt="n_std bar n=7 k=0">

#### 全局热力图

> 全部图像见 [character/std/std-dist/heatmap/](character/std/std-dist/heatmap/)。

（1）行 = n_up，列 = n_std，颜色 = 概率。

<img src="character/std/std-dist/heatmap/heatmap-k0.png" width="600" alt="n_std heatmap k=0">

（2）列 = 不同捕获明光状态

<img src="character/std/std-dist/n_up=7/heatmap.png" alt="heatmap" style="zoom:50%;" />

#### 某限定数 + 常驻数的抽数分布

> 全部图像见 [character/std/pulls-dist/](character/std/pulls-dist/)。

（1）PDF

<img src="character/std/pulls-dist/pdf/n7/k0.png" alt="k0" style="zoom:50%;" />

（2）CDF

<img src="character/std/pulls-dist/cdf/n7/s0-k0.png" alt="s0-k0" style="zoom:50%;" />



### 捕获明光次数分布

> 全部图像见 [character/radiance/](character/radiance/)。

获得 n_up 个 UP 过程中触发捕获明光的次数分布。横轴 = 明光次数，纵轴 = 概率，颜色 = k_miss。

（1）n_up=7 热力图

<img src="character/radiance/n_up=7/heatmap.png" width="600" alt="Radiance heatmap n=7">

（2）n_up=100 柱状图

<img src="character/radiance/n_up=100/n100-k0.png" alt="Radiance bar n=100" style="zoom:50%;" />



## 武器池

> 全部图像见 [weapon/](weapon/)。

### 定轨 CDF

不同出金数（1-4 金）条件下的达成概率。

<img src="weapon/cdf-gold1.png" width="720" alt="Weapon CDF gold 1">

### 出金 PDF 与目标 UP 分布

出金概率密度函数与定轨武器所需金数的分布。

（1）出金 PDF

<img src="weapon/pdf.png" alt="weapon pdf" style="zoom:50%;" />

（2）定轨武器 UP 数分布

<img src="weapon/target-one-up.png" alt="weapon target one up" style="zoom:50%;" />

## 角色+武器联合

> 全部图像见 [joint/](joint/)。

角色池与武器池独立卷积的联合抽数分布。`a+b` 表示 C_a + W_b。

（1）6+5 分位点表

<img src="joint/6+5/6+5-heatmap.png" width="720" alt="Joint heatmap 6+5">

（2）6+5 CDF (连歪 0)

<img src="joint/6+5/6+5,miss=0.png" alt="Joint CDF 6+5 miss=0" style="zoom:50%;" />

## 十连多金概率

> 全部图像见 [multi-gold/](multi-gold/)。

一次十连中出现多金的概率（角色池/武器池）。

### 角色池多金

<img src="multi-gold/character-2gold.png" width="600" alt="Multi gold character">

### 武器池多金

<img src="multi-gold/weapon-2gold.png" width="600" alt="Multi gold weapon">

## CLI 单图绘制

> 全部图像见 [cli-examples/](cli-examples/)。由 `output/cli_examples.sh` 生成，展示 `genshin-wish plot` 各子命令的代表性输出。

### 角色池

角色池 CDF 与 PDF。

<img src="cli-examples/cdf-n7-loss0-pity0.png" width="720" alt="char-cdf">

幸运扇形图（5 区间）与叠加个人抽卡记录（n_up 自动推断）。

<img src="cli-examples/fan-n7-loss0-pity0-i5.png" width="720" alt="char-fan">

个人抽卡百分位对照图。"比百分之多少的玩家非"。

<img src="cli-examples/player-luck-n11-loss0-pity0.png" width="720" alt="player-luck">

常驻角色数分布（左）与条件抽数分布（右）。

<img src="cli-examples/nstd-bar-n7-loss0.png" width="360" alt="nstd-bar">
<img src="cli-examples/nstd-pdf-n7-s2-loss0.png" width="360" alt="nstd-pdf">

捕获明光次数分布（n_up=100）。

<img src="cli-examples/radiance-bar-n100-loss0.png" width="600" alt="radiance-bar">

### 武器池

定轨武器 CDF。

<img src="cli-examples/weapon-cdf-a1-pity0-ep0.png" width="720" alt="weapon-cdf">

### 角色+武器联合

C2 + R1 联合 CDF。

<img src="cli-examples/joint-cdf-c3-w1.png" width="720" alt="joint-cdf">

## 算法验证

> 全部图像见 [analysis/](analysis/)。算法原理与实验数据见 [docs/algorithms.md](https://github.com/SleepCloudMX/genshin-wish/blob/main/docs/algorithms.md)。

### 速度对比 (Task 1 — n_up → pulls)

五种角色池求解方案的耗时对比。

dp-pulls O(n²m²) 仅用作基线对比，dp-golds O(n²m) 在精确计算的方法中全面领先。CLT 为近似计算。

各自实验 100 次（特例：dp-pulls 和超过 100 的 dp-state 使用 20 次），去尾 20% 计算平均时间和时间误差（阴影）。

dp-path 使用 y = e^{a x + b} + c 进行拟合，只绘制 ≥ 7 的拟合曲线（< 7 误差大，无意义），dp-state 和 dp-golds 使用 10 之后的数据线性拟合，dp-pulls 和 CLT 使用全量数据线性拟合。拟合曲线使用同色虚线绘制。最后一个点标注斜率或复杂度。

（1）全方法对比

<img src="analysis/task1-n_up-to-pulls/speed.png" width="720" alt="Speed comparison">

（2）dp-golds / dp-state 细节

<img src="analysis/task1-n_up-to-pulls/speed-detail.png" alt="Speed detail" style="zoom:50%;" />

### CLT 近似精度 (Task 1)

CLT 混合矩方法与精确解（dp-golds）的误差，随 n_up 增大快速收敛。n=500 时相对误差约 0.001%。

（1）绝对误差

<img src="analysis/task1-n_up-to-pulls/accuracy-clt-abs/late.png" alt="CLT absolute error late" style="zoom:50%;" />

（2）相对误差

<img src="analysis/task1-n_up-to-pulls/accuracy-clt-rel/late.png" alt="CLT relative error late" style="zoom:50%;" />

（3）按 n_up 细分

<img src="analysis/task1-n_up-to-pulls/accuracy-clt-abs-per-n_up/late.png" alt="CLT error per n_up" style="zoom:50%;" />

### 条件抽数分布 (Task 2 — n_up, n_std → pulls)

给定常驻数量的条件下抽数分布，dp-path vs dp-golds 速度对比。dp-path O(2ⁿ) 在小 n 最快，dp-golds O(n²m) 在 n≥6 全面领先。

<img src="analysis/task2-n_up-n_std-to-pulls/speed.png" width="720" alt="Task 2 speed">

### 常驻角色数分布 (Task 3 — n_up → n_std)

歪出常驻数量的概率分布，dp-path vs dp-golds 速度对比。dp-path O(2ⁿ) 在小 n 最快，dp-golds O(n²m) 在 n≥7 全面领先。

（1）速度对比

<img src="analysis/task3-n_up-to-n_std/speed.png" width="720" alt="Task 3 speed">

（2）n=20 分布示例

<img src="analysis/task3-n_up-to-n_std/distribution-n20.png" alt="Distribution n=20" style="zoom:50%;" />

### 已废弃

以下目录为旧版分析，保留图像但不再更新：

> [analysis/clt-error/](analysis/clt-error/) · [analysis/solver-compare/](analysis/solver-compare/) · [analysis/up_dist_methods/](analysis/up_dist_methods/)
