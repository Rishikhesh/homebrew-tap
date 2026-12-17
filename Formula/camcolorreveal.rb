class Camcolorreveal < Formula
  desc "Read the color of anything you hold to your MacBook's screen, with the camera off"
  homepage "https://github.com/Rishikhesh/camcolorreveal"
  url "https://github.com/Rishikhesh/camcolorreveal/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "ac6b87372f1cd15607a1dc63a70b166ba292eacb6ea93ce09f3ca5715c0c88c5"
  license "MIT"

  depends_on :macos

  def install
    system "swiftc", "-O", "-suppress-warnings", "camcolorreveal.swift", "-o", "camcolorreveal"
    bin.install "camcolorreveal"
  end

  test do
    assert_predicate bin/"camcolorreveal", :executable?
  end
end
