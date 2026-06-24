# Enum vs Convolution 对比

比较方案二（Enum，指数枚举）与方案三（Conv，迭代卷积）在 n_up=1..20 的速度和等价性。

原始数据见 [data.json](data.json)。

## 等价性

两者在所有 n_up（1..20）下的期望值和分位点完全一致（误差为 0），验证了迭代卷积与枚举的数学等价。完整回归测试覆盖见 `tests/test_long_term.py`（28 个组合，已集成到 CI）。

## 速度

![speed](speed.png)

| n_up | Enum | Conv | 胜者 |
|------|------|------|------|
| 1 | 0.05ms | 0.02ms | Conv |
| 5 | 0.09ms | 0.35ms | Enum |
| 10 | 0.48ms | 1.09ms | Enum |
| 15 | 14.4ms | 2.0ms | Conv |
| 17 | 68ms | 2.7ms | Conv |
| 20 | 611ms | 3.8ms | Conv |

- **n_up ≤ 10**：Enum 更快（< 1ms）。序列数 ≤ 1024，枚举几乎没有开销。
- **n_up ≈ 10-15**：交叉区间。Enum 开始指数爆炸，Conv 保持平稳。
- **n_up ≥ 15**：Conv 碾压。n_up=20 时快 160×。

Conv 的时间复杂度 $O(n_\text{up}^2 \cdot m \cdot \log(n_\text{up} \cdot m))$ 在 n_up ≤ 20 时几乎平坦（~2-4ms），而 Enum 的 $O(2^{n_\text{up}})$ 在 n_up=20 时已至 611ms。

## 结论

- **n_up ≤ 10** 用 Enum（当前 `character.up_distribution` 的实现），快且支持多目标统计（常驻计数）。
- **n_up > 10** 用 Conv（`long_term._solve_exact`），速度优势随 n_up 急剧扩大。
- 当前 `character.up_distribution` 使用 `guarantee_seq` 枚举且无上限检查，若要支持大 n_up 需替换为迭代卷积或加自动切换逻辑。

---

> 数据由 `python scripts/analysis/up_dist_methods.py --enum-vs-conv` 生成。
