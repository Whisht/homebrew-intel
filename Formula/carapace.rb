class Carapace < Formula
  desc "Multi-shell multi-command argument completer"
  homepage "https://carapace.sh"
  url "https://github.com/carapace-sh/carapace-bin/releases/download/v1.8.6/carapace-bin_1.8.6_darwin_amd64.tar.gz"
  version "1.8.6"
  sha256 "49d3891bf9f5384a3575df28194ea5bef4000c065c65aeebc3859e3e43e57092"
  license "MIT"

  def install
    bin.install "carapace"
  end

  test do
    assert_predicate(prefix/"bin/carapace", :executable?)
  end
end
