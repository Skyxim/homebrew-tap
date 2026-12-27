class AgentSwitch < Formula
  desc "Fast, encrypted CLI switcher for AI agent credentials (Codex & Antigravity)"
  homepage "https://github.com/Skyxim/agent-switch"
  version "1.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "809fd6bb10b4733b0b8da65e832c8203a336cb1b2bd94e818190bf0d689ef545"
    end
    on_intel do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "578be694715665a6f38a9d7e9eb8aa4b5acd89f07028cc1ce6ad49df59b772df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dba579287fb5447f7bc3aff24c30b06eeb46e78bede23264faad2257fddee8fe"
    end
    on_intel do
      url "https://github.com/Skyxim/agent-switch/releases/download/v#{version}/ags-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "52b0a66a14ac119e215039780330fb1f517d0f54fee43464b11dd9e93643a670"
    end
  end

  def install
    bin.install "ags"
  end

  test do
    assert_match "ags", shell_output("#{bin}/ags --help")
  end
end
