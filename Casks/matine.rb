cask "matine" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/matine/releases/latest/download/matine-macos.dmg"
  name "Matine"
  desc "Curated private cinema with HLS streaming and Watch Party"
  homepage "https://selfsuite.diegobarreto.dev/apps/matine"

  livecheck do
    url "https://github.com/BarretoDiego/matine/releases"
    strategy :github_latest
  end

  app "Matine.app"
end
