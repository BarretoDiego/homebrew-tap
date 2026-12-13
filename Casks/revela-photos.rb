cask "revela-photos" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/revela-photos/releases/latest/download/revela-photos-macos.dmg"
  name "Revela Photos"
  desc "Private self-hosted photo and video library"
  homepage "https://selfsuite.diegobarreto.dev/apps/revela-photos"

  livecheck do
    url "https://github.com/BarretoDiego/revela-photos/releases"
    strategy :github_latest
  end

  app "Revela Photos.app"
end
