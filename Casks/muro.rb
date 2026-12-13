cask "muro" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/muro/releases/latest/download/muro-macos.dmg"
  name "Muro"
  desc "Drawing, painting and graffiti studio with .muro sync"
  homepage "https://selfsuite.diegobarreto.dev/apps/muro"

  livecheck do
    url "https://github.com/BarretoDiego/muro/releases"
    strategy :github_latest
  end

  app "Muro.app"
end
