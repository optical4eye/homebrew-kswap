#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
repo=optical4eye/kswap
tag=${1:-}
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT

if [[ -z "$tag" ]]; then
  status=$(curl --silent --show-error --retry 3 --write-out '%{http_code}' \
    --output "$tmp/release.json" "https://api.github.com/repos/$repo/releases/latest")
  case "$status" in
    200) tag=$(jq -er '.tag_name' "$tmp/release.json") ;;
    404) printf 'No published stable release found for %s.\n' "$repo"; exit 0 ;;
    *) printf 'GitHub release lookup failed with HTTP %s.\n' "$status" >&2; exit 1 ;;
  esac
fi

if [[ ! "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  printf 'Expected a stable release tag in vX.Y.Z format, got %s.\n' "$tag" >&2
  exit 1
fi

base="https://github.com/$repo/releases/download"
checksum() {
  local asset="kswap-$tag-$1.tar.gz"
  curl --fail --silent --show-error --location --retry 3 \
    --output "$tmp/$asset" "$base/$tag/$asset" || return
  shasum -a 256 "$tmp/$asset" | cut -d ' ' -f 1
}

macos_arm=$(checksum macos-aarch64)
macos_intel=$(checksum macos-x86_64)
linux_arm=$(checksum linux-aarch64)
linux_intel=$(checksum linux-x86_64)

# Existing 0.4.1 installations need an upgrade to receive completions.
revision=""
if [[ "$tag" == v0.4.1 ]]; then
  revision=$'\n  revision 1'
fi

cat > "$tmp/kswap.rb" <<FORMULA
class Kswap < Formula
  desc "Switch Kubernetes contexts in isolated shell sessions"
  homepage "https://github.com/$repo"
  version "${tag#v}"
  license any_of: ["MIT", "Apache-2.0"]${revision}

  on_macos do
    on_arm do
      url "$base/$tag/kswap-$tag-macos-aarch64.tar.gz"
      sha256 "$macos_arm"
    end

    on_intel do
      url "$base/$tag/kswap-$tag-macos-x86_64.tar.gz"
      sha256 "$macos_intel"
    end
  end

  on_linux do
    on_arm do
      url "$base/$tag/kswap-$tag-linux-aarch64.tar.gz"
      sha256 "$linux_arm"
    end

    on_intel do
      url "$base/$tag/kswap-$tag-linux-x86_64.tar.gz"
      sha256 "$linux_intel"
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
FORMULA

ruby -c "$tmp/kswap.rb"
mkdir -p Formula
mv -- "$tmp/kswap.rb" Formula/kswap.rb
