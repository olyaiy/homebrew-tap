# Homebrew tap for Bouncer

[Bouncer](https://github.com/olyaiy/bouncer) checks AI agent Skills locally on Apple Silicon macOS and x86-64 Linux with glibc. Install the native binary with Homebrew.

```sh
brew install olyaiy/tap/bouncer
bouncer --version
```

Run `bouncer scan --no-cache` for a one-time scan. To enable user-level agent hooks and a login watcher, run `bouncer init` and restart your agents. Review and trust the Bouncer commands in Codex's `/hooks`.

## Upgrades and removal

Run `brew upgrade olyaiy/tap/bouncer` and then `bouncer init` to refresh hooks and the watcher. Run `bouncer uninstall` before `brew uninstall olyaiy/tap/bouncer` to remove the integrations. Your Skills and backups stay in place.

## Verification

Bouncer's [release process](https://github.com/olyaiy/bouncer/blob/main/docs/testing.md#publishing-a-release) verifies the build attestations and publishes the archive checksums here. Homebrew checks the SHA-256 digest for your platform. You can also [verify the GitHub attestations directly](https://github.com/olyaiy/bouncer/blob/main/docs/install.md#download-and-verify).
