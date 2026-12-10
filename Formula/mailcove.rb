class Mailcove < Formula
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"
  version "0.10.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-arm64"
      sha256 "7fdcab96808aba7228d678dc49ae2343194b2ec7565ac1073f202428438a1279"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-amd64"
      sha256 "5cd4a6f935d0aaeceedf12c6e42645b2e2bc3caaccb02b351ecd19f7c3d06724"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-arm64"
      sha256 "904de1de4d8de764a7e0c5b8355dfda5b076f8e624fd7bee8ad893f6add2f545"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-amd64"
      sha256 "f9da2643242af24df68b91b44ff3c1a610add10daab350eee24505a3ecc0d7b1"
    end
  end

  def install
    bin.install Dir["mailcove-*"].first => "mailcove"
  end

  def caveats
    if OS.mac?
      <<~EOS
        For the macOS MailCove.app bundle (Dock icon, notifications, mailto: handler),
        prefer the Homebrew Cask instead:
          brew install --cask diver80/tap/mailcove
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mailcove --version")
  end
end
