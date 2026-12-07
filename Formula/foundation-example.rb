# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.0/foundation-example-0.4.0-darwin-arm64.tar.gz"
      sha256 "02cd8efbc32b4f4e3a47988292680507e9e7a55167cf2b758e28c34178126b19"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.0/foundation-example-0.4.0-darwin-x64.tar.gz"
      sha256 "caa17ed556ce9ae955d68a5b42c41bd903c8fdd07ddc27f9793a37304b21ed72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.0/foundation-example-0.4.0-linux-arm64.tar.gz"
      sha256 "0b514730545632c817e676649303e7eb262f56413e0d51d18fce65fbe6948197"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.0/foundation-example-0.4.0-linux-x64.tar.gz"
      sha256 "6b51e80dc24f784116200e38a45298c56c5b9e75c062fc94af99229cf5db8d8a"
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
