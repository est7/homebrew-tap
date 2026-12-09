class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.4/rex-amq-adapter_0.36.4_darwin_arm64.tar.gz"
      sha256 "0bff6f6c80956297eec05c23872d3f59a6b567e971fa61ab01cbecac4a976b6f"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.4/rex-amq-adapter_0.36.4_darwin_amd64.tar.gz"
      sha256 "e2458b5bb5a45372690ff2beae387cb80bd3016079d15d39f2578299d757fbdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.4/rex-amq-adapter_0.36.4_linux_arm64.tar.gz"
      sha256 "3179234c802c2b7427dd7d8872643fe612070ed2996dd194e289d88fff8d1152"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.4/rex-amq-adapter_0.36.4_linux_amd64.tar.gz"
      sha256 "e2e14b322402a55b558760a1f975146069c446b87d621f9c979a904bd089b864"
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
