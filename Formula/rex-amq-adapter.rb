class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.34.0/rex-amq-adapter_0.34.0_darwin_arm64.tar.gz"
      sha256 "cf8e765b154e2c3e4f05fcf233a329e445445060d321e1079a14b93f7583f539"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.34.0/rex-amq-adapter_0.34.0_darwin_amd64.tar.gz"
      sha256 "580182afcc58c4d920f507274950b6751a1a83dd300f6df4133484e0e657a3f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.34.0/rex-amq-adapter_0.34.0_linux_arm64.tar.gz"
      sha256 "3b19c001b6f96706d1852bc0a5f779911da75227ff2d4792ac12e7621774371d"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.34.0/rex-amq-adapter_0.34.0_linux_amd64.tar.gz"
      sha256 "7124aa7e128f6724111d7b0b3b931057d8864614f9e936a770ea8fe8200e7202"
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
