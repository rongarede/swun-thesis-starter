# 维护说明

## skill 副本同步

本仓库 `skill/` 是 `~/.claude/skills/swun-thesis-docx-banshi1`（开发主仓）的
发布副本。主仓更新后同步：

```bash
rsync -a --delete \
  --exclude='.git' --exclude='tests' --exclude='__pycache__' \
  --exclude='.pytest_cache' --exclude='results.tsv' \
  --exclude='.gitignore' --exclude='pytest.ini' \
  ~/.claude/skills/swun-thesis-docx-banshi1/ skill/

# 同步后必须重新匿名化内置模板（rsync 会带回未匿名版本）
python3 tools/anonymize_template.py \
  --input skill/assets/swun_banshi1_reference.docx \
  --output skill/assets/swun_banshi1_reference.docx
```

匿名化脚本退出码非零 = 仍残留敏感词，禁止提交。

## 发布前检查

```bash
# 1. 论文骨架可构建（六步全 PASS）
cd thesis && xelatex main.tex && cd ..
bash skill/scripts/main.sh "$(pwd)/thesis"

# 2. 全仓敏感词扫描（含 docx 解包；零命中才能推送）
python3 tools/anonymize_template.py --scan-repo .
```

敏感词清单统一维护在 `tools/anonymize_template.py`（黑名单本体，
扫描时自动排除该文件自身），其他任何文件禁止出现明文敏感词。
