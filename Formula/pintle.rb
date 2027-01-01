class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.21.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.21.0/pintle-darwin-arm64"
      sha256 "af2d74ca5ee919e2e8fc4381e41be9eb7c7a4e8a02b9f76dae5e8b7fa839c174"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.21.0/pintle-darwin-amd64"
      sha256 "9818b6f65fd3b1392d6fc6f9ef8010d1dc6e402d66e1d8f224ed0670af28f7a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.21.0/pintle-linux-arm64"
      sha256 "e55d29d0bf1c39f2bf37a9803698d2d63871b98b8aebbba908bba751cd17b96c"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.21.0/pintle-linux-amd64"
      sha256 "004c973556b600e47a813f2a137f7d342dd9d9e8f11f5a451932977800f42f85"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
