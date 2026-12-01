cask "utanabi" do
  version "0.1.18"
  sha256 "4f14a07ff644eaed74fb26f98f0bd9e8d34d15572aadc45d85df9b350ec75932"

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
