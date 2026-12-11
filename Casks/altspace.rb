cask "altspace" do
  version "0.1.2"
  sha256 "e529b5bd5db1153cb2003d40c5a31f46284616c3ed1fa1f9b6c52dfede9e4223"

  url "https://github.com/BarretoDiego/altspace/releases/download/v#{version}/AltSpace-#{version}.dmg",
      verified: "github.com/BarretoDiego/altspace/"
  name "AltSpace"
  desc "Spaces overview, window switcher, Exposé, Snap and Launchpad"
  homepage "https://altspace.diegobarreto.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "AltSpace.app"

  zap trash: [
    "~/Library/Application Support/AltSpace",
    "~/Library/Logs/AltSpace",
    "~/Library/Preferences/app.altspace.AltSpace.plist",
  ]
end
