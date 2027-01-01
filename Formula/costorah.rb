# Homebrew formula for Costorah's agent. The release workflow fills in the version and checksums and attaches the
# result to the draft release; copy it into your tap (a repository named homebrew-costorah) to publish it:
#   brew install muhammedimrans/costorah/costorah
class Costorah < Formula
  desc "Local guard for AI coding agents (Claude Code, Cursor, MCP servers)"
  homepage "https://github.com/muhammedimrans/Costorah_Personal"
  version "0.1.10"
  # PolyForm Strict 1.0.0 (LICENSE in the repository) is not on the SPDX list Homebrew uses
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.10/aineb-agent-macos-aarch64"
      sha256 "617db72468fb03d088113974433283ffc1cb66a625ad1180963cdad1bfd8c874"
    end
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.10/aineb-agent-macos-x86_64"
      sha256 "f31e54539cc39f7e8f2ff672dc5daa83c717ff78fb26fc71803652fa1d3172ea"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.10/aineb-agent-linux-x86_64"
      sha256 "2c9ce11ab68d6002bbfbfbe8b3483f64e9f9fa72c34ffbd1b57f6a805c515d7d"
    end
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.10/aineb-agent-linux-aarch64"
      sha256 "e890a4b71f67de4a110ad61c839018b093b261976be6f2984dcb694c1b9b4181"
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
