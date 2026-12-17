class Holdhue < Formula
  desc "Read the color of anything you hold to your MacBook's screen, with the camera off"
  homepage "https://github.com/Rishikhesh/holdhue"
  url "https://github.com/Rishikhesh/holdhue/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "fb862be8cc6be994177c40f3efc5397ae0a73b0684ecfdbaae57ae7a19995ae9"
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
