# output/ — 图像仓库

独立 git 仓库，作为 genshin-wish 的图床。图像由 `scripts/main_plot.py` 等脚本生成。

## 仓库结构

```
output/
  .git/           ← image repo（push 到 GitHub genshin-wish-images）
  .gitignore      ← 忽略 local-docs/, cli
  README.md       ← 自动生成，禁止手动编辑
  local-docs/     ← 独立 git，仅本地。编辑 local-README.md（../ 前缀），
                     run_copy.sh 生成 README.md（去 ../、设只读），
                     最后在 output/ 仓库只 commit README.md。
                     本地源文件修改后在 local-docs/ 内单独 commit。
  character/ ...  ← 脚本生成的图像
```

## 修改 README

1. 编辑 `local-docs/local-README.md`（`../` 前缀 = 本地预览，copy 时自动去掉）
2. `cd output/local-docs && bash run_copy.sh`
3. `cd .. && git add README.md && git commit -m "update README" && git push`

## 重建 image repo git

图片不需要版本控制，体积过大时直接重建即可。`local-docs/` 不受影响。

> **仅限人工执行**，agent/AI 不得运行以下命令。

```bash
rm -rf .git && git init && git add -A && git commit -m "init"
git remote add origin <url> && git push -f
```
