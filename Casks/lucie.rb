cask "lucie" do
  version "1.3.5"
  sha256 "53aad02841c60ada7453c4163fef528205ae0caea95fa6a433fffc6316e6729c"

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

  # Lucie is signed ad-hoc, not notarized, so Gatekeeper would block the quarantined app.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Lucie.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.quyenpv.lucie",
    "~/Library/Caches/com.quyenpv.lucie",
    "~/Library/Preferences/com.quyenpv.lucie.plist",
    "~/Library/Saved Application State/com.quyenpv.lucie.savedState",
    "~/Library/WebKit/com.quyenpv.lucie",
  ]

  caveats <<~EOS
    Lucie is signed ad-hoc, not notarized by Apple. This cask clears the macOS
    quarantine flag after install, so Lucie opens without a Gatekeeper prompt.
    If macOS still blocks it, run:

      xattr -dr com.apple.quarantine "#{appdir}/Lucie.app"

    The `lucie` command is on your PATH.
  EOS
end
