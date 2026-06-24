<h1 align="left">genshin-wish 图表</h1>

> [genshin-wish](https://github.com/SleepCloud/genshin-wish) 生成的全部图表。所有图像由解析计算（非蒙特卡洛）生成，展示原神抽卡的概率分布。

[TOC]

## 角色池

### 累积分布函数 (CDF)

> 全部图像见 [character/cdf/](character/cdf/)。

#### CDF 曲线

满命（7 UP）在不同连歪次数下的达成概率曲线。

<img src="character/cdf/n=7/n=7,miss=0.png" width="720" alt="满命 CDF miss=0">

#### 常用分位数表格

<img src="character/cdf/n=7/n=7-heatmap.png" alt="n=7-heatmap" style="zoom:50%;" />



### 不同命座的抽数分布

#### 幸运扇形图

> 全部图像（非稳态情况）见 [character/fan-5interval/](character/fan-5interval/) 或 [character/fan-3interval/](character/fan-3interval/)。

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

> 全部图像见 [character/long-term/](character/long-term/)。

500 个 UP 的累计抽数分位区间，随 UP 数收敛。

（1）完整图

<img src="character/long-term/N1=0,N2=500/long-term.png" width="720" alt="Long term luck 500 UP">

（2）前 100 限定

<img src="character/long-term/N1=0,N2=500/100.png" alt="100" style="zoom:50%;" />

（3）101 - 200 限定

<img src="character/long-term/N1=0,N2=500/200.png" alt="200" style="zoom:50%;" />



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

## 十连多金概率

> 全部图像见 [multi-gold/](multi-gold/)。

一次十连中出现多金的概率（角色池/武器池）。

（1）角色池 2 金

<img src="multi-gold/character-2gold.png" width="600" alt="Multi gold character">

（2）武器池 2 金

<img src="multi-gold/weapon-2gold.png" width="600" alt="Multi gold weapon">
