class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875252213",
          headers: ["Accept: application/octet-stream"]
      sha256 "1ab75de42dd0ba2e32c541ea9cf036857f1882a97c5a396a68c7e3267d6bf98d"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875252214",
          headers: ["Accept: application/octet-stream"]
      sha256 "74ae8acf4b563df66984dd1a17557d66c8a1f00152c3bf3593b8a92cbb2c5068"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875252242",
          headers: ["Accept: application/octet-stream"]
      sha256 "4ce03c9851b170b7a3ef6ccf46db54628808dd3ea3d018880cf0522f5c293282"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875252212",
          headers: ["Accept: application/octet-stream"]
      sha256 "efbfbd13c9df1dc71a80fa3176f06507cb50042536faeb4fc2b9a5e88c5d46cb"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
