class Mailcove < Formula
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"
  version "0.10.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-arm64"
      sha256 "335c430e787a6b3028172e20ba891949c4ef5d00f4ee2b0dfc5d8878c2bfdf4f"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-darwin-amd64"
      sha256 "26b60321076df05e2a219e050771c3ead9c2b9ed1ef1dbe4989d728c52a98b45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-arm64"
      sha256 "b64067ff9abff0e837bdd210916a6c7dfc9ae224e7401d0b602836a671e820b3"
    else
      url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-linux-amd64"
      sha256 "2dc700ef066c376dbae8f1877c0be47cbc3098dc01079058b80f4f8e2df9e4c3"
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
