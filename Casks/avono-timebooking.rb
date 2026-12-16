cask "avono-timebooking" do
  version "0.6.1"
  sha256 "e30938d76605a80f5f22f46ac4bc960e2832265fc2cc36be15db2bfebc9a6896"

  url "https://github.com/diver80/avono-timebooking/releases/download/v#{version}/AvonoTimebooking-v#{version}-macOS-Universal.dmg"
  name "avono Timebooking"
  desc "Native desktop app to plan, track and book working time locally or in TIM"
  homepage "https://github.com/diver80/avono-timebooking"

  depends_on macos: ">= :monterey"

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
