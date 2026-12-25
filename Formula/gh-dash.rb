class GhDash < Formula
  desc "Rich terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/dlvhdr/gh-dash"
  url "https://github.com/dlvhdr/gh-dash/releases/download/v4.28.1/gh-dash_v4.28.1_darwin-amd64"
  sha256 "6c989d1e6a4d253f3d02c2e2e74d8232a2ac302f4a288e222dae2c32ad8099b8"
  license "MIT"

  def install
    bin.install "gh-dash_v4.28.1_darwin-amd64" => "gh-dash"
  end

  test do
    assert_predicate(prefix/"bin/gh-dash", :executable?)
  end
end
