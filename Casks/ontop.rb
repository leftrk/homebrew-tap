cask "ontop" do
  version "1.0.0"
  sha256 "dcc9fa169ec1e9e4f18119033a0cb58e098d2d740245c3e06afa18232930562b"

  url "https://github.com/leftrk/ontop/releases/download/v#{version}/ontop-#{version}.zip"
  name "ontop"
  desc "把窗口的画面固定在最上层"
  homepage "https://github.com/leftrk/ontop"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "ontop.app"
  binary "#{appdir}/ontop.app/Contents/MacOS/ontop"

  caveats <<~EOS
    ontop 需要屏幕录制权限：
      系统设置 → 隐私与安全性 → 屏幕与系统音频录制 → 打开 ontop
    第一次运行 ontop 会提示没有权限，打开之后重新运行一次。
  EOS
end
