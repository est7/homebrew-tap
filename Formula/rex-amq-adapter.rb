class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.2/rex-amq-adapter_0.36.2_darwin_arm64.tar.gz"
      sha256 "615b3a34d733e0b4a4bc0c2d39d89b3aa27d19a3e26fe893e3830df6e431cc7b"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.2/rex-amq-adapter_0.36.2_darwin_amd64.tar.gz"
      sha256 "aed320f3a4fd7c8cab9a4b43484a99d4023594a854ade0043bb000a44b39d2d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.2/rex-amq-adapter_0.36.2_linux_arm64.tar.gz"
      sha256 "375499e1bd022c9b8739405bbcdfc43e1719d782840daaa87eac4e1dfc140c95"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.2/rex-amq-adapter_0.36.2_linux_amd64.tar.gz"
      sha256 "c7ca704ab38076df3fcc4b4f7681ae15a005dfc24734ec3b8755e676b19c77d5"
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
