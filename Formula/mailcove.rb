class Mailcove < Formula
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"
  version "0.10.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-arm64"
      sha256 "556bb8b5387b48d94df9e4eac0a8a8c2c2cad61cb59e00486800f7e8b884ea13"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-amd64"
      sha256 "29f8f1d01024d09eef44e191b6f647d0ad82b7d2a4b9764791c77a262e992ab8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-arm64"
      sha256 "89e5fd3c036c336d226c580452d23815d77a6c9886f028b280d7e70218ff0309"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-amd64"
      sha256 "b27f0637c331fcf1c8608f21d2ec926f2f846db741ce69e1473c15e330a85c46"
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
