cask "avono-timebooking" do
  version "0.6.2"
  sha256 "08861a62158a6df0a9c1a2910c15586a30ab108dad577e7afdc10c60644ed680"

  url "https://github.com/diver80/avono-timebooking/releases/download/v#{version}/AvonoTimebooking-v#{version}-macOS-Universal.dmg"
  name "avono Timebooking"
  desc "Native desktop app to plan, track and book working time locally or in TIM"
  homepage "https://github.com/diver80/avono-timebooking"

  depends_on macos: :monterey

  app "avono Timebooking.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/avono Timebooking.app"],
        writable_paths: ["avono Timebooking.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  zap trash: [
    "~/.avono-timebooking",
    "~/Library/Preferences/com.avono.timebooking.plist",
  ]

  caveats <<~EOS
    avono Timebooking is ad-hoc signed (not notarized). If macOS still blocks the first launch, run:
      xattr -dr com.apple.quarantine "/Applications/avono Timebooking.app"
    After each install or upgrade macOS asks once for the keychain
    (TIM password, Jira tokens): choose "Always Allow".
  EOS
end
