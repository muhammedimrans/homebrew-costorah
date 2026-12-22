# Homebrew formula for Costorah's agent. The release workflow fills in the version and checksums and attaches the
# result to the draft release; copy it into your tap (a repository named homebrew-costorah) to publish it:
#   brew install muhammedimrans/costorah/costorah
class Costorah < Formula
  desc "Local guard for AI coding agents (Claude Code, Cursor, MCP servers)"
  homepage "https://github.com/muhammedimrans/Costorah_Personal"
  version "0.1.0"
  license ":cannot_represent"

  on_macos do
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.0/aineb-agent-macos-aarch64"
      sha256 "0b020694638999aee81f4c38b643648aafd13f6d33ea042fdd51b725403bff81"
    end
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.0/aineb-agent-macos-x86_64"
      sha256 "586a6ceea60039459497ddd3040542eaad6916816388cb8b6b3d48ab1cccee90"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.0/aineb-agent-linux-x86_64"
      sha256 "c5ebac036be994c43259eab94caf7aa5d7ad9b1e52205aec6479ccc650a47eda"
    end
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.0/aineb-agent-linux-aarch64"
      sha256 "529c846cbf58c49001ba44ed47cd61ea8aae5c5d6bf5978453757604750ace4b"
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
