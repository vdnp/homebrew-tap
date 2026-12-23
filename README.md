# vdnp/tap

Homebrew casks for [Project Manager (Proje Yöneticisi)](https://github.com/vdnp/proje-yoneticisi).

```bash
brew install --cask vdnp/tap/proje-yoneticisi
```

The app is not notarized by Apple, so macOS blocks it the first time you open it: dismiss the warning, then click **Open Anyway** under **System Settings → Privacy & Security**.

| | |
| --- | --- |
| Update | `brew upgrade --cask vdnp/tap/proje-yoneticisi` |
| Uninstall | `brew uninstall --cask proje-yoneticisi` |

Uninstalling keeps your projects. Adding `--zap` deletes them too.

The cask follows the app's releases by itself: [`update.yml`](.github/workflows/update.yml) checks once a day.
