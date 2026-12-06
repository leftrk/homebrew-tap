cask "ontop" do
  version "0.1.0"
  sha256 "99d2b29ee81de7186ceb33bc9c77cc9a01a4d56970e5ad97d167dbccc2445292"

  url "https://github.com/leftrk/ontop/releases/download/v#{version}/ontop-#{version}.zip"
  name "ontop"
  desc "把窗口的画面固定在最上层"
  homepage "https://github.com/leftrk/ontop"

  depends_on macos: :sequoia

  app "ontop.app"
  binary "#{appdir}/ontop.app/Contents/MacOS/ontop"

  caveats <<~EOS
    ontop 需要屏幕录制权限：
      系统设置 → 隐私与安全性 → 屏幕与系统音频录制 → 打开 ontop
    第一次运行 ontop 会提示没有权限，打开之后重新运行一次。
  EOS
end
