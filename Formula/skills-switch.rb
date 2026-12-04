class SkillsSwitch < Formula
  desc "Manage Agent Skills, MCP servers, and system prompts from a terminal UI"
  homepage "https://github.com/est7/skills-switch-tui"
  version "0.22.0"

  on_macos do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.22.0/skills-switch_0.22.0_darwin_arm64.tar.gz"
      sha256 "3f7ff67283c4112a710918ee32b9c62508cdbbf91ae4c8f7877038bcde049957"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.22.0/skills-switch_0.22.0_darwin_amd64.tar.gz"
      sha256 "92c7223f67c515d866ab1e5bdfeb33913ffb2dd7c5a830201dfe968e36b717cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.22.0/skills-switch_0.22.0_linux_arm64.tar.gz"
      sha256 "ce2d1c24330b6f23c1de8c9c201488de9014b8ca94293118800042149aaa2cd1"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.22.0/skills-switch_0.22.0_linux_amd64.tar.gz"
      sha256 "fbbf417d1520b4ecbab0d2884d44b6fbf8f63cef4d9a1eee97cbc04494da377f"
    end
  end

  def install
    bin.install "skills-switch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-switch version")
  end
end
