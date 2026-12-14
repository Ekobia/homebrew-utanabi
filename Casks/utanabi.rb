cask "utanabi" do
  version "0.1.103"
  sha256 "04717d642c936ce47af2cf1db87a615a86341af16c49c884856bd3e79e5851b2"

  url "https://github.com/ekobia/utanabi-releases/releases/download/v#{version}/Utanabi-#{version}-macos.zip"
  name "Utanabi"
  desc "Learn Japanese through song lyrics"
  homepage "https://utanabi.com"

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
