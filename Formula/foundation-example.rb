# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.7/foundation-example-0.4.7-darwin-arm64.tar.gz"
      sha256 "040822c27dedbc0b2c99a50280a022ca12cdd8d1cd722c1d1fff5dac2177b631"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.7/foundation-example-0.4.7-darwin-x64.tar.gz"
      sha256 "5189ecc8449ea7d569060c83fd0e93446855e7080effea04c29138dfcdd96cb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.7/foundation-example-0.4.7-linux-arm64.tar.gz"
      sha256 "970012461a5dfdc5bf8bbe31989800ceab5ba3f9d5a9c2d8b8e9853f3d4ce43d"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.7/foundation-example-0.4.7-linux-x64.tar.gz"
      sha256 "b596a135a421f40bc65f4719668c9981df939302c6c06a2cb410b73c7bc1474f"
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
