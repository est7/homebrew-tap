class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.8/rex-amq-adapter_0.36.8_darwin_arm64.tar.gz"
      sha256 "9cd4ee25e49a5a67fe4d4d24b50711d5aa546061f75de10f36934e38092c7ee5"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.8/rex-amq-adapter_0.36.8_darwin_amd64.tar.gz"
      sha256 "e327b6c57cb36768f944694f02cce861e56c25a4510c8bcfa971293a640a4d49"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.8/rex-amq-adapter_0.36.8_linux_arm64.tar.gz"
      sha256 "d10cefb07d2f6b364f758d169c72cc10902df6e580260cf400d99cb778248bd1"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.8/rex-amq-adapter_0.36.8_linux_amd64.tar.gz"
      sha256 "52ce57800aa59c1914d1dfb6b60b7dce64ff886724bfc248cd591ddf38c37eb4"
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
