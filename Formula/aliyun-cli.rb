class AliyunCli < Formula
  desc "Universal Command-Line Interface for Alibaba Cloud"
  homepage "https://github.com/aliyun/aliyun-cli"
  url "https://github.com/aliyun/aliyun-cli/releases/download/v3.6.8/aliyun-cli-macosx-3.6.8-amd64.tgz"
  sha256 "bba17c79751cd044f84315d35e38982cdf55a101bf08be6646eedc07c7da92db"
  license "Apache-2.0"

  def install
    bin.install "aliyun"
  end

  test do
    assert_predicate(prefix/"bin/aliyun", :executable?)
  end
end
