# The Homebrew formula of the foundation-example CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class FoundationExample < Formula
  desc "Command-line interface of foundation-example"
  homepage "https://github.com/mobile-club/foundation-example-cli"
  version "0.4.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.1/foundation-example-0.4.1-darwin-arm64.tar.gz"
      sha256 "9eab3621d5f71368a62a5e05dfa082dfcc06cf131fb2be7a4102a8f5d6885f50"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.1/foundation-example-0.4.1-darwin-x64.tar.gz"
      sha256 "8f6776ed4fd5bea6ddbb4833ee38505fa7f05ce000fab3e85515d5a78f4f1ffb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.1/foundation-example-0.4.1-linux-arm64.tar.gz"
      sha256 "b90a5ac96a75086718242584a3d346a15ddc57f53a8ee102473e8833ae3a384f"
    end
    on_intel do
      url "https://github.com/mobile-club/foundation-example-cli/releases/download/v0.4.1/foundation-example-0.4.1-linux-x64.tar.gz"
      sha256 "886f8ea6a317a020087f7b0bc0564ae2cc507409f7b0a3e71f70c0dcc24eeac3"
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
