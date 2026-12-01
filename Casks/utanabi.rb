cask "utanabi" do
  version "0.1.10"
  sha256 "219f16ba287ca4aef8949eecfc4fccff6c4410b5550d0880d79fbc5886294ba9"

  url "https://github.com/JasonPKnoll/utanabi/releases/download/v#{version}/Utanabi-#{version}-macos.zip"
  name "Utanabi"
  desc "Learn Japanese through song lyrics"
  homepage "https://github.com/JasonPKnoll/utanabi"

  depends_on macos: ">= :monterey"
  # The app updates itself (Settings, then Updates), so brew upgrade leaves it be unless asked with --greedy.
  auto_updates true

  app "Utanabi.app"

  zap trash: [
    "~/Library/Application Support/Utanabi",
    "~/Library/Logs/Utanabi",
  ]

  caveats <<~TEXT
    Utanabi isn't notarized by Apple yet. If macOS won't open it the first time, open
    System Settings, then Privacy & Security, and choose Open Anyway for Utanabi.
  TEXT
end
