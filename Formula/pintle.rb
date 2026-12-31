class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.18.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.18.0/pintle-darwin-arm64"
      sha256 "921d556f4865a572e0d338d90fb799ce254bb02b4c68a3e976cfb18ad3ad76a1"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.18.0/pintle-darwin-amd64"
      sha256 "2b48e6ddd70dd4c3e9d8f9b774faa6ec324281450977db09b87342f0d31d62a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.18.0/pintle-linux-arm64"
      sha256 "c77ab68a3ecb10b4a4335ed5596fffff860d9ccf62f74b67de394df53c026fb4"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.18.0/pintle-linux-amd64"
      sha256 "613868c86e5884e61b8a582c7fdd19304a3cf30040b2742835ac69ac61bdb892"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
