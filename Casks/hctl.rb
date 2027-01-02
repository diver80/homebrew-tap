cask "hctl" do
  version "0.1.2"
  sha256 "0487b917bad9f188adb5fab0b005db1693f49e3f0c96be0e95cfc236e8112f08"

  url "https://github.com/diver80/hctl/releases/download/v#{version}/hctl-#{version}.dmg"
  name "Hctl"
  desc "Menu bar app and CLI for Philips Hue lights and Nest doorbell alerts"
  homepage "https://frankhess.de/hctl/"

  depends_on macos: :ventura

  app "Hctl.app"
  binary "#{appdir}/Hctl.app/Contents/Resources/bin/hctl"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Hctl.app"],
        writable_paths: ["Hctl.app"],
        writable_base:  :appdir,
        must_succeed:   false
  end

  uninstall quit: "de.diver80.hctl"

  zap trash: [
    "~/Library/Application Support/hctl",
    "~/Library/Caches/hctl",
    "~/Library/Preferences/de.diver80.hctl.plist",
  ]

  caveats <<~EOS
    Live pictures from Nest cameras need ffmpeg:
      brew install ffmpeg

    Hctl is ad-hoc signed (not notarized). If macOS still blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/Hctl.app
  EOS
end
