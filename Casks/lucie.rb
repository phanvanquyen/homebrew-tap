cask "lucie" do
  version "1.3.0"
  sha256 "3adf879a7287280f6b6e7b319b7959e2c6957eb49dbe85018828e45e10635b65"

  url "https://github.com/phanvanquyen/lucie/releases/download/v#{version}/Lucie-#{version}-universal.dmg"
  name "Lucie"
  desc "Desktop API client with API tests, load tests and a command-line"
  homepage "https://phanvanquyen.github.io/lucie/"

  # Lucie cập nhật chính nó qua Tauri updater (ADR 0005); brew nhường việc cập nhật cho app.
  auto_updates true

  depends_on macos: :ventura

  app "Lucie.app"
  # On macOS the app binary is also the `lucie` CLI (it detects command-line use).
  binary "#{appdir}/Lucie.app/Contents/MacOS/lucie"

  zap trash: [
    "~/Library/Application Support/com.quyenpv.lucie",
    "~/Library/Caches/com.quyenpv.lucie",
    "~/Library/Preferences/com.quyenpv.lucie.plist",
    "~/Library/Saved Application State/com.quyenpv.lucie.savedState",
    "~/Library/WebKit/com.quyenpv.lucie",
  ]

  caveats <<~EOS
    Lucie is signed ad-hoc, not notarized by Apple, so macOS quarantines it on
    download. Clear the quarantine flag once, before the first launch:

      xattr -dr com.apple.quarantine "#{appdir}/Lucie.app"

    Then open Lucie from #{appdir}. The `lucie` command is on your PATH.
  EOS
end
