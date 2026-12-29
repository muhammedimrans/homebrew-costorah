# Homebrew formula for Costorah's agent. The release workflow fills in the version and checksums and attaches the
# result to the draft release; copy it into your tap (a repository named homebrew-costorah) to publish it:
#   brew install muhammedimrans/costorah/costorah
class Costorah < Formula
  desc "Local guard for AI coding agents (Claude Code, Cursor, MCP servers)"
  homepage "https://github.com/muhammedimrans/Costorah_Personal"
  version "0.1.5"
  # PolyForm Strict 1.0.0 (LICENSE in the repository) is not on the SPDX list Homebrew uses
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.5/aineb-agent-macos-aarch64"
      sha256 "1f70bfe4485416b19c5ac4bad6335b6b765406890624df8999a9c77a51495fd3"
    end
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.5/aineb-agent-macos-x86_64"
      sha256 "26ef359fabb70ccc8819158f8bdca15523e53cef6acadb5164b301751170bdad"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.5/aineb-agent-linux-x86_64"
      sha256 "b5adb030f7253f3ab44971ca3e8c883105d7a3bab822d6282d0785edb90beec9"
    end
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.5/aineb-agent-linux-aarch64"
      sha256 "a4dad6310bc84a7be565668c07010ada7e592a1bcef24870c5d257e5253eb706"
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
