class Mailcove < Formula
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"
  version "0.10.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-arm64"
      sha256 "7d6696731b91d15a939c40981dae9b9936f0a12f0bdcc9757bdd0e1931d91baa"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-amd64"
      sha256 "30df903adfbf7fb2e302416a06bd7ab1f80a3687124c9e50d4f99be1fc433afa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-arm64"
      sha256 "a103d0abe0d424f9751c49a9c892a5173c491fdfa5d3652da85ca227415bed14"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-amd64"
      sha256 "90632f2a31a58ea7b10bbdee1324f628524c04dc14defab9721721349cdab216"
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
