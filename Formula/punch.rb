class Punch < Formula
  desc "Peer-to-peer TCP and UDP port forwarding over iroh"
  homepage "https://github.com/PeronGH/punch"
  version "8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/punch/releases/download/v8/punch-darwin-arm64"
      sha256 "5dc1d527782ad4b0f2bc61eb38036ba703a9dd28aadf8ff837304f2cda3da56b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/punch/releases/download/v8/punch-linux-arm64"
      sha256 "2013ed004a940551d9c3bd3fc6952eedf0f39c0598d03650df6d29bf65b6ee41"
    end
    on_intel do
      url "https://github.com/PeronGH/punch/releases/download/v8/punch-linux-amd64"
      sha256 "7f7cced19891546289f4824a88ad31bd331348ea90cfca27ddb2e6af2ca04168"
    end
  end

  def install
    bin.install Dir["punch-*"].first => "punch"
  end

  test do
    system bin/"punch", "--help"
  end
end
