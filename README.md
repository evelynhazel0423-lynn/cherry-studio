# Cherry Studio · 一键运行脚本

> 维护者：Evelyn Hazel · 创建 2026-08-06
> 用途：在任何有 GUI 的电脑上，clone 官方 Cherry Studio 并一键跑起完整桌面版。

Cherry Studio 是 **Electron 桌面应用**(AI 生产力工作室，统一接入 40+ 前沿 LLM)，不是可独立部署的 Web 服务。
所以正确跑法 = 电脑上 clone 源码 → 本地弹 Electron 窗口。

---

## 快速开始

在**有显示器的电脑**（Windows / macOS / Linux）上执行：

```bash
# 1. 把脚本下载到目录
# 2. 给执行权限并运行
chmod +x run-cherry-studio.sh
./run-cherry-studio.sh
```

脚本会自动完成：查 Node → 配 pnpm → clone 官方仓库 → 装依赖 → 启动桌面窗口。

---

## 前置要求

| 组件 | 版本 | 说明 |
|---|---|---|
| Node.js | **24.11.1** | 项目锁在 `.node-version`，建议用 nvm/fnm 管理 |
| pnpm | **11.8.0** | `packageManager` 锁定，corepack 会自动启用 |
| 图形界面 | 必须有 | Electron 需要显示服务器（本沙箱/服务器无 GUI 跑不了） |

---

## 手动跑（不想用脚本）

```bash
git clone https://github.com/CherryHQ/cherry-studio.git
cd cherry-studio
pnpm install          # 首次很慢
cp .env.example .env  # 可选配置
pnpm dev              # 弹出 Electron 窗口
```

## 打包安装包

```bash
pnpm build:win     # Windows
pnpm build:mac     # macOS
pnpm build:linux   # Linux (DEG/AppImage 等)
```

---

## 手机怎么办？

- **官方没有安卓 APK**，Android/iOS App 仍是 Phase 1（规划中）。
- 手机想应急用，走官方在线版 → <https://enterprise.cherry-ai.com>（企业版，可能需登录）。
- 想要完整的自部署版，就是在电脑上跑这份脚本。

---

## 常见问题

- **`pnpm dev` 后没窗口/闪退** → 确认有图形界面 + 显式设置 DISPLAY。
- **Electron 无法在此环境启动** → 因为它是 PRoot/无显示服务器沙箱，请在真机电脑上跑。
- **node 版本报错** → 用 `nvm install` / `fnm install` 切到 24.11.1。

---

*备注：本仓库只含"一键脚本 + 说明"，不含 Cherry Studio 源码（源码请 clone 官方 CherryHQ/cherry-studio）。*
