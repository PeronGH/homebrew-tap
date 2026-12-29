class Punch < Formula
  desc "Peer-to-peer TCP and UDP port forwarding over iroh"
  homepage "https://github.com/PeronGH/punch"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/punch/releases/download/v0.15.0/punch-darwin-arm64"
      sha256 "1249fa3dc3857ee51f15b6e06897041bc48766fd127e00520ef9e81b376b459c"
    end
    on_intel do
      url "https://github.com/PeronGH/punch/releases/download/v0.15.0/punch-darwin-amd64"
      sha256 "b8998b4e4de788692caa7f760ca9dd61db8db8d3bcb9c7916bba6aacf6a13b75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/punch/releases/download/v0.15.0/punch-linux-arm64"
      sha256 "05f40c8a0b966f498e87f160d067891a30d6dd8dfa9a2495c8901fd02af12825"
    end
    on_intel do
      url "https://github.com/PeronGH/punch/releases/download/v0.15.0/punch-linux-amd64"
      sha256 "6f97e0830bb85b22b888f3f0c1f36d9c386c73f9feb2b47f9c0c05124ce8ef97"
    end
  end

  def install
    bin.install Dir["punch-*"].first => "punch"
  end

  test do
    system bin/"punch", "--help"
  end
end
