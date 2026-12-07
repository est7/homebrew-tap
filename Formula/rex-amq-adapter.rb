class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.3/rex-amq-adapter_0.36.3_darwin_arm64.tar.gz"
      sha256 "9daa79ec6323f9eafca55d7467677172f1a2829da84b9cf0f15c42bdea9d9d4c"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.3/rex-amq-adapter_0.36.3_darwin_amd64.tar.gz"
      sha256 "44397d72bb17f576e846f1444dbb30de1b023389758a74e22e6a83189d30a451"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.3/rex-amq-adapter_0.36.3_linux_arm64.tar.gz"
      sha256 "6f4321f220dcd86024f51737ee1f67bc987d893931bc9ef9d4ec3784d5f881f5"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.3/rex-amq-adapter_0.36.3_linux_amd64.tar.gz"
      sha256 "1b6d0582ec17fcf65b59e5f2abfc70d7ff48adad514db3ea6989d5b43557fd83"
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
