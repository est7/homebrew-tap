class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.1/rex-amq-adapter_0.32.1_darwin_arm64.tar.gz"
      sha256 "8dba237591e91dfc3e40cfd8eea97e5d4a9650f3403993e515ac6e34326efae0"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.1/rex-amq-adapter_0.32.1_darwin_amd64.tar.gz"
      sha256 "47ae746ba8527f46dbe47262c3d6436095437c6aa64d5462e59f2375571fd2ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.1/rex-amq-adapter_0.32.1_linux_arm64.tar.gz"
      sha256 "3899f3835264731c31c01f4c2e944e033813582c574a03f05c8aa87275ecb14e"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.1/rex-amq-adapter_0.32.1_linux_amd64.tar.gz"
      sha256 "482640e808bea7b2e8e522a39135b080e71aba30e36b109aa152af2350757a04"
    end
  end

  def install
    bin.install "rex-amq-adapter"
  end

  def caveats
    <<~EOS
      Install the skill and hooks for every agent found (Claude Code, Codex,
      Antigravity, Pi):
        rex-amq-adapter install setup

      Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
      Codex runs new hooks only after you approve them with /hooks.
      Upgrades keep the hooks current: they run #{opt_bin}/rex-amq-adapter.
      If `rex-amq-adapter install status` reports anything outdated (such as the
      SKILL.md stubs or Pi extension), run `rex-amq-adapter install setup` again.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/rex-amq-adapter version --text")
    assert_match "mail", shell_output("#{bin}/rex-amq-adapter skill list --text")
  end
end
