class SkillsSwitch < Formula
  desc "Manage Agent Skills, MCP servers, and system prompts from a terminal UI"
  homepage "https://github.com/est7/skills-switch-tui"
  version "0.23.0"

  on_macos do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.0/skills-switch_0.23.0_darwin_arm64.tar.gz"
      sha256 "1c8c7a6052c9a2cde5b8d4987ad92115c85c4ecfb79746d4bbb0c70e4f2a1aa1"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.0/skills-switch_0.23.0_darwin_amd64.tar.gz"
      sha256 "659e0576a7f3ccb8915ca8105a5d99e76ab1199c19bd2b46cdaa4afacc851bc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.0/skills-switch_0.23.0_linux_arm64.tar.gz"
      sha256 "a5ff2b616979cb8faa03ed51e85775684912f51916ab42589a5bd52f53b2e1cd"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.0/skills-switch_0.23.0_linux_amd64.tar.gz"
      sha256 "f4af1d743bff4000da48f1974abca1d75433c8c8ce4a2f52971331d556ab3193"
    end
  end

  def install
    bin.install "skills-switch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-switch version")
  end
end
