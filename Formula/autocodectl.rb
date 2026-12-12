class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870822973",
          headers: ["Accept: application/octet-stream"]
      sha256 "7f3ca76cbaeeff256a9599bc9693d8055c22dee7c2dc6bb66d90ef3890805a34"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870822977",
          headers: ["Accept: application/octet-stream"]
      sha256 "83701dd57920dbd61b51a6221a89d7943ffa077d57acbd706c5d37a3a13d976b"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870823072",
          headers: ["Accept: application/octet-stream"]
      sha256 "46fe573f85457476356582b9bc6bedd7b0ca15083efcfd7b8e23441e28e88882"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870822975",
          headers: ["Accept: application/octet-stream"]
      sha256 "ae427bef1d90064cc07c63726c41d2f1b5fbade700ec7a1e1ec68ca9e3c7bde0"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
