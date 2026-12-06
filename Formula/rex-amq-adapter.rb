class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.35.0/rex-amq-adapter_0.35.0_darwin_arm64.tar.gz"
      sha256 "41ad0e6557ed4691e3838928d310581cacff543439804cbabeb8a662e0f0d30a"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.35.0/rex-amq-adapter_0.35.0_darwin_amd64.tar.gz"
      sha256 "db740ddde5b9bda4f86bc18cee40889d479b299eb2e003a264ccfcb2555777cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.35.0/rex-amq-adapter_0.35.0_linux_arm64.tar.gz"
      sha256 "f5aff40527b69c9c6897581a5f813f97b3e0fba4de26c5ec1b93a1c4828c9c7c"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.35.0/rex-amq-adapter_0.35.0_linux_amd64.tar.gz"
      sha256 "21cc028cd615d59f26c5a821fee475bfc89753b037d74cc87775601df8896612"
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
