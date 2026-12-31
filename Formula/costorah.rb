# Homebrew formula for Costorah's agent. The release workflow fills in the version and checksums and attaches the
# result to the draft release; copy it into your tap (a repository named homebrew-costorah) to publish it:
#   brew install muhammedimrans/costorah/costorah
class Costorah < Formula
  desc "Local guard for AI coding agents (Claude Code, Cursor, MCP servers)"
  homepage "https://github.com/muhammedimrans/Costorah_Personal"
  version "0.1.7"
  # PolyForm Strict 1.0.0 (LICENSE in the repository) is not on the SPDX list Homebrew uses
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.7/aineb-agent-macos-aarch64"
      sha256 "9ddb57f04409de9d989dac55fd0ef2e4faf96d0fb9f969d395ae4edbfb03e952"
    end
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.7/aineb-agent-macos-x86_64"
      sha256 "72bc44af12d2da97a32ba8566d6f7aed19d1778859518b3d33f3ff19929dce72"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.7/aineb-agent-linux-x86_64"
      sha256 "36a35bf73c396d53253609e07b94f41de7198d77c3687730d489d2e20435a05a"
    end
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.7/aineb-agent-linux-aarch64"
      sha256 "6f4af17becf7fe71b8ad793f0b2908de85ef5133e072f0ade03dd9b83b3d0cfe"
    end
  end

  def install
    bin.install Dir["aineb-agent-*"].first => "aineb-agent"
    # `aineb-run CMD` is the hard lock (the same program): namespaces on Linux, Seatbelt on macOS
    bin.install_symlink "aineb-agent" => "aineb-run"
  end

  def caveats
    <<~EOS
      Next, run the guided setup. It explains each step and asks before it changes anything
      (your agents' settings, the login service, your Costorah account):
        aineb-agent setup
      Update with `brew upgrade costorah` (the built-in updater leaves Homebrew installs alone).
    EOS
  end

  test do
    assert_match "aineb-agent", shell_output("#{bin}/aineb-agent version")
  end
end
