class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875776360",
          headers: ["Accept: application/octet-stream"]
      sha256 "f38a8cf8045a8fa022f52d6ae7f5bc275c3cfff9284b362723cbfdf4b2c5c879"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875776359",
          headers: ["Accept: application/octet-stream"]
      sha256 "d23319102188930e26bc824bbf37d1b80ff38f1b0061161b0131d34667749ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875776389",
          headers: ["Accept: application/octet-stream"]
      sha256 "f3a39af2670a8cf733ed5ad9eb89dc74e6480e37dbf9436553f47a7b9b04531a"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875776366",
          headers: ["Accept: application/octet-stream"]
      sha256 "20a86d4632b6471068325e9003020e0301f078676086bfb07d80a49b6f613372"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
