class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875862510",
          headers: ["Accept: application/octet-stream"]
      sha256 "780f89b8560ddb48011e77682a6ad8398610073a51e5c1e37979317202140790"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875862504",
          headers: ["Accept: application/octet-stream"]
      sha256 "a309db886af0b1fd783fa0044df1bce17865c6d9e1ecf1a9031f5b890d509385"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875862547",
          headers: ["Accept: application/octet-stream"]
      sha256 "0103f999d06f44cc20c90ef22f168738e266acc6c77cbe4426dda000280ea9c9"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/875862503",
          headers: ["Accept: application/octet-stream"]
      sha256 "f50f2bd1b2a65962afd2053b472ad6c3f10a0f773d850dcd0b60266793759ed3"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
