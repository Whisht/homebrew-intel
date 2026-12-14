class Fzf < Formula
  desc "Command-line fuzzy finder written in Go"
  homepage "https://github.com/junegunn/fzf"
  url "https://github.com/junegunn/fzf/releases/download/v0.76.0/fzf-0.76.0-darwin_amd64.tar.gz"
  sha256 "bd9bda839b8c317845f3e1175cf061ec5c2ddf20a29211b3785a866538814bba"
  license "MIT"

  def install
    bin.install "fzf"
  end

  test do
    assert_predicate(prefix/"bin/fzf", :executable?)
  end
end
