class SkillsSwitch < Formula
  desc "Manage Agent Skills, MCP servers, and system prompts from a terminal UI"
  homepage "https://github.com/est7/skills-switch-tui"
  version "0.24.0"

  on_macos do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.24.0/skills-switch_0.24.0_darwin_arm64.tar.gz"
      sha256 "04d50fd4349aef1b13ec841db5626e0a1c80d48c19197d90d011152b413a7f80"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.24.0/skills-switch_0.24.0_darwin_amd64.tar.gz"
      sha256 "db5c7e0b0e155a376eb60af9e55aa0b5b15b8fe5c160af762d14a037ff9cd95e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.24.0/skills-switch_0.24.0_linux_arm64.tar.gz"
      sha256 "a9eaf204ca3facfc1b7cb1d1320c346c0dc8c0897384983f6ac0f972c37f529e"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.24.0/skills-switch_0.24.0_linux_amd64.tar.gz"
      sha256 "2afac72b05707d1bb0accdd38e600db64d56d3c7c60659188ece7696c4e12ec4"
    end
  end

  def install
    bin.install "skills-switch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-switch version")
  end
end
