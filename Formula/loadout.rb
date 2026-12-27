class Loadout < Formula
  desc "CLI tool for managing and composing configuration fragments across projects"
  homepage "https://github.com/noheltcj/loadout"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/noheltcj/loadout/releases/download/v0.8.0/loadout-macos-arm64.tar.gz"
      sha256 "abf41b00b75322df2cb6ef9e52bb9f85d1aeb8d285bc8cd39118e43b0a386da5"
    else
      url "https://github.com/noheltcj/loadout/releases/download/v0.8.0/loadout-macos-x64.tar.gz"
      sha256 "b6667fb8aaefaeef6a8daefb71f4872dbe8729a6239f337d6818c6797e1dc5af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/noheltcj/loadout/releases/download/v0.8.0/loadout-linux-arm64.tar.gz"
      sha256 "3ee4ff1f30e0b105e0e1bd095a0f729e6b562364afaa7b6d8d09e0cf8919af55"
    else
      url "https://github.com/noheltcj/loadout/releases/download/v0.8.0/loadout-linux-x64.tar.gz"
      sha256 "d7ed7824222e58ef724765b461f2eb54f591c423ec4639abc034e986c306e85e"
    end
  end

  def install
    bin.install "loadout"
  end

  test do
    assert_match "Usage: loadout", shell_output("#{bin}/loadout --help")
  end
end
