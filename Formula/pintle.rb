class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.13.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.13.0/pintle-darwin-arm64"
      sha256 "967e64d508530a361528d3385871f4a9ee0a55634d02dac528e93f67ce9a8642"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.13.0/pintle-darwin-amd64"
      sha256 "685448c6704633a661f4c170723662d29fb4419abf19bd51aead3fcadedb216d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.13.0/pintle-linux-arm64"
      sha256 "7eba14d633ab3a445f5848438fa3e4db1f402ed3beb19e58b923abe68f57003b"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.13.0/pintle-linux-amd64"
      sha256 "885744ee7804d3590a139522be95989d7241ebbcf7da64cfc41b1f9ce18797a2"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
