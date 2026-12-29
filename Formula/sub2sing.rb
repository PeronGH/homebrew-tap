class Sub2sing < Formula
  desc "Convert proxy subscriptions to sing-box configuration"
  homepage "https://github.com/PeronGH/singer"
  version "20"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/PeronGH/singer/releases/download/v20/sub2sing-darwin-arm64"
      sha256 "8567c9e1b6fdc7983f4f102a465117e6793b0d01c114554305ea9f1362ccb2e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeronGH/singer/releases/download/v20/sub2sing-linux-arm64"
      sha256 "712a110577d16f237e414932a2bb7503233e5b712b9870fd3c2871c2c333f775"
    end
    on_intel do
      url "https://github.com/PeronGH/singer/releases/download/v20/sub2sing-linux-amd64"
      sha256 "0c7279242f3990d8c1890494e7baef9e5df7bfdbaba8cb8284575b2c1e5ba184"
    end
  end

  def install
    bin.install Dir["sub2sing-*"].first => "sub2sing"
  end

  test do
    system bin/"sub2sing", "--help"
  end
end
