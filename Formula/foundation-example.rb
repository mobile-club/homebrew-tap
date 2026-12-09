# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.4/foundation-example-0.4.4-darwin-arm64.tar.gz"
      sha256 "578084f5a513aafb331d4d66d3b4707c96099105a9debf9f471e3979a3aab57c"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.4/foundation-example-0.4.4-darwin-x64.tar.gz"
      sha256 "aa1ff4ca85a55579e1772615ecf24837dc16eb5d17b026361517a03938ea0944"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.4/foundation-example-0.4.4-linux-arm64.tar.gz"
      sha256 "3a471e8f00970551c2308a2cfd2df1e585be53b3d2fc40849a4c257c5171e72a"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.4/foundation-example-0.4.4-linux-x64.tar.gz"
      sha256 "c0f76057b8d08a9dc21abf036a6974d84ec7d36e4e005384161f78725b87fca8"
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
