class RexAmqAdapter < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/est7/rex-amq-adapter"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.0/rex-amq-adapter_0.32.0_darwin_arm64.tar.gz"
      sha256 "8ceef03c63714428dfece2ec206995e148969edcd4efb6e622671ac38d6ce552"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.0/rex-amq-adapter_0.32.0_darwin_amd64.tar.gz"
      sha256 "76e0f98bce5536858c72b15644eb778cf03cf730d9d448ee3983f7d83566f632"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.0/rex-amq-adapter_0.32.0_linux_arm64.tar.gz"
      sha256 "55513996b483782e242f295ebefa8d208d5e216088c99dbe9b78ddfb28ece074"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-adapter/releases/download/v0.32.0/rex-amq-adapter_0.32.0_linux_amd64.tar.gz"
      sha256 "332e4d4759e5873e0b1e73c11015cfb9df50accfe63931b123b839ccb772b781"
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
