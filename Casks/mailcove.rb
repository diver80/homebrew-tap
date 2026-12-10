cask "mailcove" do
  version "0.10.16"
  sha256 "92e894dd1cf31a63cb055fc26c916ebf58e37a2cd44a970b38e338e770fa65f6"

  url "https://github.com/diver80/mailcove/releases/download/v#{version}/mailcove-#{version}.dmg"
  name "MailCove"
  desc "Native Email, Calendar & Contacts suite with flexible local & cloud AI"
  homepage "https://diver80.github.io/mailcove/"

  depends_on macos: :monterey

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
