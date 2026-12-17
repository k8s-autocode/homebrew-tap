class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.19.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893227908",
          headers: ["Accept: application/octet-stream"]
      sha256 "829b683738647516e45c794d6f4bd1cfd9c91bdeb75d05926b1dc19810bd1b2b"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893227919",
          headers: ["Accept: application/octet-stream"]
      sha256 "73ff8a3866968910765532fcad0d368c3e98194137d466a90bd91138f766c431"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893227970",
          headers: ["Accept: application/octet-stream"]
      sha256 "615abc974ff8f5630a22b83a04a518ab83958b4f90895ac5e845d05ee871e841"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893227917",
          headers: ["Accept: application/octet-stream"]
      sha256 "e38ec92643e508a6fd88dca96afef8b4f318a9d4e8d4dddd8399391f34cbf924"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
