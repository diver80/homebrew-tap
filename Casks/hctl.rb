cask "hctl" do
  version "0.1.1"
  sha256 "b103371a75eb7facc1c99f468e3e95a3013b4be82a08bb8bb489ce3d8931118d"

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
