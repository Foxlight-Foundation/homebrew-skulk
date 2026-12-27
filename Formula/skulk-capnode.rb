class SkulkCapnode < Formula
  desc "Lightweight Rust Capability & App Node daemon for Skulk clusters"
  homepage "https://github.com/Foxlight-Foundation/skulk-node-sdk"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/Foxlight-Foundation/skulk-node-sdk/releases/download/v0.1.1/skulk-capnode-v0.1.1-darwin-arm64.tar.gz"
      sha256 "a2e03506d07a9661983b17574ccd0b4edc10fc3c5617a24cbdefeda08caacdc1"
    end

    on_intel do
      url "https://github.com/Foxlight-Foundation/skulk-node-sdk/releases/download/v0.1.1/skulk-capnode-v0.1.1-darwin-arm64.tar.gz"
      sha256 "a2e03506d07a9661983b17574ccd0b4edc10fc3c5617a24cbdefeda08caacdc1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Foxlight-Foundation/skulk-node-sdk/releases/download/v0.1.1/skulk-capnode-v0.1.1-linux-arm64-gnu.tar.gz"
      sha256 "353dea61cbda938e2e58baf36a414dca0dada8f047b3f7643d1d89c1526d6e71"
    end

    on_intel do
      url "https://github.com/Foxlight-Foundation/skulk-node-sdk/releases/download/v0.1.1/skulk-capnode-v0.1.1-linux-x64-gnu.tar.gz"
      sha256 "8ddce3f5f767967d758e49cfd2e04e24dddcddf8531c5b7d859088af8e184c8d"
    end
  end

  def install
    bin.install "skulk-capnode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skulk-capnode --version")
  end
end
