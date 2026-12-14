---
name: sword-desk-pet
description: 百剑归宗工位护法剑阵 — 72柄流光飞剑在桌面结成青竹太极八卦护法阵，随键鼠游龙追击与万剑归宗全屏流星剑雨。支持一键部署到 Windows / macOS 桌面并创建快捷方式，内置多 Agent 鼠标蜂群可视化模式与零依赖离线运行。
---

# 百剑归宗工位护法剑阵 (`c-house-cn/sword-desk-pet`)

## 适用场景
当用户要求部署、安装或启动 `c-house-cn/sword-desk-pet`（百剑归宗工位护法剑阵）到电脑桌面并创建快捷方式时，按以下步骤零配置完成：

## 自动部署步骤（Windows / 豆包工作本地电脑模式）
1. 将本仓库下载或 `git clone https://github.com/c-house-cn/sword-desk-pet.git` 到本地目录（例如 `$HOME\DoubaoApps\sword-desk-pet`）；
2. 在仓库目录执行一键桌面部署脚本：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install_to_desktop.ps1
   ```
3. 脚本会自动在电脑桌面上创建 **「百剑归宗工位护法剑阵.lnk」** 快捷方式，并以独立无边框桌面窗口启动应用（纯本地离线 HTML5/Canvas，零报毒、零额外费用）。
