# 项目说明

本仓库是 Homebrew tap，用于维护自有工具的 Formula 和 Cask。

## 仓库与目录

- 本仓库真实路径：`/Users/luqiucheng/Code/Machi/github/homebrew-machitools`。
- `Formula/goto.rb` 定义 goto 命令行工具的安装；`Casks/` 存放图形应用的安装定义。
- goto 主程序位于独立仓库 `/Users/luqiucheng/Code/Machi/github/goto`，发布后更新 Formula 中的下载地址和对应文件 SHA-256。
- 上游项目各自维护发布产物；不在本仓库提交上游项目的改动。

## 协作与变更

- 在本仓库内提交本仓库的改动；如需修改上游项目，应在其真实仓库中分别处理和提交。
- 更新 Formula 或 Cask 时保持现有文件风格，并核对发布版本、资源地址、安装路径和 SHA-256。
- 本仓库无需启动服务；安装或升级操作可能修改本机应用及相关文件，应按任务授权执行。
- 可用 `ruby -c Formula/goto.rb` 检查语法；涉及安装行为时，根据环境评估 Homebrew 的实际验证方式。测试、构建和安装验证遵循当前会话的操作约定，记录实际执行情况及未验证的部分。
- 文档和示例不得包含真实凭证。
