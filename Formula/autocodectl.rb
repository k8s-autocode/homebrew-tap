class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870212251",
          headers: ["Accept: application/octet-stream"]
      sha256 "d6bec46bb35a556555bbd2941f55a6be631631b7ed25807fcf606d0be570e31c"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870212259",
          headers: ["Accept: application/octet-stream"]
      sha256 "b8f85a8cb6e9134db50e6ed7fe6f2189e41039289c25f8a62b8b8fb6815dfa49"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870212281",
          headers: ["Accept: application/octet-stream"]
      sha256 "b43d026b48b61a99d1d5b4a32849a3804a85a8b7b437284a881558c6debea3ae"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/870212260",
          headers: ["Accept: application/octet-stream"]
      sha256 "fe9101b4e3f71aacd437c0580da73896c8b7bd6e222af72be2b316e2596b0a1d"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
