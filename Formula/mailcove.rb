class Mailcove < Formula
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"
  version "0.8.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-arm64"
      sha256 "854b83812657de52e5a13ce951f62750feb719381c1bd6e7e08aa8de73a5b7c3"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-amd64"
      sha256 "2339e4c5d8094996539c4a88729d0d2232ee1b5e163d8746f776ae1c61d4e466"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-arm64"
      sha256 "ec86905da2b760e1732e212eef104f656f7d337d75a664e14e4768616ae77963"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-amd64"
      sha256 "8d31f19a79b23ff492875a4a8b347281da97776393d99290c1f5268195f58464"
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
