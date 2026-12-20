class RexAmqUi < Formula
  desc "Floating Crew and Epics cockpit panel for Rex sessions over AMQ"
  homepage "https://github.com/est7/rex-amq-ui"
  license "MIT"

  depends_on "loaful/tap/corex"

  on_macos do
    on_arm do
      url "https://github.com/est7/rex-amq-ui/releases/download/v0.4.0/rex-amq-ui_0.4.0_darwin_arm64.tar.gz"
      sha256 "ad8f934aadfb5960f781377723d643cf8f0773a5d7c862a77936dc7a2df086d7"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-ui/releases/download/v0.4.0/rex-amq-ui_0.4.0_darwin_amd64.tar.gz"
      sha256 "b49fd266f45cc180e4596702958137b4d1ac8ca7ce4743eeeeb1e90af28ebedf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/est7/rex-amq-ui/releases/download/v0.4.0/rex-amq-ui_0.4.0_linux_arm64.tar.gz"
      sha256 "6a2c650a33d38849f314be7d9515ada61fb26b61014705b29b3f132b32ac8bb7"
    end

    on_intel do
      url "https://github.com/est7/rex-amq-ui/releases/download/v0.4.0/rex-amq-ui_0.4.0_linux_amd64.tar.gz"
      sha256 "11a3f58127d54e398ca372b2b8f6a92d8be877a4241fbb335bb03d61962db873"
    end
  end

  def install
    bin.install "rex-amq-ui"
    pkgshare.install "lua/rex-amq-ui/init.lua", "lua/rex-amq-ui/tests"
  end

  def caveats
    <<~EOS
      Load the plugin from your Rex init.lua (~/.config/rex/init.lua by default):
        dofile("#{opt_pkgshare}/init.lua").setup{ toggle_key = "cmd+shift+a", waiting_key = "cmd+shift+u" }
      then run:
        rex config check && rex config reload
      Cmd+Shift+A toggles the floating panel; Cmd+Shift+U jumps to the agent waiting on you.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/rex-amq-ui --version")
    assert_predicate pkgshare/"init.lua", :exist?
  end
end
