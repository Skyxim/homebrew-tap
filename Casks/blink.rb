cask "blink" do
  arch arm: "arm64"

  version "0.1.4"
  sha256 "1cbb9d825e0a0c5ed56291cc8eeda748415ce459d045fcb805870b24e9e67071"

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
