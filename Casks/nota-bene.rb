cask "nota-bene" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/nota-bene/releases/latest/download/nota-bene-macos.dmg"
  name "Nota Bene"
  desc "Local-first Markdown notes, tasks and Ollama Q&A"
  homepage "https://selfsuite.diegobarreto.dev/apps/nota-bene"

  livecheck do
    url "https://github.com/BarretoDiego/nota-bene/releases"
    strategy :github_latest
  end

  app "Nota Bene.app"
end
