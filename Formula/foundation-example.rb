# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.3.0/foundation-example-0.3.0-darwin-arm64.tar.gz"
      sha256 "8249a7f38c6d368a83cafddc8177d402b9cd085de3923129b645a9a33bbfef9f"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.3.0/foundation-example-0.3.0-darwin-x64.tar.gz"
      sha256 "ab43183e9163f6fc932efae698a0ad5b60f0537cc6efee8728c208068fe480fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.3.0/foundation-example-0.3.0-linux-arm64.tar.gz"
      sha256 "135d7f4fd0a91e20c277f37c1a1942f38df0e61d98777f3dba462ae6482d8ac4"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.3.0/foundation-example-0.3.0-linux-x64.tar.gz"
      sha256 "d7fc9c9415eb596cda04aa88a473682c442cb23f5e5103e7c474bcd9072cf51b"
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
