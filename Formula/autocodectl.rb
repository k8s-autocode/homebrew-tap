class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871482460",
          headers: ["Accept: application/octet-stream"]
      sha256 "3a2ba4703694d52c7f8b303a9507a65c23afe7d44fd725f6c80a165fbeb03cc0"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871482458",
          headers: ["Accept: application/octet-stream"]
      sha256 "575be8b0f62c65acd6733459d104eb62e978f3558bcda2ef62ee76fa28214ccd"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871482486",
          headers: ["Accept: application/octet-stream"]
      sha256 "4ccbe61d4ac8d42fa4d6a1f72d4d7a9452122a6c5d7d6d5553e11b6f5669c1ad"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/871482459",
          headers: ["Accept: application/octet-stream"]
      sha256 "7dda15a36fab7917472d55d4cfeb44386079df2fe710e4d9d0f7a8ddcf30df89"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
