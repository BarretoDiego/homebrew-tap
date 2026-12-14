cask "homelab-controller" do
  version "5.6.0"
  sha256 "a09f48d4e924c59a8bc36b09ccbb7dd523b169d74c125800dfbe160737b1f5c4"

  url "https://github.com/BarretoDiego/homelab-controller/releases/download/v#{version}/Home-Lab-#{version}.dmg"
  name "Home Lab"
  desc "Native macOS cockpit for Linux and macOS homelabs over SSH, RDP and Tailscale"
  homepage "https://selfsuite.diegobarreto.dev/apps/homelab-controller"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Home Lab.app"
end
