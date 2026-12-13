cask "lobby" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/lobby/releases/latest/download/lobby-macos.dmg"
  name "Lobby"
  desc "Central hub, single QR pairing (SSO) and Tailscale/Headscale discovery"
  homepage "https://selfsuite.diegobarreto.dev/apps/lobby"

  livecheck do
    url "https://github.com/BarretoDiego/lobby/releases"
    strategy :github_latest
  end

  app "Lobby.app"
end
