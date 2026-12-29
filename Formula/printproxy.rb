class Printproxy < Formula
  desc "Print the system proxy settings as shell export lines"
  homepage "https://github.com/PeronGH/printproxy"
  version "6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/printproxy/releases/download/v6/printproxy-darwin-arm64"
      sha256 "d46cfa83b91817d3a5e7f265d7b9a5c6f213f3e8845397dd7e6d00fd7c0342d2"
    end
    on_intel do
      url "https://github.com/PeronGH/printproxy/releases/download/v6/printproxy-darwin-amd64"
      sha256 "a9620d91b70eb98692e48037c0d45a939e5d662450f2bedc07594b9ba837e89e"
    end
  end

  on_linux do
  end

  def install
    bin.install Dir["printproxy-*"].first => "printproxy"
  end

  test do
    system bin/"printproxy", "--help"
  end
end
