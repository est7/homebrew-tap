class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.4.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.4.0/corex_1.4.0_darwin_arm64.tar.gz"
      sha256 "f35f7219c85cb890a5224c97ed9f91137477d4fb1f48db32662613e1911c3239"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.4.0/corex_1.4.0_darwin_amd64.tar.gz"
      sha256 "e5d58a92a42f9719993f3556534d54e32234801236dd6394c29663cb8ba649c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.4.0/corex_1.4.0_linux_arm64.tar.gz"
      sha256 "acac82b345da59ba36f1ba0ef74f493024317f541674635f14a7d2b6083fc427"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.4.0/corex_1.4.0_linux_amd64.tar.gz"
      sha256 "76a8aa2b346f42ee55e88d599f43467fa3fba3100f7680b5c5217e069ae91511"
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
