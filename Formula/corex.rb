class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.0.1/corex_1.0.1_darwin_arm64.tar.gz"
      sha256 "8ca81ce5deb125d8461b193c6fa7d9bf4f4b4ecfc4eadaf4ca904172298e9fdb"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.0.1/corex_1.0.1_darwin_amd64.tar.gz"
      sha256 "2f8eeb41fe44ecff2a432a05de896cbe5b5bdb97f4c2e38e809e82cc171bc62c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.0.1/corex_1.0.1_linux_arm64.tar.gz"
      sha256 "3d3fcc1803014fe3c7a8a4afe9f85f3acee9062308e514cffd29342953716909"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.0.1/corex_1.0.1_linux_amd64.tar.gz"
      sha256 "c10b0da6c4e8427622de18ecba4f89b2f77a3fe2541a3c06f5687c0a42d264d4"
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
