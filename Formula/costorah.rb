# Homebrew formula for Costorah's agent. The release workflow fills in the version and checksums and attaches the
# result to the draft release; copy it into your tap (a repository named homebrew-costorah) to publish it:
#   brew install muhammedimrans/costorah/costorah
class Costorah < Formula
  desc "Local guard for AI coding agents (Claude Code, Cursor, MCP servers)"
  homepage "https://github.com/muhammedimrans/Costorah_Personal"
  version "0.1.4"
  # PolyForm Strict 1.0.0 (LICENSE in the repository) is not on the SPDX list Homebrew uses
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.4/aineb-agent-macos-aarch64"
      sha256 "e1a4c03e1fdedbc9aa7d9d1597c595e04f922bc7b9a49574fb98230218d03238"
    end
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.4/aineb-agent-macos-x86_64"
      sha256 "9d628118fcca2aa54701dca56034e11feba9617d1ea535305ade669ca69d154e"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.4/aineb-agent-linux-x86_64"
      sha256 "3b2bf9a9bbcb66200200d9c54bbd1132ed77765c03ab88916b6a310bb23b4d6c"
    end
    on_arm do
      url "https://github.com/muhammedimrans/Costorah_Personal/releases/download/v0.1.4/aineb-agent-linux-aarch64"
      sha256 "b822814ba11d8274e7662e989a9ea237e646bfd19397f871cf304a88fa4d5c75"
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
