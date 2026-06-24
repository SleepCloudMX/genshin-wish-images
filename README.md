# genshin-wish 图表

[genshin-wish](https://github.com/SleepCloud/genshin-wish) 生成的全部图表。所有图像由解析计算（非蒙特卡洛）生成，展示原神抽卡的概率分布。

## 角色池

### 累积分布函数 (CDF)

满命（7 UP）在不同连歪次数下的达成概率曲线。

<img src="character/cdf/n=7/n=7,miss=0.png" width="720" alt="满命 CDF miss=0">

### 幸运扇形图

平均每 UP 消耗的欧非区间分布，区间越宽越欧/非。

<img src="character/fan-5interval/miss0.png" width="720" alt="Fan chart miss=0">

### 达成概率柱状图

给定抽数内达成 n_up 的概率。每个条是一抽，蓝色 = 该抽刚好达成，红色 = 已经达成。

<img src="character/column/miss0.png" width="720" alt="Success column miss=0">

### 金数分布

出金数与总抽数的联合分布。

<img src="character/rolls2gold/stack/miss0.png" width="720" alt="Stacked rolls2gold miss=0">

### 长期欧非演变

500 个 UP 的累计抽数分位区间，随 UP 数收敛。

<img src="character/long-term/N1=0,N2=500/long-term.png" width="720" alt="Long term luck 500 UP">

### 常驻角色数分布

满命（7 UP）时歪出常驻数量的概率分布。

<img src="character/std/std-dist/n_up=7/n7-k0.png" width="720" alt="n_std bar n=7 k=0">

全局热力图：行 = n_up，列 = n_std，颜色 = 概率。

<img src="character/std/std-dist/heatmap/heatmap-k0.png" width="600" alt="n_std heatmap k=0">

## 武器池

### 定轨 CDF

不同出金数（1-4 金）条件下的达成概率。

<img src="weapon/cdf-gold1.png" width="720" alt="Weapon CDF gold 1">

## 十连多金概率

一次十连中出现多金的概率（角色池/武器池）。

<img src="multi-gold/character-2gold.png" width="600" alt="Multi gold character">
