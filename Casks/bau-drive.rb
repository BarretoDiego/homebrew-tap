cask "bau-drive" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/bau-drive/releases/latest/download/bau-drive-macos.dmg"
  name "Bau Drive"
  desc "Private cloud drive and document archive with OCR"
  homepage "https://selfsuite.diegobarreto.dev/apps/bau-drive"

  livecheck do
    url "https://github.com/BarretoDiego/bau-drive/releases"
    strategy :github_latest
  end

  app "Bau Drive.app"
end
