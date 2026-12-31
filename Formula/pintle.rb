class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.16.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.16.0/pintle-darwin-arm64"
      sha256 "d914eed8699c3828e08de2b3716878eca9c0122362797fb8bc8616e41d54ae43"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.16.0/pintle-darwin-amd64"
      sha256 "1646f6ed35995dc0bd6576edfd82a74417523c5430d81702b51d2bf30b34760d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.16.0/pintle-linux-arm64"
      sha256 "8fed34c32751f6bb94c6817f8e96c3a52359e6829a90517c92fd71cef18937a4"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.16.0/pintle-linux-amd64"
      sha256 "4cd6f02fd1d9bc0f6c860d98b3aa3a518fe4cb959b2fa448a290e25cfcad8577"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
