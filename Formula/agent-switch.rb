class AgentSwitch < Formula
  desc "Fast, encrypted CLI switcher for AI agent credentials (Codex & Antigravity)"
  homepage "https://github.com/Skyxim/agent-switch"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2bd40bd3da3875868a67d4887bc19a3681f91a752e839e48ed011c9d6d57259f"
    end
    on_intel do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "26bbcf5be823f20bb07fe24527f4cb522ab549cdaddc11070dc70ae32d697ea9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f7d56f8d6ad4e689ea1184766ed613b0504e4a75143f337baa79c7c224bf200"
    end
    on_intel do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "edce5f6137de9c3aaa25322b82e5c37e6c9bb5471332c8842079818e1c1d277d"
    end
  end

  def install
    bin.install "ags"
  end

  test do
    assert_match "ags", shell_output("#{bin}/ags --help")
  end
end
