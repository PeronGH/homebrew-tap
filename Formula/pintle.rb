class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.12.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.12.0/pintle-darwin-arm64"
      sha256 "14cd3c5099165f11c507438d664e3924c748c893af1b3a079d6da62172327bd7"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.12.0/pintle-darwin-amd64"
      sha256 "4bb872413339a4cddb5697963b7fc6e50d7cacbf4e574b7d2c2834f51e525705"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.12.0/pintle-linux-arm64"
      sha256 "dadf36b347ff1c0d185ad2960a969cc07ca3b129f80b3dd19fea7e6537f77b3e"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.12.0/pintle-linux-amd64"
      sha256 "d3c058ce0e93cb0ae02287e04b18554c7bf09b755f46699e9e44dc7b624da9c8"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
