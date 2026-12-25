cask "blink" do
  arch arm: "arm64"

  version "0.1.3"
  sha256 "8abd846ab6321ff72d6b166ae6cd8eb7ac2cec1a8d6013b9acbaa8fdd7182323"

  url "https://github.com/Skyxim/Blink/releases/download/v#{version}/Blink-#{version}-#{arch}.dmg"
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
