class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/867327468",
          headers: ["Accept: application/octet-stream"]
      sha256 "1781a69f4957c30024aa71f79854043e3e6d6cb889f508b03f371d1da4c13b71"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/867327467",
          headers: ["Accept: application/octet-stream"]
      sha256 "2215082ee0a15be5cab47ab922aa3812ba9c51ad8645ebb5eea61ad1d0ff73db"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/867327495",
          headers: ["Accept: application/octet-stream"]
      sha256 "226ed54b3f0856f7c0c6c968c4f973c1025e4206e5604e6c30b5cdb67f0dc8ea"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/867327463",
          headers: ["Accept: application/octet-stream"]
      sha256 "4640a8fd20e560a2f3f7147bd782d96d906ed0b83a8b261e34aec5f39b29a116"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
