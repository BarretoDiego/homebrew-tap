cask "engine-room" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/engine-room/releases/latest/download/engine-room-macos.dmg"
  name "Engine Room"
  desc "Mesh node telemetry, disk cleanup and Wake-on-LAN agent"
  homepage "https://selfsuite.diegobarreto.dev/apps/engine-room"

  livecheck do
    url "https://github.com/BarretoDiego/engine-room/releases"
    strategy :github_latest
  end

  app "Engine Room.app"
end
