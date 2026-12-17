class Holdhue < Formula
  desc "Read the color of anything you hold to your MacBook's screen, with the camera off"
  homepage "https://github.com/Rishikhesh/holdhue"
  url "https://github.com/Rishikhesh/holdhue/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "01c423772d6be416a5331eda3de1042cd49959cba340235416e3b5010fae5252"
  license "MIT"

  depends_on :macos

  def install
    system "swiftc", "-O", "-suppress-warnings", "holdhue.swift", "-o", "holdhue"
    bin.install "holdhue"
  end

  test do
    assert_predicate bin/"holdhue", :executable?
  end
end
