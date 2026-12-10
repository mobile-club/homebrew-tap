# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.6/foundation-example-0.4.6-darwin-arm64.tar.gz"
      sha256 "377c2ed408acb7942ca7b9454556439fca68a0ac44e667b40a376e333b214160"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.6/foundation-example-0.4.6-darwin-x64.tar.gz"
      sha256 "75e322d6e9adbcfd4c319fc841cd67e8914846422b97cc24f9af33342a4a7906"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.6/foundation-example-0.4.6-linux-arm64.tar.gz"
      sha256 "f13aac4bca03916944d7b39c8490d7e6ff79620901c063c79584016aa73e1ee7"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.6/foundation-example-0.4.6-linux-x64.tar.gz"
      sha256 "c358a817f9cc56a6b73474265f2c037b13b891d6c2807cea0056cb845ffe770f"
    end
  end

  # The tree of the archive goes whole into libexec, so the launcher finds
  # its own Node.js beside it. The mark file tells the CLI that Homebrew
  # installed it.
  def install
    libexec.install Dir["*"]
    (libexec/".install-channel").write "homebrew"
    bin.install_symlink libexec/"bin/foundation-example"
    bash_completion.install libexec/"share/completions/foundation-example.bash" => "foundation-example"
    zsh_completion.install libexec/"share/completions/_foundation-example"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foundation-example --version")
  end
end
