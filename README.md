# homebrew-kswap

Homebrew tap for [kswap](https://github.com/optical4eye/kswap), a terminal picker for Kubernetes contexts.

## Install

```sh
brew install optical4eye/kswap/kswap
```

The formula installs the prebuilt release binary for macOS or Linux on ARM64 or x86_64. Update it with `brew upgrade kswap`.

The formula also installs completions for Bash, Zsh, and Fish. Open a new shell and press Tab after `kswap ctx ` to complete a context name. If completions are missing, check your [Homebrew shell configuration](https://docs.brew.sh/Shell-Completion).

## Formula updates

The **Update Homebrew formula** workflow checks for a stable release every six hours. It downloads the four archives, computes their SHA-256 checksums, and commits any formula changes to the tap. You can also run it from the Actions tab with an optional release tag.
