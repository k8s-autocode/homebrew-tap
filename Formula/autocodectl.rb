class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/869780992",
          headers: ["Accept: application/octet-stream"]
      sha256 "fb9c3463904662bca213ed29d2481211c8431b5c1d5cc699fc9068699d8ab3ee"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/869781002",
          headers: ["Accept: application/octet-stream"]
      sha256 "802bcde210a5c8f2279fb126decef5d0288659257b34d6117610a244e940efcf"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/869781064",
          headers: ["Accept: application/octet-stream"]
      sha256 "f773f36718fca9f72a3dc8a978b6d03386bdfe9a238a1e1877cb12109f0f9180"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/869780994",
          headers: ["Accept: application/octet-stream"]
      sha256 "325db9dc3c125a07595a17b84e35e6cc465f34af12e6fe5c44ce53d347be9c64"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
