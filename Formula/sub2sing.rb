class Sub2sing < Formula
  desc "Convert proxy subscriptions to sing-box configuration"
  homepage "https://github.com/PeronGH/singer"
  version "0.25.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/singer/releases/download/v0.25.0/sub2sing-darwin-arm64"
      sha256 "de73c76de6589ba201fdc23015fd69cbcba27ce08292ba6ce91f2debd6681de1"
    end
    on_intel do
      url "https://github.com/PeronGH/singer/releases/download/v0.25.0/sub2sing-darwin-amd64"
      sha256 "dce78a2671900269ee1832d422a1def753b094a461346e30bb818151bdff9479"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/singer/releases/download/v0.25.0/sub2sing-linux-arm64"
      sha256 "456c450711fbeadc1383541f41f11ca5cf601812bce20afcd8562ed6ea1a8bde"
    end
    on_intel do
      url "https://github.com/PeronGH/singer/releases/download/v0.25.0/sub2sing-linux-amd64"
      sha256 "903168d58af6388e4f6a60bd0dbad9f931c0d0e7bccdc6750f3c9911a4bad3e1"
    end
  end

  def install
    bin.install Dir["sub2sing-*"].first => "sub2sing"
  end

  test do
    system bin/"sub2sing", "--help"
  end
end
