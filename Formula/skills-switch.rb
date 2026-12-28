class SkillsSwitch < Formula
  desc "Manage Agent Skills, MCP servers, and system prompts from a terminal UI"
  homepage "https://github.com/est7/skills-switch-tui"
  version "0.23.1"

  on_macos do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.1/skills-switch_0.23.1_darwin_arm64.tar.gz"
      sha256 "3c6f2ffdb55ba0a376588d42db6e16048cb751842aa032cebe7cdecdd7bd5e7b"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.1/skills-switch_0.23.1_darwin_amd64.tar.gz"
      sha256 "4d6c0baa515c01c49d64b6eee9325185875c7012e3acfd1aee11d0d063fd366a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.1/skills-switch_0.23.1_linux_arm64.tar.gz"
      sha256 "7d07b34737447f7713c5f27ba57af0276b48de9219c2b38d728074af68c1ac16"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.23.1/skills-switch_0.23.1_linux_amd64.tar.gz"
      sha256 "6ebd9cbe25adb565a31145212ef0cc485a54cecb044d6f4a11e396001777620f"
    end
  end

  def install
    bin.install "skills-switch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-switch version")
  end
end
