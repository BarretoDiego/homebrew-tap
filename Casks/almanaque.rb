cask "almanaque" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/almanaque/releases/latest/download/almanaque-macos.dmg"
  name "Almanaque"
  desc "Private CalDAV/CardDAV calendar and contacts server"
  homepage "https://selfsuite.diegobarreto.dev/apps/almanaque"

  livecheck do
    url "https://github.com/BarretoDiego/almanaque/releases"
    strategy :github_latest
  end

  app "Almanaque.app"
end
