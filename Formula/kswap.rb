class Kswap < Formula
  desc "Switch Kubernetes contexts in isolated shell sessions"
  homepage "https://github.com/optical4eye/kswap"
  version "0.4.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.2/kswap-v0.4.2-macos-aarch64.tar.gz"
      sha256 "1915e1ee37aa91d8ac2b12624ccd060df5ef10754705ac4da1dcc600d904e6f4"
    end

    on_intel do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.2/kswap-v0.4.2-macos-x86_64.tar.gz"
      sha256 "58105e753c9a32f5ed6e2a2d59041d5953a6ad9547d972149b0bf178dcc86a9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.2/kswap-v0.4.2-linux-aarch64.tar.gz"
      sha256 "88f7b8003f7f5b34457a79955423158470624bedb45d3c552171a592424d7c78"
    end

    on_intel do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.2/kswap-v0.4.2-linux-x86_64.tar.gz"
      sha256 "cacf45475235c3d8807d4413280250677fdf087f643303f2541fd71eede72e2d"
    end
  end

  livecheck do
    url :homepage
    strategy :github_latest
  end

  def install
    bin.install "kswap"
    generate_completions_from_executable(bin/"kswap", "completion")
    pkgshare.install "LICENSE", "LICENSE-APACHE"
  end

  test do
    assert_equal "kswap #{version}", shell_output("#{bin}/kswap --version").strip
  end
end
