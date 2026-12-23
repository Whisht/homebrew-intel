# homebrew-intel

[English](./README.md) | 简体中文

专为 Intel Mac (`x86_64`) 维护的 Homebrew Tap，直接拉取各开源项目在 GitHub Releases 上官方构建的 Intel 预编译二进制包（对于 `eza`、`btop`、`git-delta`、`git`、`wget`、`openssl@3`、`pcre2` 等官方未提供 macOS Intel Release 二进制的项目，由本仓库 GitHub Actions 在云端自动交叉编译为兼容 `macOS 11.0+ x86_64` 的独立预编译包并发布至本仓库 Releases），彻底跳过老款 Mac 漫长的本地源码编译。

通过 GitHub Actions 每天自动检测上游最新 Release 并更新 `Formula/`。

## 使用方法

### 1. 添加 Tap
```bash
brew tap whisht/intel
```

### 2. 安装或替换现有软件
Homebrew 不允许同名的 core 与 tap 公式共存，因此 core 已安装时必须先卸载。若该名字被其他已装公式依赖（如 `openssl@3`、`pcre2`，`opencode-v2` 经 `ripgrep` 依赖它），需要加 `--ignore-dependencies`：
```bash
# 1. 卸载 core 版本（仅 57 个与 homebrew-core 同名的包需要）
brew uninstall --ignore-dependencies eza
# 2. 安装本 Tap 的 Intel 预编译 keg（免本地编译）
brew install whisht/intel/eza

# 只存在于本 Tap 的包无需卸载步骤
brew install whisht/intel/cliamp
```

### 3. 日常更新
```bash
brew update && brew upgrade
```

## 已收录软件列表（共 63 个，除 `openssl@3`（keg-only）与 `pcre2` 外不含底层依赖库）

### 1. 本地常用 CLI 工具
- `aliyun-cli` (`aliyun/aliyun-cli` — 阿里云通用命令行工具，直接安装上游预编译 `x86_64` 二进制，命令名 `aliyun`)
- `bat` (`sharkdp/bat`)
- `carapace` (`carapace-sh/carapace-bin` — 多 Shell 多命令参数补全器)
- `curl` (`stunnel/static-curl` — 静态编译独立 `x86_64` 包，内置 HTTP/3、Zstd、Brotli，零动态库依赖)
- `eza` (`eza-community/eza` — 云端自动预编译独立 `x86_64` 包，无需 `libgit2` 依赖)
- `fish` (`fish-shell/fish-shell` — 官方 Universal 预编译包，内置 PCRE2/terminfo，零动态库依赖)
- `fzf` (`junegunn/fzf`)
- `gh` (`cli/cli`)
- `git` (`git/git` — 云端自动预编译独立 `x86_64` 包，无需 `gettext`/`pcre2` 依赖)
- `git-lfs` (`git-lfs/git-lfs`)
- `jj` (`jj-vcs/jj`)
- `pandoc` (`jgm/pandoc`)
- `ripgrep` (`BurntSushi/ripgrep`)
- `rclone` (`rclone/rclone` — 云存储同步工具，直接安装上游预编译 `x86_64` 二进制)
- `restic` (`restic/restic` — 快速、安全、高效的备份工具，云端重新打包上游预编译 `x86_64` 二进制)
- `starship` (`starship/starship`)
- `tectonic` (`tectonic-typesetting/tectonic` — 现代自包含 TeX/LaTeX 引擎，直接安装上游预编译 `x86_64` 二进制)
- `terminal-notifier` (`julienXX/terminal-notifier` — 命令行发送 macOS 系统通知，直接安装官方 Universal `.app` 包并生成 `bin` 包装脚本)
- `tinytex` (`rstudio/tinytex-releases` — 基于 TeX Live 的轻量便携 LaTeX 发行版，直接安装官方 Universal 预编译包，含 `tlmgr`)
- `tokless` (`HoangP8/tokless` — 面向 AI 编程 Harness 的统一工具流水线，直接安装上游预编译 `x86_64` 单文件二进制并重命名为 `tokless`)
- `wget` (`mirror/wget` — 云端自动静态链接 LibreSSL 预编译独立 `x86_64` 包，零外部动态库依赖)
- `yazi` (`sxyazi/yazi`)
- `zoxide` (`ajeetdsouza/zoxide`)

