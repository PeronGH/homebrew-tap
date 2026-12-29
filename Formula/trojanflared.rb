class Trojanflared < Formula
  desc "Cloudflare Tunnel client with a built-in Trojan-over-WebSocket proxy"
  homepage "https://github.com/PeronGH/trojanflared"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.7/trojanflared-darwin-arm64"
      sha256 "79474a4b3b8f5ab9ac298b0b4b41721edcbc6141ab300cbf167074607eee9d2c"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.7/trojanflared-darwin-amd64"
      sha256 "f91135c39389c8faf0f2c84f48522843a639f775aa7f1d376401c70197a309c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.7/trojanflared-linux-arm64"
      sha256 "24b807b8ca134fa6f6a90023f223c937979ba8371de8439ddcd9c21323165a32"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.7/trojanflared-linux-amd64"
      sha256 "bc57e2632c24843e362c0a20f91104d024528cd94b21d741b4a94becd516368b"
    end
  end

  def install
    bin.install Dir["trojanflared-*"].first => "trojanflared"
  end

  test do
    system bin/"trojanflared", "--help"
  end
end
