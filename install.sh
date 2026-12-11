#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_FILE="${SCRIPT_DIR}/terminal-style.zsh"
CONFIG_DIR="${HOME}/.config/mac-terminal-style"
DEST_FILE="${CONFIG_DIR}/terminal-style.zsh"
ZSHRC_FILE="${HOME}/.zshrc"

START_MARK="# >>> mac-terminal-style >>>"
END_MARK="# <<< mac-terminal-style <<<"

usage() {
  cat <<EOF
用法: $(basename "$0") [选项]

选项:
  --uninstall    卸载样式配置并从 ~/.zshrc 中移除引用
  -h, --help     显示帮助信息
EOF
}

backup_zshrc() {
  if [[ -f "${ZSHRC_FILE}" ]]; then
    local backup_file="${ZSHRC_FILE}.bak.$(date +%Y%m%d%H%M%S)"
    cp "${ZSHRC_FILE}" "${backup_file}"
    echo "已备份原有配置到: ${backup_file}"
  fi
}

remove_block_from_zshrc() {
  if [[ ! -f "${ZSHRC_FILE}" ]]; then
    return 0
  fi

  local tmp_file
  tmp_file="$(mktemp)"
  awk -v start="${START_MARK}" -v end="${END_MARK}" '
    $0 == start { skip=1; next }
    $0 == end   { skip=0; next }
    !skip       { print }
  ' "${ZSHRC_FILE}" > "${tmp_file}"
  mv "${tmp_file}" "${ZSHRC_FILE}"
}

install_style() {
  if [[ ! -f "${SRC_FILE}" ]]; then
    echo "错误: 找不到配置文件 ${SRC_FILE}" >&2
    exit 1
  fi

  mkdir -p "${CONFIG_DIR}"
  cp "${SRC_FILE}" "${DEST_FILE}"

  backup_zshrc
  touch "${ZSHRC_FILE}"

  if grep -Fq "${START_MARK}" "${ZSHRC_FILE}"; then
    echo "检测到 ~/.zshrc 中已存在 mac-terminal-style 配置块，已更新样式文件: ${DEST_FILE}"
  else
    {
      echo ""
      echo "${START_MARK}"
      echo "[[ -f \"${DEST_FILE}\" ]] && source \"${DEST_FILE}\""
      echo "${END_MARK}"
    } >> "${ZSHRC_FILE}"
    echo "已将样式配置写入: ${ZSHRC_FILE}"
  fi

  echo ""
  echo "安装完成！请运行以下命令使配置立即生效："
  echo "  source ~/.zshrc"
}

uninstall_style() {
  backup_zshrc
  remove_block_from_zshrc

  if [[ -f "${DEST_FILE}" ]]; then
    rm -f "${DEST_FILE}"
    rmdir "${CONFIG_DIR}" 2>/dev/null || true
  fi

  echo "已从 ~/.zshrc 移除 mac-terminal-style 配置。"
  echo "请运行以下命令刷新当前终端："
  echo "  source ~/.zshrc"
}

case "${1:-}" in
  "")
    install_style
    ;;
  --uninstall)
    uninstall_style
    ;;
  -h|--help)
    usage
    ;;
  *)
    echo "未知参数: $1" >&2
    usage >&2
    exit 1
    ;;
esac
