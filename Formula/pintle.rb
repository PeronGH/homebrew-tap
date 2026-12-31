class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.14.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.14.0/pintle-darwin-arm64"
      sha256 "85d110546f99fd9e112263de6362946c6ecb5b503b5f83227bf89dc855d1a10a"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.14.0/pintle-darwin-amd64"
      sha256 "1b7c6543c2792b179363ff445415b6463514a323ec16e9d81eca4e354606c6f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.14.0/pintle-linux-arm64"
      sha256 "376f3740294636191cc734867277d8365f513345e49f42d3923646f12178537a"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.14.0/pintle-linux-amd64"
      sha256 "a8d03516b973ca78f4f42764d8795b54bd581bda9b9975ae7b7fc59a171b31dc"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
