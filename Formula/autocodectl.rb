class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893088135",
          headers: ["Accept: application/octet-stream"]
      sha256 "eaf83915e38a281cb98a978710eda2f719ba454d94a81225465d6b926515f6d9"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893088123",
          headers: ["Accept: application/octet-stream"]
      sha256 "effd1b6d6b141d195a3a51e87c64e572846414f49ed0062bac99c30427012ece"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893088175",
          headers: ["Accept: application/octet-stream"]
      sha256 "0ac21df899b9439e915cace30880853380b5ef2665970d4927cc3989a6f18c33"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893088126",
          headers: ["Accept: application/octet-stream"]
      sha256 "27c2c30e99ed85ed7f7fe1f2ca82b91527debe495877a453593c0c4b89fe0ce8"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
