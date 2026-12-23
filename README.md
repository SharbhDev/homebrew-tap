# Sharbh Homebrew Tap

* **Author:** Sarvex Jatasra (`@sarvex`)
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

This repository hosts official Homebrew formulae and casks for [Sharbh](https://github.com/SharbhDev/sharbh).

## Install

Add the tap:

```sh
brew tap SharbhDev/tap
```

Install the CLI (stable channel):

```sh
brew install sharbh
```

Install the CLI (alpha channel):

```sh
brew install sharbh-alpha
```

Install the macOS Desktop app (stable channel):

```sh
brew install --cask sharbh
```

Install the macOS Desktop app (alpha channel):

```sh
brew install --cask sharbh-alpha
```

Install the Sharbh Nerd Font family:

```sh
brew install --cask font-sharbh-nerd-font
```

## Verify Releases

Each GitHub release includes `SHA256SUMS`, `SHA256SUMS.sig`, and GitHub build-provenance attestations.

Verify the checksum signature with OpenSSH and `.srx/allowed_signers` from `SharbhDev/sharbh`:

```sh
ssh-keygen -Y verify -f allowed_signers -I sarvex@sharbh -n file -s SHA256SUMS.sig < SHA256SUMS
```

## Unsigned macOS Bundles

Pre-GA macOS Desktop bundles do not carry an Apple Developer ID signature or notarization yet.

If macOS Gatekeeper blocks the first launch of `Sharbh.app`, remove the quarantine attribute after you verify `SHA256SUMS.sig`:

```sh
xattr -dr com.apple.quarantine /Applications/Sharbh.app
```

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
