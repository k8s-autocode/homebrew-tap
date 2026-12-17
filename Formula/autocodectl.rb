class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893485440",
          headers: ["Accept: application/octet-stream"]
      sha256 "851a4df650cd14788e6b78729419d8f68d9bd5dd025a8729ba350b8cfbcfc586"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893485438",
          headers: ["Accept: application/octet-stream"]
      sha256 "91b3e2192d395462f3159d847cfb5905367a6c48d3de9b57904c3da99955f41d"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893485479",
          headers: ["Accept: application/octet-stream"]
      sha256 "2ff8d6593548c8c30a9a60993a1681616b5a87003b2f11b57c895dcdc21676a8"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/893485434",
          headers: ["Accept: application/octet-stream"]
      sha256 "d5afa7ddef680f9841ddd4cdf8fb7231e34b08b2172544ccaa516ea827dd5170"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
