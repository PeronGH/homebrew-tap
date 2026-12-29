class Pintle < Formula
  desc "Lightweight unofficial CLI client for EagleCloud Yunshu"
  homepage "https://github.com/PeronGH/pintle"
  version "0.11.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-arm64"
      sha256 "8f90da32a74359b28b5820ecbb8bd3362e42d85de6ced47cfae9583bc60919e5"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-darwin-amd64"
      sha256 "ab34063fb4f17a7f8b31182577f489d048cf74f50a3a71d3ae15fcd19cb449c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-arm64"
      sha256 "8deee96ea7e65d99accdd97ccd5563380da337b796f1e935f7eb90b64232a4c3"
    end
    on_intel do
      url "https://github.com/PeronGH/pintle/releases/download/v#{version}/pintle-linux-amd64"
      sha256 "7f384b201b50328f6ce6fe6dd462c65cca0ddf5df169fb25646cc53684908acf"
    end
  end

  def install
    bin.install Dir["pintle-*"].first => "pintle"
  end

  test do
    system bin/"pintle", "--help"
  end
end
