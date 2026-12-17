class Rclone < Formula
  desc "Rsync for cloud storage"
  homepage "https://rclone.org/"
  url "https://github.com/rclone/rclone/releases/download/v1.76.1/rclone-v1.76.1-osx-amd64.zip"
  sha256 "e87e6578a46f1f4fc6c47f06cc998b738c6ef4499ead8409f1a85fef63386213"
  license "MIT"

  def install
    bin.install "rclone"
    man1.install "rclone.1" if File.exist?("rclone.1")
  end

  test do
    assert_predicate(prefix/"bin/rclone", :executable?)
  end
end
