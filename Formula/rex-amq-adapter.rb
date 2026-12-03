class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.2/rex-amq-adapter_0.32.2_darwin_arm64.tar.gz"
      sha256 "9d9e5883df21e900ba6ca19ab36e8d59e87c86514aaf5cfcfa072cfc2bc49d0d"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.2/rex-amq-adapter_0.32.2_darwin_amd64.tar.gz"
      sha256 "0415bc598e221a22feee909a8dea31492a857be1c9e56dadc92757767b8c29d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.2/rex-amq-adapter_0.32.2_linux_arm64.tar.gz"
      sha256 "2c8c06559d5d948c1f114727b25675f57452a4dd7b1886ce80beff92aef2a9db"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.2/rex-amq-adapter_0.32.2_linux_amd64.tar.gz"
      sha256 "1d188374a0bc69a9348189de82fce4386304c1e373e67666c1114cef42757aac"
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
