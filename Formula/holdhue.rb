class Holdhue < Formula
  desc "Read the color of anything you hold to your MacBook's screen, with the camera off"
  homepage "https://github.com/Rishikhesh/holdhue"
  url "https://github.com/Rishikhesh/holdhue/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "3c1b24b63ccf5dc06254f68f88b1b13389a7c9009d25fb1832044694c2f5ff7e"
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
