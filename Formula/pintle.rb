class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.17.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.17.0/pintle-darwin-arm64"
      sha256 "97bd00cdf96ee8dd056137217cbc0e31ad82014c2e5e369a65e603b6c8dcee0e"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.17.0/pintle-darwin-amd64"
      sha256 "f5773eba08ffe5add909404d376a78ab1911316b3567ef070f5cbff29e214d54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.17.0/pintle-linux-arm64"
      sha256 "53eda45ffd953b5e0ae61b6ad5453db296c6698bd560da4890bc041a8256a97c"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.17.0/pintle-linux-amd64"
      sha256 "d4628c1eaa2597351b917869a626f592dbf6f87657ba949341e99e02d333e276"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
