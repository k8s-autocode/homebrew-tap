class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/895921406",
          headers: ["Accept: application/octet-stream"]
      sha256 "b348c4230c19140bbfa1a7e32563f7a75b86c5436309a9f082382a45be5e9f0d"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/895921411",
          headers: ["Accept: application/octet-stream"]
      sha256 "63b98f7559855064a6ccd068cc505c3f2ed04f55f8e036a09348c179ce8422d1"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/895921468",
          headers: ["Accept: application/octet-stream"]
      sha256 "7564e21fb10700de131c1ac1f79b55bf33b87978c069d97118d1569511082c2c"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/895921405",
          headers: ["Accept: application/octet-stream"]
      sha256 "1f0efba337aae4d67869a0b494a2eec7894c0d05a9e0e4714f4efa2f10225a72"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
