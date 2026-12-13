cask "vitrola" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/vitrola/releases/latest/download/vitrola-macos.dmg"
  name "Vitrola"
  desc "Lossless personal music streaming, podcasts and radio"
  homepage "https://selfsuite.diegobarreto.dev/apps/vitrola"

  livecheck do
    url "https://github.com/BarretoDiego/vitrola/releases"
    strategy :github_latest
  end

  app "Vitrola.app"
end
