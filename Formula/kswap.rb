class Kswap < Formula
  desc "Switch Kubernetes contexts in isolated shell sessions"
  homepage "https://github.com/optical4eye/kswap"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]
  revision 1

  on_macos do
    on_arm do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.1/kswap-v0.4.1-macos-aarch64.tar.gz"
      sha256 "4fe3ced87504974ed88d28b6c70b455916465beba290e464795ba3503b13e8aa"
    end

    on_intel do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.1/kswap-v0.4.1-macos-x86_64.tar.gz"
      sha256 "89f524a8d1b275fbc281a257bca6765f6ab320e350a6a522b7fab6266a474e84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.1/kswap-v0.4.1-linux-aarch64.tar.gz"
      sha256 "29203ccba7c2c4279525a09a42aa898de86476a7d756c2e0d048edf4403ee809"
    end

    on_intel do
      url "https://github.com/optical4eye/kswap/releases/download/v0.4.1/kswap-v0.4.1-linux-x86_64.tar.gz"
      sha256 "0cdd1a8b13972cb1ad4a2fdbdf157e118a12414ec2e6bcbee3f0bbaf8bf5a7e9"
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
