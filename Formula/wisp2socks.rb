class Wisp2socks < Formula
  desc "HTTP and SOCKS5 proxy over the Wisp protocol"
  homepage "https://github.com/PeronGH/wisp2socks"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.2/wisp2socks-darwin-arm64"
      sha256 "6ed6afa5acbf5803bda2c5fd90f89b09eaf15413b08a660b00d5470d95a51778"
    end
    on_intel do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.2/wisp2socks-darwin-amd64"
      sha256 "5716095af35359ea43c04d0497be6f4670d30ca002652ffb69a7bccc97a5b701"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.2/wisp2socks-linux-arm64"
      sha256 "f5f72bfdff8622855f391cfd4f9299e70e7cd63f105bc6af89581b55b15ea197"
    end
    on_intel do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.2/wisp2socks-linux-amd64"
      sha256 "db7b4d1db141b5a0ccd4d1bdc5eda016322687bfe5fc6ce122816fe1d6eab71a"
    end
  end

  def install
    bin.install Dir["wisp2socks-*"].first => "wisp2socks"
  end

  test do
    system bin/"wisp2socks", "--help"
  end
end
