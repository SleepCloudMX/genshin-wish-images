# output/ — 图像仓库

独立 git 仓库，作为 [genshin-wish](https://github.com/SleepCloud/genshin-wish) 的图床，托管所有生成图表。

## 约定

- **图像由脚本生成**，不手动编辑。生成后覆盖即可，git 仅用于分发而非版本控制。
- **目录结构**：保持与项目 `output/` 一致的层次，根目录即 `output/`。
- **README.md**：展示代表性图像（每类 1-2 张），HTML `<img>` 标签，相对路径。
- **`cli/` 已 gitignore**。`cli-examples/` 是手动维护的示例图，加入跟踪。
- **大小管理**：仅新增代码会新增图。若仓库体积过大，可直接删除 `.git` 重建。

## 常见操作

```bash
# 重新生成全部图表后提交 (在项目根目录)
python scripts/main_plot.py
cd output
git add -A
git commit -m "update charts"
git push

# 重建 git 历史（体积过大时）
rm -rf .git && git init && git add -A && git commit -m "init" && git remote add origin <url> && git push -f
```
