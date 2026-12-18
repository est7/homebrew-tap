class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.1.0/corex_1.1.0_darwin_arm64.tar.gz"
      sha256 "fc8390306f7bcce0db707f94b3c6e8a0f5fc9eb9f41529e5fc3a96b681aff7e4"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.1.0/corex_1.1.0_darwin_amd64.tar.gz"
      sha256 "e377c435829c04a8da78a8a6d043f95d18827796748d27967d02244a1ab44ccc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.1.0/corex_1.1.0_linux_arm64.tar.gz"
      sha256 "c7b429a4df92f01e03aa64f53119b453e023be852b4d5689b23fa6c90215a4a8"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.1.0/corex_1.1.0_linux_amd64.tar.gz"
      sha256 "e264bba164f44a692c4194e106a7ec6d2b0692b6ce397fabea09322e1471dc62"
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