### 2. Omarchy 现代化 Shell Tools & TUIs
参考 [Omarchy Shell Tools](https://omarchy.org/manual/shell-tools/) 与 [Omarchy TUIs](https://omarchy.org/manual/tuis/)：
- `fd` (`sharkdp/fd`) — `find` 现代替代
- `try` (`tobi/try`) — 临时实验目录管理器 (`try`)
- `lazygit` (`jesseduffield/lazygit`) — Git 终端 TUI
- `lazydocker` (`jesseduffield/lazydocker`) — Docker 终端 TUI
- `btop` (`aristocratos/btop`) — 系统资源监控器（云端自动预编译 `x86_64` 包）
- `herdr` (`herdrdev/herdr`) — 持久终端会话与 AI 编程 Agent 多路复用器
- `cliamp` (`bjarneo/cliamp`) — 复古 Winamp 风格终端音乐播放器
- `fastfetch` (`fastfetch-cli/fastfetch`) — 极速系统信息展示
- `zellij` (`zellij-org/zellij`) — 现代终端复用器
- `neovim` (`neovim/neovim`) — 现代终端编辑器
- `gum` (`charmbracelet/gum`) — 交互式 Shell 脚本组件
- `glow` (`charmbracelet/glow`) — 终端 Markdown 阅读器
- `jq` (`jqlang/jq`) — 命令行 JSON 处理器
- `dust` (`bootandy/dust`) — `du` 磁盘空间分析替代
- `duf` (`muesli/duf`) — `df` 磁盘统计替代
- `bottom` (`ClementTsang/bottom`) — `btm` 进程与系统监控
- `hyperfine` (`sharkdp/hyperfine`) — 命令行基准测试
- `xh` (`ducaale/xh`) — HTTP 请求工具
- `tealdeer` (`tealdeer-rs/tealdeer`) — 极速 Rust 版 `tldr`

### 3. dlvhdr CLI Gems 精选工具
参考 [dlvhdr's List of CLI Gems](https://www.dlvhdr.me/posts/cli-tools)：
- `atuin` (`atuinsh/atuin`) — 现代化多端同步 Shell 历史记录
- `direnv` (`direnv/direnv`) — 基于目录自动加载/卸载环境变量
- `serpl` (`yassinebridi/serpl`) — 类似 VS Code 的全局搜索替换 TUI
- `procs` (`dalance/procs`) — 现代 `ps` 替代工具
- `sd` (`chmln/sd`) — 直观快速的 `sed` 查找替换替代工具
- `curlie` (`rs/curlie`) — 兼具 `curl` 性能与 `httpie` 易用性的 HTTP 工具
- `jnv` (`ynqa/jnv`) — 交互式 JSON 导航与 `jq` 过滤器 TUI
- `gojq` (`itchyny/gojq`) — 纯 Go 实现的 `jq`
- `fx` (`antonmedv/fx`) — 终端交互式 JSON 查看与处理工具
- `jless` (`PaulJuliusMartinez/jless`) — 命令行 JSON 分页阅读器
- `jqp` (`noahgorstein/jqp`) — `jq` 交互式 TUI 演练场
- `git-delta` (`dandavison/delta`) — Git / diff 语法高亮分页器（云端自动预编译 `x86_64` 包）
- `diffnav` (`dlvhdr/diffnav`) — 基于 `delta` 的带文件树 Git diff 查看器
- `gh-dash` (`dlvhdr/gh-dash`) — GitHub PR 与 Issue 终端仪表盘 TUI
- `svu` (`caarlos0/svu`) — 语义化版本号管理工具
- `sesh` (`joshmedeski/sesh`) — `tmux` 智能终端会话管理器
- `k9s` (`derailed/k9s`) — Kubernetes 集群管理 TUI
- `freeze` (`charmbracelet/freeze`) — 将代码与终端输出生成精美图片
- `vhs` (`charmbracelet/vhs`) — 用代码编写并录制终端演示 GIF

### 4. 底层库
- `openssl@3` (`openssl/openssl` — 加密与 SSL/TLS 工具库；云端自动交叉编译 Intel `x86_64` keg，替代 `homebrew-core` 在 Intel 上只能本地源码编译的 `openssl@3`，保持 keg-only；仅在你显式安装且未安装其他版本时，Homebrew 会将其链接到 `/usr/local`)
- `pcre2` (`PCRE2project/pcre2` — Perl 兼容正则表达式库；云端自动交叉编译 Intel `x86_64` keg，替代 `homebrew-core` 在 Intel 上只能本地源码编译的 `pcre2`，与 core 一样为普通链接公式，可满足 `opencode-v2` 经 `ripgrep` 声明的 `pcre2` 依赖，升级不再本地编译)

## 如何添加新软件

只需在 [`packages.json`](./packages.json) 中新增一项配置并推送到 `main` 分支，GitHub Actions（或本地运行 `python3 scripts/update_formulas.py <name>`）会自动拉取最新 Release 计算 SHA256 并生成对应的 `Formula/<name>.rb`。
