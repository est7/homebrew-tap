class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.7/rex-amq-adapter_0.36.7_darwin_arm64.tar.gz"
      sha256 "d1b0e90566324bde817f3fdf2b5c275266f37c51b58553fcd01bf89c7d45545a"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.7/rex-amq-adapter_0.36.7_darwin_amd64.tar.gz"
      sha256 "b8d6b15de9f4a2f78b6561a2cafaf2588f994c3a63fecec11f92c54698c1138b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.7/rex-amq-adapter_0.36.7_linux_arm64.tar.gz"
      sha256 "ecb284c9b835e67dbfb51971abbcaa870ea33c338b51a80e35082a0ab9f5648c"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.7/rex-amq-adapter_0.36.7_linux_amd64.tar.gz"
      sha256 "74b52d0aa99c155132b5001c3816771fad0ea2f4cae9c713a22438c4447b4d2f"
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
