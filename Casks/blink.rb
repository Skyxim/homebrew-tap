cask "blink" do
  version "0.1.0"
  sha256 "00d6d7724ccec89ff6f65133742564740282cfdaac03e08ecd5235a995180598"

  url "https://github.com/Skyxim/Blink/releases/download/v#{version}/Blink-#{version}-arm64.dmg"
  name "Blink"
  desc "Native macOS screenshot, OCR, and local AI privacy redaction tool"
  homepage "https://github.com/Skyxim/Blink"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Blink.app"

  caveats <<~EOS
    Blink is open-source software (GPLv3) and is not notarized by Apple.
    Install only from the official Blink release.
  EOS

  zap trash: [
    "~/Library/Application Support/Blink",
    "~/Library/Caches/dev.blink.app",
    "~/Library/Preferences/dev.blink.app.plist",
    "~/Library/Saved Application State/dev.blink.app.savedState",
  ]
end
