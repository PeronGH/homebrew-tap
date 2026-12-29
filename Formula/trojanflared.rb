class Trojanflared < Formula
  desc "Cloudflare Tunnel client with a built-in Trojan-over-WebSocket proxy"
  homepage "https://github.com/PeronGH/trojanflared"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.8/trojanflared-darwin-arm64"
      sha256 "85aa11adc69167e0b84ed9e446b8ab36c20b0ca77e9d282112a53cfb0832e6ac"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.8/trojanflared-darwin-amd64"
      sha256 "d62b7341ce5e901dd2ecf89308e083a365ac26625950fd47aee62e130bdd8400"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.8/trojanflared-linux-arm64"
      sha256 "525295b6d3579ae48eb93513cc94d71eb5833477b33ef7b453a8d7071bde709b"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.8/trojanflared-linux-amd64"
      sha256 "56f4797f831316a0959afcbdf4e311ab85af5e6fb062a5029f39e7dba277102d"
    end
  end

  def install
    bin.install Dir["trojanflared-*"].first => "trojanflared"
  end

  test do
    system bin/"trojanflared", "--help"
  end
end
