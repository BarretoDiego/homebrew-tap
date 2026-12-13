cask "esteira" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/esteira/releases/latest/download/esteira-macos.dmg"
  name "Esteira"
  desc "Personal CI/CD over Tailscale git push HTTPS"
  homepage "https://selfsuite.diegobarreto.dev/apps/esteira"

  livecheck do
    url "https://github.com/BarretoDiego/esteira/releases"
    strategy :github_latest
  end

  app "Esteira.app"
end
