#!/usr/bin/env bash
# ============================================================
# Cherry Studio 一键运行脚本 (维护者: Evelyn Hazel)
# 用途: 在任何有 GUI 的电脑上 clone 官方仓库并一键跑起完整桌面版
# 适用: Windows(WSL/Git Bash) / macOS / Linux
# ============================================================
set -e

# ---------- 配置 ----------
CHERRY_REPO="CherryHQ/cherry-studio"
PROJECT_DIR="cherry-studio"
NODE_REQ="24.11.1"          # .node-version 锁定版本
PNPM_REQ="11.8.0"           # packageManager 锁定版本

# ---------- 颜色输出 ----------
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info()  { echo -e "${GREEN}[info]${NC} $1"; }
warn()  { echo -e "${YELLOW}[warn]${NC} $1"; }
fail()  { echo -e "${RED}[fail]${NC} $1"; exit 1; }

# ---------- 检查 node ----------
check_node() {
  if ! command -v node >/dev/null 2>&1; then
    fail "未检测到 Node.js。请先安装 Node $NODE_REQ (推荐用 nvm/fnm): https://nodejs.org"
  fi
  local v; v=$(node -v | sed 's/^v//')
  info "Node.js 版本: $v (项目要求 $NODE_REQ)"
  if [[ "$v" != "$NODE_REQ" ]]; then
    warn "版本不完全匹配，仍尝试继续（可能报错）。建议切换到 $NODE_REQ"
  fi
}

# ---------- 检查 pnpm ----------
check_pnpm() {
  if ! command -v pnpm >/dev/null 2>&1; then
    info "未检测到 pnpm，尝试用 corepack 启用..."
    if command -v corepack >/dev/null 2>&1; then
      corepack enable && info "corepack 已启用 pnpm"
    else
      fail "corepack 不可用，请手动安装 pnpm: npm i -g pnpm"
    fi
  fi
  local v; v=$(pnpm -v 2>/dev/null | head -1)
  info "pnpm 版本: $v (项目要求 $PNPM_REQ)"
}

# ---------- clone ----------
clone_repo() {
  if [ -d "$PROJECT_DIR/.git" ]; then
    info "已存在 $PROJECT_DIR，跳过 clone"
  else
    info "克隆官方仓库 $CHERRY_REPO ..."
    git clone "https://github.com/$CHERRY_REPO.git" "$PROJECT_DIR"
  fi
  cd "$PROJECT_DIR"
}

# ---------- 安装依赖 ----------
install_deps() {
  info "安装依赖（首次会较慢，耐心等待）... 依赖项: Node >=22 建议 24.11.1"
  pnpm install
}

# ---------- 配置 env ----------
setup_env() {
  if [ ! -f ".env" ]; then
    info "生成 .env 文件"
    cp .env.example .env 2>/dev/null || warn "无 .env.example，跳过"
  fi
}

# ---------- 启动 ----------
start() {
  info "启动 Cherry Studio (Electron 桌面窗口)..."
  info "提示: 首次本机若无 AI 密钥，需在软件设置里配置模型 provider (OpenAI/DeepSeek/Anthropic 等)"
  pnpm dev
}

# ---------- 主流程 ----------
main() {
  echo ""
  info "===== Cherry Studio 一键启动 ====="
  echo ""
  check_node
  check_pnpm
  clone_repo
  install_deps
  setup_env
  start
}

main
