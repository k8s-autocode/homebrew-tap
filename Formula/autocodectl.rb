class Autocodectl < Formula
  desc "List and attach to Autocode workspaces and tasks"
  homepage "https://github.com/k8s-autocode/k8s-autocode"
  version "1.21.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896063248",
          headers: ["Accept: application/octet-stream"]
      sha256 "f46a63d464989b4a65879c40c1a07edd97d19a174211cd423c79bee1ae3ba6c9"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896063237",
          headers: ["Accept: application/octet-stream"]
      sha256 "642e894f946ac57b2936027480278f0ccedbc2a285e9d0a583980b1fe233eab6"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896063305",
          headers: ["Accept: application/octet-stream"]
      sha256 "88c1739df1f411aef49c2cd57551a4422afee9013a821cb45d288fb1236523f8"
    end
    on_intel do
      url "https://api.github.com/repos/k8s-autocode/k8s-autocode/releases/assets/896063240",
          headers: ["Accept: application/octet-stream"]
      sha256 "39f037c7684945bae7d0e82210338726533f6f542948d78387ca0d0fbe764cfc"
    end
  end

  def install
    bin.install "autocodectl"
  end

  test do
    assert_equal "autocodectl v#{version}", shell_output("#{bin}/autocodectl --version").strip
  end
end
