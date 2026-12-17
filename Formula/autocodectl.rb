class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897419959",
          headers: ["Accept: application/octet-stream"]
      sha256 "708695d2c8722ee59c888187411fd7d17e445e111e99fe6d34e747f33553d36f"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897419970",
          headers: ["Accept: application/octet-stream"]
      sha256 "5f2259fc6a536b2318761e51580d8e54c90a9f7dd2615a8bb070abcf1c107eff"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897420030",
          headers: ["Accept: application/octet-stream"]
      sha256 "bc23c9309ac19d66fee2ee8c0dbd3dcd272797478b3c57425902cb545e3fbab3"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897419955",
          headers: ["Accept: application/octet-stream"]
      sha256 "9d224573fe0acc10a574e6068b7a83d8b7fc1c4be2098fc16b03cf5479534f10"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
