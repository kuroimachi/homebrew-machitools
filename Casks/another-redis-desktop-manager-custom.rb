cask "another-redis-desktop-manager-custom" do
  version "1.0.11"
  sha256 "f5d0603d32140b7198f73327364555ff759acca3c0c93b5a831d39ff618c263f"

  url "https://github.com/kuroimachi/AnotherRedisDesktopManager/releases/download/v#{version}/Another.Redis.Desktop.Manager.zip"
  name "Another Redis Desktop Manager"
  desc "Another Redis Desktop Manager 二开版本"
  homepage "https://github.com/kuroimachi/AnotherRedisDesktopManager"

  # 关键配置：指定安装到 /Applications 的文件
  app "Another Redis Desktop Manager.app"

  # 安装后的自动处理步骤
  postflight_steps do
    # 修复可执行文件权限；文件不存在时由 Homebrew 跳过该步骤。
    set_permissions "Another Redis Desktop Manager.app/Contents/MacOS/Another Redis Desktop Manager",
                    "0755",
                    base: :appdir,
                    recursive: false

    # 移除隔离属性，解决“无法打开”的问题。
    run "/usr/bin/xattr",
        args: ["-rd", "com.apple.quarantine", "{{appdir}}/Another Redis Desktop Manager.app"],
        sudo: true,
        must_succeed: false
  end

  # 可选：配置卸载时自动清理的缓存和偏好设置
  zap trash: [
    "~/Library/Application Support/another-redis-desktop-manager",
    "~/Library/Preferences/me.qishibo.anotherredisdesktopmanager.plist",
    "~/Library/Saved Application State/me.qishibo.anotherredisdesktopmanager.savedState",
  ]
end
