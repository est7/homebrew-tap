class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.33.0/rex-amq-adapter_0.33.0_darwin_arm64.tar.gz"
      sha256 "bbe67bcd771ea80288aaa70403626cf86b7001aef739b9b7ccfb5df790af67a3"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.33.0/rex-amq-adapter_0.33.0_darwin_amd64.tar.gz"
      sha256 "748870b9b0ecbd4b2e54045b1ba3fa5ee8945c8fe8a1f6e10210e642e2d563a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.33.0/rex-amq-adapter_0.33.0_linux_arm64.tar.gz"
      sha256 "b23d96e5c2373ee8efdb630f268b848f5144f1ef535025cb3dea97cb733a1dfd"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.33.0/rex-amq-adapter_0.33.0_linux_amd64.tar.gz"
      sha256 "92299b54f55c92c4a2940797f254490b0d23ec261aecd68c1cf1055807eb3e55"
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
