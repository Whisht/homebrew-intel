class Starship < Formula
  desc "Cross-shell prompt for astronauts"
  homepage "https://github.com/starship/starship"
  url "https://github.com/starship/starship/releases/download/v1.28.1/starship-x86_64-apple-darwin.tar.gz"
  version "1.28.1"
  sha256 "d889ede64e6adfc030c3c096ba876f36ac2f9ccbf65e77a97541720ebb300f7e"
  license "ISC"

  def install
    bin.install "starship"
  end

  test do
    assert_predicate(prefix/"bin/starship", :executable?)
  end
end
