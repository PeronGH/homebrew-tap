class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.19.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.19.0/pintle-darwin-arm64"
      sha256 "d25c558e7c288c0b7de3872176ceaf8438f1d1578b717c386e955e8e9995fc93"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.19.0/pintle-darwin-amd64"
      sha256 "3b6834da04198c514dd227ee871f281cd0597868bb3208f08c5d0794e4700b92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.19.0/pintle-linux-arm64"
      sha256 "a55babf828f52c4481bcdc965823790430520c90f668640285fef90b2419a112"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.19.0/pintle-linux-amd64"
      sha256 "120080cdfe786c20c643cc06cca56e75f2d13c82fb51cae75d3d2ee4fa8ac5cb"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
