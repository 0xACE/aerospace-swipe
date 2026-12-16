class AerospaceSwipe < Formula
  desc "Touchpad swipe gestures for AeroSpace window manager"
  homepage "https://github.com/0xACE/aerospace-swipe"
  url "https://github.com/0xACE/aerospace-swipe/archive/7e06fe41e0deff786a643bf4d56963104c459c12.tar.gz"
  version "unstable-2026-09-16"
  # To get this hash run:
  # curl -sL https://github.com/0xACE/aerospace-swipe/archive/7e06fe41e0deff786a643bf4d56963104c459c12.tar.gz | shasum -a 256
  sha256 "cfdfaa617e698962ef4a4d24d3060437719d2d26ed340225b62f6eb47fe1437f"

  def install
    inreplace "src/haptic.c", "kIOMainPortDefault", "kIOMasterPortDefault"
    system "make", "all"
    system "/usr/bin/codesign", "--entitlements", "accessibility.entitlements", "--sign", "-", "swipe"
    bin.install "swipe" => "aerospace-swipe"
  end
end
