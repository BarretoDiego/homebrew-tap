cask "enxame" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/enxame/releases/latest/download/enxame-macos.dmg"
  name "Enxame"
  desc "Distributed torrent and download manager across mesh nodes"
  homepage "https://selfsuite.diegobarreto.dev/apps/enxame"

  livecheck do
    url "https://github.com/BarretoDiego/enxame/releases"
    strategy :github_latest
  end

  app "Enxame.app"
end
