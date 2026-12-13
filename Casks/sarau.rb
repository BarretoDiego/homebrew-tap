cask "sarau" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/sarau/releases/latest/download/sarau-macos.dmg"
  name "Sarau"
  desc "Rust audio engine for DJ decks, MPC pads and DAW studio"
  homepage "https://selfsuite.diegobarreto.dev/apps/sarau"

  livecheck do
    url "https://github.com/BarretoDiego/sarau/releases"
    strategy :github_latest
  end

  app "Sarau.app"
end
