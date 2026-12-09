# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.3/foundation-example-0.4.3-darwin-arm64.tar.gz"
      sha256 "b0857987087ac056836dce8328b5f2e0108680f6b104f3eddf4f309cf7b6a5b5"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.3/foundation-example-0.4.3-darwin-x64.tar.gz"
      sha256 "92f180badfd7289d2c275fbbd5fe4785233290f89cb404b3df7d7edbb7b2d039"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.3/foundation-example-0.4.3-linux-arm64.tar.gz"
      sha256 "aac9f1e5153a8b5a2b82860579aadd61b31ccf99fea1b36cd85ab56e6c48fbd3"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.3/foundation-example-0.4.3-linux-x64.tar.gz"
      sha256 "35d7ddfb61cd35331e70b27da5102374c8d7fde251aa68da793378a8b7b3c6db"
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
