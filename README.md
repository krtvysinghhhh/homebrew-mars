# homebrew-mars

Homebrew tap for [Mars](https://github.com/krtvysinghhhh/Mars), a native
macOS application (Apple silicon, macOS 13+).

```sh
brew tap krtvysinghhhh/mars
brew install --cask krtvysinghhhh/mars/mars
```

Update later with:

```sh
brew update
brew upgrade --cask krtvysinghhhh/mars/mars
```

Uninstalling the cask removes only the app bundle. Your Mars vault,
conversations, models, backups and credentials are never deleted by the
cask. Builds are currently ad-hoc signed (see the GitHub release notes);
Gatekeeper may warn on first launch.
