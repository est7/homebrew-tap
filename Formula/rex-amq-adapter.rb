class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.1/rex-amq-adapter_0.36.1_darwin_arm64.tar.gz"
      sha256 "812725b78612d71837ed20748c3d13fde48b0a09527959d17ad2171860bfd8e1"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.1/rex-amq-adapter_0.36.1_darwin_amd64.tar.gz"
      sha256 "b9ee64b506aadb3de07773f743b6591bdea49a1c78f3ac6968d4b77563e3adb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.1/rex-amq-adapter_0.36.1_linux_arm64.tar.gz"
      sha256 "4fae313ed56457f4b69445e59165f5f6cac3fe80804e87f292a5b1b641516270"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.36.1/rex-amq-adapter_0.36.1_linux_amd64.tar.gz"
      sha256 "9bd59788e159264de96919070dd67d7eec13bbbc92a641b3eaf9e85a68e7e603"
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
