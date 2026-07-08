#!/usr/bin/env bash
# 生成 output/cli-examples/ 代表图 — 每个 plot 子命令一张。
# 与 scripts/cli_examples/ 不同：那里教用法，这里只产出最具代表性的单张结果。
set -euo pipefail
cd "$(dirname "$0")"

OUT="cli-examples"

echo "=== char-cdf (满命 CDF) ==="
genshin-wish plot char-cdf --n-up 7 --loss 0 -o "$OUT/"

echo "=== char-pdf (满命 PDF) ==="
genshin-wish plot char-pdf --n-up 7 --loss 0 -o "$OUT/"

echo "=== char-fan 3-interval ==="
genshin-wish plot char-fan --n-up 7 --loss 0 --interval 3 -o "$OUT/"

echo "=== char-fan 5-interval ==="
genshin-wish plot char-fan --n-up 7 --loss 0 --interval 5 -o "$OUT/"

echo "=== char-fan + pulls-seq (n_up 自动推断) ==="
genshin-wish plot char-fan --interval 5 \
  --pulls-seq "68,79+11,77+80,77,76+74,80+66,74,78,78,32+79,31+75" \
  -o "$OUT/"

echo "=== player-luck (个人百分位对照) ==="
genshin-wish plot player-luck \
  --pulls-seq "68,79+11,77+80,77,76+74,80+66,74,78,78,32+79,31+75" \
  -o "$OUT/"

echo "=== nstd-bar (常驻数分布) ==="
genshin-wish plot nstd-bar --n-up 7 --loss 0 -o "$OUT/"

echo "=== nstd-pdf (条件抽数分布) ==="
genshin-wish plot nstd-pdf --n-up 7 --n-std 2 --loss 0 -o "$OUT/"

echo "=== weapon-cdf (定轨 CDF) ==="
genshin-wish plot weapon-cdf --count-a 1 --ep 0 --pity 0 -o "$OUT/"

echo "=== radiance-seq (给定序列) ==="
genshin-wish plot radiance-seq --seq "1,2,2,1,2,2,1,1,1,2" -o "$OUT/"

echo "=== radiance-bar (n_up=100) ==="
genshin-wish plot radiance-bar --n-up 100 --loss 0 -o "$OUT/"

echo "=== joint-cdf (C2 + R1) ==="
genshin-wish plot joint-cdf --char-up 3 --weapon-count 1 --char-loss 0 -o "$OUT/"

echo ""
echo "Done — $OUT/"
ls -1 "$OUT/"
