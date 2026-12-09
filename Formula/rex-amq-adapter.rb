class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.5/rex-amq-adapter_0.36.5_darwin_arm64.tar.gz"
      sha256 "104040a049099654961dacc1e6814664c9167b73a145bb36eff664d1cfe4ed9b"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.5/rex-amq-adapter_0.36.5_darwin_amd64.tar.gz"
      sha256 "ae5baa6e5f1dc4dedc4647dbbd846d40728de5b10ba94c078eac02cdb3184d08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.5/rex-amq-adapter_0.36.5_linux_arm64.tar.gz"
      sha256 "997770b558d9b18a77d68dbf1edc4074da6ed914651a4beaf3d0cdad5a04f46e"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.5/rex-amq-adapter_0.36.5_linux_amd64.tar.gz"
      sha256 "c578effc7eb84ebe039cf3aba0ae0a1dec4ede3a42662f11e2f120541d646aae"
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
