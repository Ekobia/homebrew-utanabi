cask "utanabi" do
  version "0.1.104"
  sha256 "61c2f7c690bcfbc71d5549a015de4372a5110be6078151f122da0e4a8c2725a0"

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
