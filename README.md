# xEnv — 个人开发环境配置备份

我的 macOS（Apple Silicon）个人开发环境配置文件备份，方便换新电脑时一键恢复。

## 技术栈

| 类别 | 工具 |
|---|---|
| Shell | Zsh + Oh My Zsh + Powerlevel10k |
| 终端 | Ghostty |
| 提示符（备选） | Starship（Catppuccin Mocha 主题） |
| 编辑器 | VSCode |
| 字体 | Maple Mono NF CN |
| 包管理器 | Homebrew |
| 编程语言 | Python、Node.js、Go、Rust、C/C++ |

## 新电脑快速配置

```bash
git clone https://github.com/你的用户名/xEnv.git ~/projects/xEnv
cd ~/projects/xEnv
bash install.sh
```

`install.sh` 会自动完成：
1. 安装 Homebrew
2. 通过 Brewfile 安装所有 brew 包和 cask
3. 安装 Oh My Zsh 和 Powerlevel10k 主题
4. 把所有配置文件 symlink 到 `~` 对应位置
5. 批量安装 VSCode 扩展
6. 初始化 git-lfs

跑完之后还需要手动做这几件事：

1. **填写 Git 身份**：编辑 `~/.gitconfig`，把 `YOUR_NAME` 和 `YOUR_EMAIL@example.com` 改成你的真实信息
2. **更新壁纸路径**（可选）：编辑 VSCode `settings.json`，把 `YOUR_WALLPAPER_PATH` 替换成本机图片路径，或者删掉相关 `background.*` 配置
3. **xonsh 用户**（可选）：把 `~/.xonshrc` 里的 `/Users/YOUR_USERNAME/` 改成你的实际路径，或运行 `conda init xonsh` 重新生成
4. **安装 Maple Mono NF CN 字体**：[GitHub releases](https://github.com/subframe7536/maple-font/releases) 下载安装
5. **重启终端**

## 仓库目录结构

```
shell/                     Zsh / bash / profile / tcsh / xonsh 启动脚本
  .zshrc, .zshenv, .zprofile, .p10k.zsh
  .bash_profile, .profile, .tcshrc, .xonshrc
git/
  .gitconfig               用户名/邮箱用占位符，需要手动填
  global_ignore            全局 gitignore，symlink 到 ~/.config/git/ignore
vim/
  .vimrc                   行号、缩进、搜索高亮等基础配置
config/
  ghostty/config           终端：字体、主题、透明度、分屏快捷键
  starship.toml            Starship 提示符（Catppuccin Mocha，多语言版本显示）
  btop/btop.conf           系统监视器：truecolor + 圆角 + braille 图形
  ranger/                  文件管理器：rc.conf, commands.py, rifle.conf, scope.sh
  fish/config.fish         Fish shell（极简，主用 zsh）
  karabiner/karabiner.json 键盘改键（Karabiner-Elements）
vscode/
  settings.json            编辑器设置（GitHub Dark 主题、clangd、背景图）
  keybindings.json         自定义快捷键（Shift+Enter 在终端发送 Esc+CR）
  extensions.txt           扩展列表，install.sh 自动安装
docker/
  config.json              Docker Desktop 配置（仅参考，install.sh 不会 symlink）
homebrew/
  Brewfile                 全部 brew 包、cask、VSCode 扩展清单
install.sh                 一键安装脚本（支持 --dry-run）
.gitignore
README.md
```

## 不包含的内容

| 文件 | 不包含的原因 |
|---|---|
| SSH 私钥 / `~/.ssh/config` | 工作服务器，离职后无效，且涉及私钥 |
| Conda / NVM / Bun 本体 | 太大，install.sh 不安装；shell 配置只负责加载（如已存在） |
| `~/.claude.json` | Claude Code 企业账号信息，个人敏感 |
| `~/.git-hooks/` | 工作仓库专用钩子，离职后无用 |
| iTerm2 plist | 二进制文件难维护，已切换到 Ghostty |

## 需要手动安装的工具（不在 Brewfile）

| 工具 | 安装方式 |
|---|---|
| Maple Mono NF CN 字体 | [GitHub releases](https://github.com/subframe7536/maple-font/releases) |
| Miniconda | [docs.conda.io](https://docs.conda.io/en/latest/miniconda.html) — 必装，shell 配置依赖 `~/miniconda3` |
| NVM | `curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh \| bash` |
| Bun | `curl -fsSL https://bun.sh/install \| bash` |
| Rust | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |
| Ghostty | [ghostty.org](https://ghostty.org) |
| Karabiner-Elements | [karabiner-elements.pqrs.org](https://karabiner-elements.pqrs.org) |

## 测试 install.sh

不实际执行任何操作、只打印将要执行的命令：

```bash
bash install.sh --dry-run
```

## 备注

- 所有配置中的 `/Users/tourist99/` 已替换为 `$HOME`（部分位置因语法限制用 `YOUR_USERNAME` 占位符）
- conda 初始化块如果在新电脑上没有自动找到 miniconda，运行 `conda init zsh && conda init bash` 重新生成即可
- 不放心的话先 `bash install.sh --dry-run` 看一遍要执行什么
