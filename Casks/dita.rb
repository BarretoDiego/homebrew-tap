cask "dita" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/dita/releases/latest/download/dita-macos.dmg"
  name "Dita Keyboard"
  desc "Voice dictation relay and mesh clipboard"
  homepage "https://selfsuite.diegobarreto.dev/apps/dita"

  livecheck do
    url "https://github.com/BarretoDiego/dita/releases"
    strategy :github_latest
  end

  app "Dita Keyboard.app"
end
