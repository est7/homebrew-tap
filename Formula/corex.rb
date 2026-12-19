class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.2.0/corex_1.2.0_darwin_arm64.tar.gz"
      sha256 "3251750c4167b8a1963d397e3d0abb9005f94ce714a348a14cc8ec99276408f4"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.2.0/corex_1.2.0_darwin_amd64.tar.gz"
      sha256 "288f474c955692ca2715e5b8e863b0ab840b0d2994534468478a337c0b0c2646"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.2.0/corex_1.2.0_linux_arm64.tar.gz"
      sha256 "554acc10306cfbd88fe062193de2bc44fe7ba047823ef9fb4b003af2a63fdcf1"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.2.0/corex_1.2.0_linux_amd64.tar.gz"
      sha256 "1deb5869c1cfe8e7e9223b231dbe6dbb757a9fc7d840a654dfff9a55f0000538"
    end
  end

  def install
    bin.install "corex"
  end

  def caveats
    <<~EOS
      Install the skill and hooks for every agent found (Claude Code, Codex,
      Antigravity, Pi):
        corex install setup

      Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
      Codex runs new hooks only after you approve them with /hooks.
      Upgrades keep the hooks current: they run #{opt_bin}/corex.
      If `corex install status` reports anything outdated (such as the
      SKILL.md stubs or Pi extension), run `corex install setup` again.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/corex version --text")
    assert_match "mail", shell_output("#{bin}/corex skill list --text")
  end
end
