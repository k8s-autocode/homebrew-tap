class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896780476",
          headers: ["Accept: application/octet-stream"]
      sha256 "4713da09e907b69aa2b3b75b62522c59326dd8ebf5656b0c28eca3c0e9b06523"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896780447",
          headers: ["Accept: application/octet-stream"]
      sha256 "65e226cf50bf0e66f86884e5708f1f8ee1aa1f387e8a835cccef557172a9eeea"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896780617",
          headers: ["Accept: application/octet-stream"]
      sha256 "b99cdb1d8046a627701649bffc8ee934ee6678a3f1bef00aa54787e99b20343e"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896780506",
          headers: ["Accept: application/octet-stream"]
      sha256 "9dcd79696e4b2202e5e0af32d33e6be97290f67eaeb23ac7e920c3d4128708d6"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
