# macOS Zsh 终端样式配置
# 适用于 macOS 原生 zsh 与 Terminal.app（浅色/白色背景推荐）

# 1. 彩色提示符 (PS1)
# 格式：(base) 用户名@主机名 当前路径 %
# 如未使用 Conda 或不希望固定显示 (base)，可移除 "%F{red}(%F{yellow}base%F{red}) " 部分
export PS1="%F{red}(%F{yellow}base%F{red}) %F{green}%n@%F{cyan}%m %F{magenta}%~%F{white} %#%f "

# 2. 开启 ls 彩色输出，区分目录、文件、软链接与可执行文件
export CLICOLOR=1

# LSCOLORS 共 22 个字符（11 组前景色+背景色），适配浅色背景的常规字重方案：
# 目录=蓝(ex) | 软链接=品红(fx) | Socket=青(gx) | Pipe=棕(dx) | 可执行文件=绿(cx)
export LSCOLORS="exfxgxdxcxegedabagacad"

# 默认启用彩色输出（如需在目录后额外显示 /、可执行文件后显示 *，可改为 'ls -GF'）
alias ls='ls -G'
