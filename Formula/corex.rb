class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.3.1/corex_1.3.1_darwin_arm64.tar.gz"
      sha256 "18270eb92b451db42998f76c891434ef08c9246d5279d4fb51bfdb0fffe2eb37"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.3.1/corex_1.3.1_darwin_amd64.tar.gz"
      sha256 "b0304d2038ce309f810c2fc3f1a1191fdbd47b232059d1b5cb866026e168f5b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.3.1/corex_1.3.1_linux_arm64.tar.gz"
      sha256 "ddf7b01b61bc594b07962a6635c593801f740ea31160f77b51d36c9380a09b2d"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.3.1/corex_1.3.1_linux_amd64.tar.gz"
      sha256 "ccb38c4037f271faa5fa660432ff6c240dbce117bcc0005ad721fd7482135a84"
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
