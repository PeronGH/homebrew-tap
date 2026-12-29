class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.9.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-arm64"
      sha256 "a17345b09455792b7ed53d7b8bb4a2c950bd1cd73568072b9ba11521898ea69d"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-amd64"
      sha256 "7d78e2380f32c75128e98f8b33b44b00204f4933143714eb37095435827662b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-arm64"
      sha256 "6149e7f091670cd7852ea61e4f8236e91dc08f6364446b3a56cc5d3fc95fe2b1"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-amd64"
      sha256 "62bbcb9530c8680c58671301bc109b348961051339d6c6f18fd91ead19119228"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
