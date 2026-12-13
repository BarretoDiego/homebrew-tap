cask "lume-books" do
  version :latest
  sha256 :no_check

  url "https://github.com/BarretoDiego/lume-books/releases/latest/download/lume-books-macos.dmg"
  name "Lume Books"
  desc "Personal EPUB/PDF book and audiobook catalog"
  homepage "https://selfsuite.diegobarreto.dev/apps/lume-books"

  livecheck do
    url "https://github.com/BarretoDiego/lume-books/releases"
    strategy :github_latest
  end

  app "Lume Books.app"
end
