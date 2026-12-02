class SkillsSwitch < Formula
  desc "Manage Agent Skills, MCP servers, and system prompts from a terminal UI"
  homepage "https://github.com/est7/skills-switch-tui"
  version "0.21.0"

  on_macos do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.21.0/skills-switch_0.21.0_darwin_arm64.tar.gz"
      sha256 "5478425cdd674025bf49b2084fa7c51cf1260befd8042ad8c7db51496411c6ea"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.21.0/skills-switch_0.21.0_darwin_amd64.tar.gz"
      sha256 "69377226c86696637d9fc063b40ea37c711ea3850b34b8a964bfa398679d7c88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.21.0/skills-switch_0.21.0_linux_arm64.tar.gz"
      sha256 "8634fb87b6e937700c8d102b383a3b9995ba128980c01cb8550fce9f85796c11"
    end

    on_intel do
      url "https://github.com/est7/skills-switch-tui/releases/download/v0.21.0/skills-switch_0.21.0_linux_amd64.tar.gz"
      sha256 "6354ec850cd6b7be7f8bee1d14ca42985b29059f6767bb2eab5e73170bc62a5f"
    end
  end

  def install
    bin.install "skills-switch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-switch version")
  end
end
