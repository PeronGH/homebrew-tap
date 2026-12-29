class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.10.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-arm64"
      sha256 "84fac56dbce575f7cf1bdeff65cf672ca65178efd23f2c8deb7c29345546b4f5"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-amd64"
      sha256 "a1cc682aaa43a0c5cb37c9a6cafa8c79a7be55bda0ae4f39bef8b069f9bd26aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-arm64"
      sha256 "348809aa0cfd4d0056d90182ed30c17b4dc7f9b8c9a4b6fc8af2abc76cb29376"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-amd64"
      sha256 "812dbef4f196b24a01345c0496f6e31e05e44d721d4b624af35467dc8a8e4643"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
