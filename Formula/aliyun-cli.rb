class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.6.4/aliyun-cli-macosx-3.6.4-amd64.tgz"
  sha256 "ca02afc903c5d71a1bb0f6975354a9a7d71ad94a4a992897598789f40be9169a"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
