class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871091401",
          headers: ["Accept: application/octet-stream"]
      sha256 "96e2047b7f7080002e0c1fd8ad955e6d8f2c3e2593fc3b10a9c5427e7d17c370"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871091403",
          headers: ["Accept: application/octet-stream"]
      sha256 "65e84d2b89ec5b4629908722eaa9dde8871a4d2f3ea76304684411edfcd39ab9"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871091450",
          headers: ["Accept: application/octet-stream"]
      sha256 "d3293127f06d763600a7972c09bcf390f79d338fab83d75b4664984559d9930e"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871091408",
          headers: ["Accept: application/octet-stream"]
      sha256 "c8663bee5fe6ed61ebf00adf8e7641ce5854437cdab4933d453b2dc13db3bd5d"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
