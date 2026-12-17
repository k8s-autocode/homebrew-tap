class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896977945",
          headers: ["Accept: application/octet-stream"]
      sha256 "7c9eeaa3cbf38d4466d9c6abfa6b94edb352a803b47ad50c8cfdd57e0043bdf4"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896977946",
          headers: ["Accept: application/octet-stream"]
      sha256 "c6cfbd0d367658e421f66806ca29266a9343e44b4d57d98820af49b3fd2d0af6"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896978000",
          headers: ["Accept: application/octet-stream"]
      sha256 "848192b9cc7175efe210a6aafccdb5a9962d278c72b1de10d1728b43e82deee0"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896977949",
          headers: ["Accept: application/octet-stream"]
      sha256 "707e3e08eef1e1c3431d6868b06b640950ad3869042903ca9c3cb7e8aa897a69"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
