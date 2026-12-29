class Wisp2socks < Formula
  desc "HTTP and SOCKS5 proxy over the Wisp protocol"
  homepage "https://github.com/PeronGH/wisp2socks"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.1/wisp2socks-darwin-arm64"
      sha256 "64fbfb44e07f8a9630b36dd39bd2319792aa2a299325536ccd9cfcb462994ee2"
    end
    on_intel do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.1/wisp2socks-darwin-amd64"
      sha256 "ea940b220813f446a9634eece5d3b1cb6c09474cd18d40b1ba041f641e2b7730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.1/wisp2socks-linux-arm64"
      sha256 "72340d4cc6aedbb32d678b9a888823d92e16adda096c5c7ddf0b824c695a5098"
    end
    on_intel do
      url "https://github.com/PeronGH/wisp2socks/releases/download/v0.1.1/wisp2socks-linux-amd64"
      sha256 "8573421ae5e5137a7a372e5ae9843fcba9717c4fcee95ad076e844e23d8a9b90"
    end
  end

  def install
    bin.install Dir["wisp2socks-*"].first => "wisp2socks"
  end

  test do
    system bin/"wisp2socks", "--help"
  end
end
