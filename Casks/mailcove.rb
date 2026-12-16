cask "mailcove" do
  version "0.10.20"
  sha256 "9162adad1a26e33c8545735f5773ccfd3fd425aa88d32452396093d797c4e0f8"

  url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-#{version}.dmg"
  name "MailCove"
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"

  depends_on macos: :ventura

  app "MailCove.app"
  binary "#{appdir}/MailCove.app/Contents/MacOS/MailCove", target: "mailcove"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MailCove.app"],
        writable_paths: ["MailCove.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: [
    "~/Library/Application Support/mailcove",
    "~/Library/Caches/mailcove",
    "~/Library/Preferences/dev.mailcove.app.plist",
  ]

  caveats <<~EOS
    MailCove is ad-hoc signed (not notarized). If macOS still blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/MailCove.app
  EOS
end
