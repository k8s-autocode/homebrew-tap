class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897217566",
          headers: ["Accept: application/octet-stream"]
      sha256 "b6137ffff32d88ec93a6d463bc87e814f183d2fddd6cc2339386f7411482c2f7"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897217574",
          headers: ["Accept: application/octet-stream"]
      sha256 "9691f43a6ea77b2a6620e47a02a60568ef6afc50a970d523ef1fec7908d37708"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897217640",
          headers: ["Accept: application/octet-stream"]
      sha256 "06dbdbb950dd0a1921a8dacb661ab1ff1d40e8a7a3aa264cb9bfc5a6ee4b41a9"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/897217570",
          headers: ["Accept: application/octet-stream"]
      sha256 "96536f6ab34da639ff5ea6971ee91bd3b01661186f4ac4a41beaa394a3e10dc1"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
