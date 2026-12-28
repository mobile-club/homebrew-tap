# The Homebrew formula of the verdict-internal CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class VerdictInternal < Formula
  desc "Command-line interface of verdict-internal"
  homepage "https://github.com/mobile-club/verdict-cli"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/verdict-cli/releases/download/v0.1.0/verdict-internal-0.1.0-darwin-arm64.tar.gz"
      sha256 "4316c7ad499ef78051d1f5cf84796b219bc0de88849fb169bdcc9033629af977"
    end
    on_intel do
      url "https://github.com/mobile-club/verdict-cli/releases/download/v0.1.0/verdict-internal-0.1.0-darwin-x64.tar.gz"
      sha256 "d5f2d2c962f38fc04326f6816086a48c3bf7c0e0fe292137acb1d6a335a2a703"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/verdict-cli/releases/download/v0.1.0/verdict-internal-0.1.0-linux-arm64.tar.gz"
      sha256 "df9931b7c847c8bc2a704c2ddc9191b6d1e541cd44ff086030cb2c7103976ca5"
    end
    on_intel do
      url "https://github.com/mobile-club/verdict-cli/releases/download/v0.1.0/verdict-internal-0.1.0-linux-x64.tar.gz"
      sha256 "6daeb18594d18edeb398c3b9c16dedbf21cde2d9de89c5c288b9c7e397806a27"
    end
  end

  # The tree of the archive goes whole into libexec, so the launcher finds
  # its own Node.js beside it. The mark file tells the CLI that Homebrew
  # installed it.
  def install
    libexec.install Dir["*"]
    (libexec/".install-channel").write "homebrew"
    bin.install_symlink libexec/"bin/verdict-internal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict-internal --version")
  end
end
