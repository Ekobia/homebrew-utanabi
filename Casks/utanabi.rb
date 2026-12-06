cask "utanabi" do
  version "0.1.72"
  sha256 "dad55e2d8a877a32d376a56a7a82114e03c6da7e3903a7cdc31a9a728445a2c6"

  url "https://github.com/JasonPKnoll/utanabi/releases/download/v#{version}/Utanabi-#{version}-macos.zip"
  name "Utanabi"
  desc "Learn Japanese through song lyrics"
  homepage "https://github.com/JasonPKnoll/utanabi"

  # The app updates itself (Settings, then Updates), so brew upgrade leaves it be unless asked with --greedy.
  auto_updates true
  depends_on macos: :monterey

  app "Utanabi.app"

  # Utanabi isn't notarized by Apple yet, so macOS would refuse to open it the first time. The download is checked
  # against the release's SHA-256 above; once it's in place, its quarantine flag comes off so it opens straight away.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Utanabi.app"]
  end

  zap trash: [
    "~/Library/Application Support/Utanabi",
    "~/Library/Logs/Utanabi",
  ]
end
