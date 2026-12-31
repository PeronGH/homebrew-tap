class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.15.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.15.0/pintle-darwin-arm64"
      sha256 "224bfd79ec9805f02913f38034236732a397a8be17d6df66366c43b915e592eb"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.15.0/pintle-darwin-amd64"
      sha256 "94740aca969a38a1825b722a504b1dc05fa1781377d80e89e7d1fdc0270c7a98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v0.15.0/pintle-linux-arm64"
      sha256 "8ccc52e350d232705d4dbf40e167511aca1a5f141c57eef139bdb22e19d8918f"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v0.15.0/pintle-linux-amd64"
      sha256 "b344a1116e215548f034202ce7544ddd0c9cd56e84ff93f8cef40cb8c0a625ab"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
