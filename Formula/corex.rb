class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v0.37.0/corex_0.37.0_darwin_arm64.tar.gz"
      sha256 "d012a5f2b0cf472b3eea5189a435031e80b7811921690c8540436615091ddff3"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v0.37.0/corex_0.37.0_darwin_amd64.tar.gz"
      sha256 "49382c6b728fd488f72f51e65847fc62b9153bb2ed4f9719eef95ffd7d0be147"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v0.37.0/corex_0.37.0_linux_arm64.tar.gz"
      sha256 "fb21bebc3bdb1534242edf9d964b79f61f93651b4fd5cbf1a6803186275096d6"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v0.37.0/corex_0.37.0_linux_amd64.tar.gz"
      sha256 "21578136036158e7635ac911cf47aaf7c3fb67fbdfec7e4d3f46b5fd9ddb78c1"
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
