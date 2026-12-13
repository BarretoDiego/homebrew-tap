cask "folio" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/folio/releases/latest/download/folio-macos.dmg"
  name "Folio"
  desc "Read-it-later, RSS/Atom feeds and offline videos"
  homepage "https://selfsuite.diegobarreto.dev/apps/folio"

  livecheck do
    url "https://github.com/BarretoDiego/folio/releases"
    strategy :github_latest
  end

  app "Folio.app"
end
