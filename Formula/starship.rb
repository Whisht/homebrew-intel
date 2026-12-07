class Starship < Formula
  desc "Cross-shell prompt for astronauts"
  homepage "https://github.com/starship/starship"
  url "https://github.com/starship/starship/releases/download/v1.28.0/starship-x86_64-apple-darwin.tar.gz"
  version "1.28.0"
  sha256 "bd4eca9c15938f848002e8c87b33d5a6eb15d4126e20049482bbd1186623a55c"
  license "ISC"

  def install
    bin.install "starship"
  end

  test do
    assert_predicate(prefix/"bin/starship", :executable?)
  end
end
