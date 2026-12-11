# mac-terminal-style

一套轻量、零依赖的 **macOS 原生 Zsh 终端样式配置**，专为 macOS 默认终端（Terminal.app 浅色 / 白色背景）及日常命令行使用优化：

- **清晰的彩色提示符（`PS1`）**：分段高亮环境标识、用户名、主机名与当前路径，一眼定位工作上下文。
- **直观的 `ls` 文件与目录配色**：开启 macOS 原生 BSD `ls` 色彩区分，让目录、普通文件、可执行脚本、软链接等各司其职，告别黑白一片。
- **开箱即用、零第三方依赖**：无需安装 Oh My Zsh、Powerlevel10k、Starship 或特殊 Nerd Font 字体，原生 `/bin/zsh` 即可生效。

---

## 样式说明

### 1. 提示符结构（`PS1`）

```text
(base) username@hostname ~/workspace %
```

| 片段 | Zsh 变量 | 颜色 | 说明 |
| :--- | :--- | :--- | :--- |
| `(base)` | 自定义前缀 | 红色括号 + 黄色文字 | 环境标识（如不需要可移除） |
| `username` | `%n` | 绿色 | 当前系统用户名 |
| `@` | `@` | 绿色（继承） | 分隔符 |
| `hostname` | `%m` | 青色 | 当前设备短主机名 |
| `~/workspace` | `%~` | 紫色（洋红） | 当前工作目录（家目录自动缩写为 `~`） |
| `%` | `%#` | 白色 / 浅灰 | 普通用户显示 `%`，`root` 用户显示 `#` |

### 2. `ls` 文件与目录区分（`CLICOLOR` + `LSCOLORS`）

针对**浅色（白底）终端**进行了柔和与可读性调优，去除了加粗与多余后缀符号（如 `/`、`*`），与提示符字重保持统一：

```zsh
export CLICOLOR=1
export LSCOLORS="exfxgxdxcxegedabagacad"
alias ls='ls -G'
```

| 文件类型 | `LSCOLORS` 编码 | 显示颜色 |
| :--- | :--- | :--- |
| 目录（Directory） | `ex` | 蓝色（常规字重） |
| 普通文件（Regular file） | 默认 | 终端默认文字颜色（黑色） |
| 软链接（Symbolic link） | `fx` | 品红色 |
| Socket 文件 | `gx` | 青色 |
| 管道文件（FIFO / Pipe） | `dx` | 棕色 |
| 可执行文件（Executable） | `cx` | 绿色 |

---

## 快速开始

### 方式一：一键脚本安装（推荐）

1. 克隆本仓库到本地：

   ```bash
   git clone https://github.com/huangyixin447/mac-terminal-style.git
   cd mac-terminal-style
   ```

2. 运行安装脚本（脚本会自动备份你原有的 `~/.zshrc`）：

   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. 使配置立即生效（或新开一个终端窗口）：

   ```bash
   source ~/.zshrc
   ```

> **说明**：`install.sh` 会将样式文件安装到 `~/.config/mac-terminal-style/terminal-style.zsh`，并在 `~/.zshrc` 末尾追加一行引用块，不会覆盖你原有的 PATH、别名、Conda 等配置。

---

### 方式二：手动配置（无需下载仓库）

如果你不想克隆仓库，直接将以下内容复制到 `~/.zshrc` 文件末尾即可：

```zsh
# >>> mac-terminal-style >>>
export PS1="%F{red}(%F{yellow}base%F{red}) %F{green}%n@%F{cyan}%m %F{magenta}%~%F{white} %#%f "

export CLICOLOR=1
export LSCOLORS="exfxgxdxcxegedabagacad"
alias ls='ls -G'
# <<< mac-terminal-style <<<
```

保存后执行：

```bash
source ~/.zshrc
```

---

## 卸载方法

如果通过 `install.sh` 安装，可在仓库目录执行以下命令一键移除（同样会自动先备份 `~/.zshrc`）：

```bash
./install.sh --uninstall
source ~/.zshrc
```

如果是手动复制配置的，直接从 `~/.zshrc` 中删除 `# >>> mac-terminal-style >>>` 到 `# <<< mac-terminal-style <<<` 之间的内容并执行 `source ~/.zshrc` 即可。

---

## 自定义指南

你可以直接修改 `~/.config/mac-terminal-style/terminal-style.zsh`（或 `~/.zshrc` 中对应的行）来微调样式：

### 1. 去掉固定的 `(base)` 前缀

如果你不使用 Conda 或不需要 `(base)` 字样，将 `PS1` 改为：

```zsh
export PS1="%F{green}%n@%F{cyan}%m %F{magenta}%~%F{white} %#%f "
```

### 2. 在纯白背景下觉得 `%` 颜色太浅

可把 `%F{white} %#%f` 改为默认前景色或黑色：

```zsh
export PS1="%F{red}(%F{yellow}base%F{red}) %F{green}%n@%F{cyan}%m %F{magenta}%~%f %# "
```

### 3. 调整 `ls` 显示风格

- **在目录后加上 `/`、可执行文件后加上 `*`**：
  ```zsh
  alias ls='ls -GF'
  ```
- **如果你使用的是深色（黑底）终端**，想让目录更醒目（加粗青色目录）：
  ```zsh
  export LSCOLORS="GxFxCxDxBxegedabagaced"
  ```
- **常用便捷别名**（按需添加到 `~/.zshrc`）：
  ```zsh
  alias ll='ls -lh'   # 列表显示详细信息与人类可读文件大小
  alias la='ls -lAh'  # 显示包含隐藏文件在内的详细列表
  ```

<details>
<summary>附：macOS BSD ls 的 LSCOLORS 颜色代码速查表</summary>

`LSCOLORS` 由 11 组（共 22 个字符）组成，每组第 1 个字符表示**前景色**，第 2 个字符表示**背景色**：

| 字符 | 颜色含义（小写常规 / 大写加粗） |
| :--- | :--- |
| `a` / `A` | 黑色 / 粗体黑（深灰） |
| `b` / `B` | 红色 / 粗体红 |
| `c` / `C` | 绿色 / 粗体绿 |
| `d` / `D` | 棕色 / 粗体棕（黄） |
| `e` / `E` | 蓝色 / 粗体蓝 |
| `f` / `F` | 品红 / 粗体品红 |
| `g` / `G` | 青色 / 粗体青 |
| `h` / `H` | 浅灰 / 粗体浅灰（白） |
| `x` | 使用终端默认颜色 |

11 组顺序依次为：`目录`、`软链接`、`Socket`、`管道`、`可执行文件`、`块设备`、`字符设备`、`setuid 可执行`、`setgid 可执行`、`带 sticky 位且全局可写目录`、`无 sticky 位且全局可写目录`。

</details>

---

## 常见问题

**Q：修改完 `~/.zshrc` 后终端样式还是没变？**
- 请确认已经执行 `source ~/.zshrc`，或者重新打开一个终端标签页。
- 确认当前使用的 Shell 是 `zsh`（运行 `echo $SHELL`，输出应为 `/bin/zsh`）。

**Q：支持 iTerm2、Warp、Ghostty 等其他终端吗？**
- 支持。只要底层 Shell 是 `zsh`，本配置在 macOS 自带终端、iTerm2、Warp、Alacritty、Ghostty 及 VS Code / Cursor 内置终端中均可正常生效。

---

## License

[MIT](https://opensource.org/licenses/MIT)
