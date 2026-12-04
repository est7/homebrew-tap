class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.3/rex-amq-adapter_0.32.3_darwin_arm64.tar.gz"
      sha256 "e704976f21f7affa8e3b85972c1caadda02c99524e4d8827b1821dc2311f22db"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.3/rex-amq-adapter_0.32.3_darwin_amd64.tar.gz"
      sha256 "56b55b536c02066ea3259fce026d735ab7915bec965af01f08968cb495726607"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.3/rex-amq-adapter_0.32.3_linux_arm64.tar.gz"
      sha256 "0f55e38bc5804d06f4a8b77267dc46b53dbb0db2b12400729c15e0e831eafb33"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.3/rex-amq-adapter_0.32.3_linux_amd64.tar.gz"
      sha256 "f37b3a893841cc2a93c2117f07be18d0160dd044b5a28f57db3abce8b24b12f1"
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
