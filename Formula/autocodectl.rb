class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.18.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892643456",
          headers: ["Accept: application/octet-stream"]
      sha256 "8969d2a70062e467b5516da4d4a5d21a375d4b5c72190d4c721900b28a0b096e"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892643457",
          headers: ["Accept: application/octet-stream"]
      sha256 "cfa43f60fbc686ba6f70d3136274c022529d8cd6f61b2b4cb5d4072e0c0470a4"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892643485",
          headers: ["Accept: application/octet-stream"]
      sha256 "55007c8cf87cb3e829a5ab9854746e88265d5a8ef30e817a17d3458cd35dcad1"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/892643455",
          headers: ["Accept: application/octet-stream"]
      sha256 "57117fd2a3bac346d96c37d7f489599de1d7249b93574fe8013d76f0f3c6532b"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
