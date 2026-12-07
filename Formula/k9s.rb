class K9s < Formula
  desc "Kubernetes CLI To Manage Your Clusters In Style"
  homepage "https://github.com/derailed/k9s"
  url "https://github.com/derailed/k9s/releases/download/v0.60.0/k9s_Darwin_amd64.tar.gz"
  version "0.60.0"
  sha256 "2bce2cb1104d65a6d20ad96c336183b2d4f5f94664c751f5f95d946f650f4140"
  license "Apache-2.0"

  def install
    bin.install "k9s"
  end

  test do
    assert_predicate(prefix/"bin/k9s", :executable?)
  end
end
