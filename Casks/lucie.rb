cask "lucie" do
  version "1.1.0"
  sha256 "39a3d8fd5844421b16bf8972738f40bc60b485509f48c90c5933e895a79a6413"

  url "https://github.com/phanvanquyen/lucie/releases/download/v#{version}/Lucie-#{version}-universal.dmg",
      verified: "github.com/phanvanquyen/lucie/"
  name "Lucie"
  desc "Desktop API client with API tests, load tests and a command-line"
  homepage "https://phanvanquyen.github.io/lucie/"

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
