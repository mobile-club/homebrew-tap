# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.2.0/foundation-example-0.2.0-darwin-arm64.tar.gz"
      sha256 "ccc7982b6751df05b809c22e6832d6d0ef2324fa041956829e242984ea9a9a12"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.2.0/foundation-example-0.2.0-darwin-x64.tar.gz"
      sha256 "ce5b2906be1f8b9bb1bedd3f6115e60d85b992c2ff96237788ebbdc86a320cea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.2.0/foundation-example-0.2.0-linux-arm64.tar.gz"
      sha256 "aab5e7c4829aa55fbc6c56ae965d9eb094cd08ab17f57d6b6fe43d8c0aed59c2"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.2.0/foundation-example-0.2.0-linux-x64.tar.gz"
      sha256 "a986418de8a2148dbeeebdcf4e6cb33ee1a793c8b06ada543d23235558749740"
    end
  end

  # The tree of the archive goes whole into libexec, so the launcher finds
  # its own Node.js beside it. The mark file tells the CLI that Homebrew
  # installed it.
  def install
    libexec.install Dir["*"]
    (libexec/".install-channel").write "homebrew"
    bin.install_symlink libexec/"bin/foundation-example"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/foundation-example --version")
  end
end
