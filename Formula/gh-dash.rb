class GhDash < Formula
  desc "Rich terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/dlvhdr/gh-dash"
  url "https://github.com/dlvhdr/gh-dash/releases/download/v4.27.0/gh-dash_v4.27.0_darwin-amd64"
  version "4.27.0"
  sha256 "6e83ced6b4dc3f6f61a7c6ec4681d14b97e561c541901dacea89b7c0699d7591"
  license "MIT"

  def install
    bin.install "gh-dash_v4.27.0_darwin-amd64" => "gh-dash"
  end

  test do
    assert_predicate(prefix/"bin/gh-dash", :executable?)
  end
end
