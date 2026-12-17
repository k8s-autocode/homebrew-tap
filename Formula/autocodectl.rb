class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897749298",
          headers: ["Accept: application/octet-stream"]
      sha256 "89ddeb49a1d03e576ce9667df19beddb20685c834f41e376d040f49843d0ba50"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897749286",
          headers: ["Accept: application/octet-stream"]
      sha256 "2c1d759c9a3b49ea4f604889f025e6bb56e0a86bff6c76826b002c21bf046be3"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897749357",
          headers: ["Accept: application/octet-stream"]
      sha256 "09873c9e7c962a39be8d45218e179886f0010c9afe8315d41d1ef17edb2780ca"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897749293",
          headers: ["Accept: application/octet-stream"]
      sha256 "10818eb9b4871ba5c70e324223e417b23df5d1bd0d3ef790b03928aa26a80078"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
