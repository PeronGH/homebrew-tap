class Trojanflared < Formula
  desc "Cloudflare Tunnel client with a built-in Trojan-over-WebSocket proxy"
  homepage "https://github.com/PeronGH/trojanflared"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.6/trojanflared-darwin-arm64"
      sha256 "23e73f52784b7c05487bef9cb4cf747401010dbc0f66916794c91765c3b29505"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.6/trojanflared-darwin-amd64"
      sha256 "af8aec691c2ffbf40534e615a4ef193bb6c8ac7b633e93fcd501f7c0afee35fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.6/trojanflared-linux-arm64"
      sha256 "d92b1349813fac696a0c3e602d6bc6b73bba1211ceb84b19558c9489786f81d2"
    end
    on_intel do
      url "https://github.com/PeronGH/trojanflared/releases/download/v0.1.6/trojanflared-linux-amd64"
      sha256 "2f6d61ba9a69ad4a63305b71e880921e0f73805b850475fd8ca3e234e1e05cd7"
    end
  end

  def install
    bin.install Dir["trojanflared-*"].first => "trojanflared"
  end

  test do
    system bin/"trojanflared", "--help"
  end
end
