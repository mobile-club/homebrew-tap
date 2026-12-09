# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.2/foundation-example-0.4.2-darwin-arm64.tar.gz"
      sha256 "6106141a68520906a4bdb1fd802ace8bdbd0ce2d4d6cbc4dcaa64c030b6ee81b"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.2/foundation-example-0.4.2-darwin-x64.tar.gz"
      sha256 "9df6fa5e63b9f77e6f3c9e6244f9839899ac7f9a1b7ec18bc6c50ea24aed9922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.2/foundation-example-0.4.2-linux-arm64.tar.gz"
      sha256 "1d50926b98ac2911e710f70e3ed6d1807465c913e28cc892e6e925164c135511"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.2/foundation-example-0.4.2-linux-x64.tar.gz"
      sha256 "5d1929e888545433ce662703bdca6de0abd68edae413f27e01b549c3f6157ebe"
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
