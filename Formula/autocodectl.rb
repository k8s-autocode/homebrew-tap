class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892544324",
          headers: ["Accept: application/octet-stream"]
      sha256 "73ffe3e73c302cd7d901a4a2f7ca243710a549874239d9e754de4e3fa0ef7dba"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892544323",
          headers: ["Accept: application/octet-stream"]
      sha256 "7c4d2bddbbb8ee07f2b9fe12a214091a80a87d09bc83dae540d22fcfa75f2e95"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892544362",
          headers: ["Accept: application/octet-stream"]
      sha256 "e9c147d374474080391e8071b109d867b25785d6da930fb23a19f9d631d0caa9"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892544321",
          headers: ["Accept: application/octet-stream"]
      sha256 "471f7448cb93433916597eb65b79421fb2dd599ec30e027e33cb173713a2fdf6"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
