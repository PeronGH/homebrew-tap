class Printproxy < Formula
  desc "Print the system proxy settings as shell export lines"
  homepage "https://github.com/PeronGH/printproxy"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/printproxy/releases/download/v0.10.0/printproxy-darwin-arm64"
      sha256 "a76631ad0f492c5fcdd2aa19e7fa7995cbc9d1e14e504c1dc1b231a19063bbb5"
    end
    on_intel do
      url "https://github.com/PeronGH/printproxy/releases/download/v0.10.0/printproxy-darwin-amd64"
      sha256 "38b159a69ee2a8381dc7836a047eae7217f17ce0985c935881a7924079080243"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/printproxy/releases/download/v0.10.0/printproxy-linux-arm64"
      sha256 "85234d311bedc996b053555f464419e94305321849ed64f0dac957615ebec341"
    end
    on_intel do
      url "https://github.com/PeronGH/printproxy/releases/download/v0.10.0/printproxy-linux-amd64"
      sha256 "6f7c2c026a58c005fe80c0da3d37dea38c0271c831a57cb4f177b90785192c46"
    end
  end

  def install
    bin.install Dir["printproxy-*"].first => "printproxy"
  end

  test do
    system bin/"printproxy", "--help"
  end
end
