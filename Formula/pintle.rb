class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.20.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.20.0/pintle-darwin-arm64"
      sha256 "79d433e04a00b0928ce40b8100737ec88b786ba460a5525e02f9f1d19c00b68b"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.20.0/pintle-darwin-amd64"
      sha256 "593296b615bdb20d8437a19176753a9ef02af705a5c58268365858b701c7de70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.20.0/pintle-linux-arm64"
      sha256 "54f5129875d092ab1e026dddc1bc4921013aae8a74207fec9ac2fc17fd7a952e"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.20.0/pintle-linux-amd64"
      sha256 "206efb954b79b125d3fb461e0e071881f6f1bdf26287a1d0a280f5c0ac8bac90"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
