class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870517211",
          headers: ["Accept: application/octet-stream"]
      sha256 "74e99ecd121aa8a815228464d033560e74f51dc97426d49740864d83971c0818"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870517212",
          headers: ["Accept: application/octet-stream"]
      sha256 "873f9674dbfad229b5fb3d9b5c0f64f631f93de5da8e55a8c9c5ecad93005ab1"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870517232",
          headers: ["Accept: application/octet-stream"]
      sha256 "3cc96c096fe84cf19e86b2e40ca1b11f88c15a5b98531574f986ffaab67ef758"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870517209",
          headers: ["Accept: application/octet-stream"]
      sha256 "ff156a5d666d69043d1ae4ab17ea7d80a8e767ee56a742a3b1b26f0a7c563277"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
