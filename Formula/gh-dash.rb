class GhDash < Formula
  desc "Rich terminal UI for GitHub pull requests and issues"
  homepage "https://github.com/dlvhdr/gh-dash"
  url "https://github.com/dlvhdr/gh-dash/releases/download/v4.28.0/gh-dash_v4.28.0_darwin-amd64"
  sha256 "1c4f23dfdab01323a1b28dd6d889b390a1b303f9a7b7c9dffa8d2ba9fe4c8687"
  license "MIT"

  def install
    bin.install "gh-dash_v4.28.0_darwin-amd64" => "gh-dash"
  end

  test do
    assert_predicate(prefix/"bin/gh-dash", :executable?)
  end
end
