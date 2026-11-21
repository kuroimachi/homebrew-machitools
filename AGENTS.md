# 项目说明

本项目是 Homebrew tap，提供自维护软件的 Formula 和 Cask。

## 仓库与目录

- 当前项目只有一个 Git 仓库，真实路径为 `/Users/luqiucheng/Code/Machi/github/homebrew-machitools`。
- `Formula/goto.rb` 定义 goto 命令行工具的安装；`Casks/` 存放图形应用的安装定义。
- goto 主程序位于独立仓库 `/Users/luqiucheng/Code/Machi/github/goto`，发布后更新 Formula 中的下载地址和对应文件 SHA-256。

## 变更与验证

- 修改 Formula 或 Cask 前核对目标发布版本、资源地址及校验值；不要提交真实凭证。
- 可用 `ruby -c Formula/goto.rb` 检查语法；涉及安装行为时，根据环境评估 Homebrew 的实际验证方式。
