class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.31.1/rex-amq-adapter_0.31.1_darwin_arm64.tar.gz"
      sha256 "b7a3085f8eb5147d8aa9fb6048c74d40e188ff28c72a5e635ca8b1ad6106e693"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.31.1/rex-amq-adapter_0.31.1_darwin_amd64.tar.gz"
      sha256 "555f2645a1a366f93394b2f91ffa7f5b4b99f99bf0a24ef38fce5b89e21ee828"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.31.1/rex-amq-adapter_0.31.1_linux_arm64.tar.gz"
      sha256 "b2122aaa58dbfb452f43a5fd4ea843b82982d71d6a958324ad8172c9d9cd86dc"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.31.1/rex-amq-adapter_0.31.1_linux_amd64.tar.gz"
      sha256 "f41675706f0f557df1df84ca3aac0e2bfb669f65e8fb3315f3b0698ec925d44e"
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
