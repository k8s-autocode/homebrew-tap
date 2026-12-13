class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/876037532",
          headers: ["Accept: application/octet-stream"]
      sha256 "642f9c8fd0d3b4319c4d3f22f5ed7740cb31185a7ae76638d038ebd6af1eb23a"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/876037525",
          headers: ["Accept: application/octet-stream"]
      sha256 "48ac9e3e17af0bc057888fe1ecd8741941f054db7d6c55e1c2fba07a1650e9ff"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/876037591",
          headers: ["Accept: application/octet-stream"]
      sha256 "f942f035ee35514b9c49a9a86d11396c1b4d8fba776f9e089559a7c3c0ae1cf0"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/876037528",
          headers: ["Accept: application/octet-stream"]
      sha256 "dfd610a3bc92332c6ab8397fd4376ad1d735163f8833806d6787a76c3d4ba77c"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
