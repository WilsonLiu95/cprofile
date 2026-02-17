# cprofile

本地多账号切换工具（Codex + Claude），主打终端交互式切换、账号隔离、用量可视化（进度条）。

## 安装

```bash
npm i -g cprofile
```

## 快速开始

```bash
cprofile
```

默认直接进入账号选择页：
- `↑/↓` 选择账号
- `Enter` 切换并启动
- 输入即搜索
- `R` 刷新用量
- `A` 添加账号

## Shell 集成（推荐）

为了让 `cprofile use ...` 直接影响当前 shell 环境，请在 `~/.zshrc` 或 `~/.bashrc` 里加入：

```bash
source ~/.cprofile/cprofile.sh
```

## 用量说明

- Codex：支持 5h/week 已用/剩余（带缓存）
- Claude：默认显示 `--`；已内置实验探测模式：

```bash
CPROFILE_CLAUDE_USAGE_EXPERIMENTAL=1 cprofile usage --tool claude
```

可选更激进 PTY 探测：

```bash
CPROFILE_CLAUDE_USAGE_EXPERIMENTAL=1 CPROFILE_CLAUDE_USAGE_PTY=1 cprofile usage --tool claude
```

## 文档

- `docs/README.zh-CN.md`
- `docs/QUICKSTART.zh-CN.md`
- `docs/TROUBLESHOOTING.zh-CN.md`
- `docs/NAMING.zh-CN.md`

## 许可证

MIT
