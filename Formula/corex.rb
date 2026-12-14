class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v0.37.1/corex_0.37.1_darwin_arm64.tar.gz"
      sha256 "080138c394d2d599dd046c5802cb5746f2bd98ee7c823778e35432e029d56f9b"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v0.37.1/corex_0.37.1_darwin_amd64.tar.gz"
      sha256 "8b28da0b8b828d1b56e852ff58cd6dbf36d79748104b78dd5e6e485dd2335a69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v0.37.1/corex_0.37.1_linux_arm64.tar.gz"
      sha256 "746dc4e1eefc09ef4a3b862ff24e20f190a17efc82b7aba2e39b31d3b5c23662"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v0.37.1/corex_0.37.1_linux_amd64.tar.gz"
      sha256 "f2c5993479c649bec969636f4dc48f3c8a752dc8a6e72677f460aa09ae4ab367"
    end
  end

  def install
    bin.install "corex"
  end

  def caveats
    <<~EOS
      Install the skill and hooks for every agent found (Claude Code, Codex,
      Antigravity, Pi):
        corex install setup

      Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
      Codex runs new hooks only after you approve them with /hooks.
      Upgrades keep the hooks current: they run #{opt_bin}/corex.
      If `corex install status` reports anything outdated (such as the
      SKILL.md stubs or Pi extension), run `corex install setup` again.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/corex version --text")
    assert_match "mail", shell_output("#{bin}/corex skill list --text")
  end
end
