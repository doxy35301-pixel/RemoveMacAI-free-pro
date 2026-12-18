<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screens/overview-dark.webp">
    <img src="docs/screens/app-light.webp" alt="The RemoveMacAI app" width="840">
  </picture>
</p>

<p align="center">
  <a href="https://trendshift.io/repositories/275773?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-275773" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/omlahore/omlahore/main/profile/trendshift-daily.svg" alt="omlahore%2FRemoveMacAI | Trendshift" width="250" height="55"/></a> <a href="https://trendshift.io/repositories/275773?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-275773" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/omlahore/omlahore/main/profile/trendshift-weekly.svg" alt="omlahore%2FRemoveMacAI | Trendshift" width="250" height="55"/></a>
</p>

# RemoveMacAI

English | [简体中文](README.zh-CN.md)

> **Fork note:** This is an unofficial fork of [omlahore/RemoveMacAI](https://github.com/omlahore/RemoveMacAI) (MIT). In this fork the Pro features are unlocked without a license key or subscription. Prebuilt app bundles are attached to the [latest release](https://github.com/doxy35301-pixel/RemoveMacAI-free-pro/releases/latest), or you can [build from source](#build-from-source-this-fork). If you want the official app and want to support the original author, use the upstream repository.

Turn off Apple Intelligence and delete its models. The app starts with just that. If you want to debloat further, it can also stop the analytics and ads, quiet the pop-ups, switch off other apps' background updaters and get disk space back. You see every change before it happens, and every change can be undone.

<p align="center">
  <b>Pro is unlocked in this fork.</b> No key or subscription is needed. <a href="#download-the-app-this-fork">Download the latest app</a> or <a href="#build-from-source-this-fork">build from source</a>.
</p>

Built on [pared](https://github.com/4evy/pared) by 4evy, who did the hard work first: mapping Apple's asset service, the model sets and the settings keys the Apple Intelligence part relies on.

[The Verge](https://www.theverge.com/ai-artificial-intelligence/1004672/mac-delete-apple-intelligence-ai-tool), [Ars Technica](https://arstechnica.com/apple/2026/10/command-line-tool-quickly-removes-apple-intelligence-from-macos-27/), [The Register](https://www.theregister.com/ai-and-ml/2026/10/05/get-rid-of-apples-ai-bloatware-and-reclaim-12-gb-of-storage-with-this-open-source-tool/5301213), [MacRumors](https://www.macrumors.com/2026/10/05/apple-intelligence-removal-tool-frees-mac-storage/), [AppleInsider](https://appleinsider.com/articles/26/10/05/dumb-down-your-mac-save-12gb-by-removing-apple-intelligence) and [Help Net Security](https://www.helpnetsecurity.com/2026/10/05/removemacai-turn-off-apple-intelligence/) have written about RemoveMacAI, and [Daring Fireball](https://daringfireball.net/linked/2026/10/06/cli-tool-removes-apple-intelligence-from-macos-27) linked to it.

RemoveMacAI is free and open source, made by Om Lahore. If it helped you, you can [sponsor the upstream project on GitHub](https://github.com/sponsors/omlahore).

## RemoveMacAI Pro

Everything above stays free. Pro is for keeping a Mac the way you set it up:

- After a macOS update, it puts back the settings the update reset, and tells you when the profile needs approving again because the update added Apple Intelligence features.
- Every Sunday, it moves files that rebuild themselves to the Trash: Xcode build data and device support, iPhone and iPad updates, and old macOS installers. It only touches files you own, so it never asks for your password, and nothing is deleted until you empty the Trash.

**In this fork Pro is unlocked by default.** `Pro.unlockedForAll` in `Sources/removemacai/Pro.swift` is `true`, so no license key, Polar checkout or subscription is needed. The Pro page in the app shows the toggles directly, and the command line works without activation:

```
removemacai pro status
removemacai pro watch on
removemacai pro clean on
```

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screens/pro-dark.webp">
    <img src="docs/screens/pro-light.webp" alt="RemoveMacAI Pro unlocked in this fork without a license key" width="840">
  </picture>
</p>

The upstream app still sells Pro; if you want to support the original author, see the [upstream repository](https://github.com/omlahore/RemoveMacAI). The license-key, Polar checkout and purchase UI have been removed from this fork.

## Install

### Homebrew (this fork)

```sh
brew tap doxy35301-pixel/tap
brew install --cask remove-macai
```

The cask installs the app into Applications and links the bundled command line tool as `removemacai`. On Homebrew 7 or later, if Homebrew refuses to load the tap, run `brew trust --cask doxy35301-pixel/tap/remove-macai` first. If the upstream CLI formula `omlahore/tap/removemacai` is installed, run `brew uninstall removemacai` before installing this cask so both taps don't link the same command.

### Download the app (this fork)

Prebuilt app bundles are on the [Releases](https://github.com/doxy35301-pixel/RemoveMacAI-free-pro/releases/latest) page. They are arm64 only and ad-hoc signed. Download the zip, then move the app into Applications:

```sh
unzip RemoveMacAI-*-arm64.zip
ditto RemoveMacAI.app /Applications/RemoveMacAI.app
open /Applications/RemoveMacAI.app
```

### Build from source (this fork)

Clone the repository and build the app:

```sh
git clone https://github.com/doxy35301-pixel/RemoveMacAI-free-pro.git
cd RemoveMacAI-free-pro
tools/build-app.sh
ditto .build/RemoveMacAI.app /Applications/RemoveMacAI.app
open /Applications/RemoveMacAI.app
```

`tools/build-app.sh` runs `swift build -c release --arch arm64`, builds the icon and Info.plist, and ad-hoc signs the bundle. It builds with the Command Line Tools alone: `Sources/removemacai/StateShim.swift` provides a `LocalState` property wrapper so the app doesn't need the `SwiftUIMacros` compiler plugin that only ships with full Xcode.

The app is ad-hoc signed and not notarized. If macOS refuses to open it the first time, open System Settings > Privacy & Security, scroll down and click Open Anyway. For the personal knowledge graph check, grant Full Disk Access in System Settings > Privacy & Security > Full Disk Access; after replacing or rebuilding the app, toggle it off and on again because the ad-hoc signature changes.

### The command line

The app bundle contains the same binary as the command line tool:

```sh
/Applications/RemoveMacAI.app/Contents/MacOS/RemoveMacAI pro status
```

For development, `swift build` puts the binary at `.build/debug/removemacai`. This fork's tap installs the app cask and links the bundled CLI as `removemacai`; the upstream tap `omlahore/tap` installs the unpatched upstream CLI.

## What it does

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screens/privacy-dark.webp">
    <img src="docs/screens/settings-light.webp" alt="Privacy settings in RemoveMacAI" width="840">
  </picture>
</p>

The app opens on Apple Intelligence alone. **Show More Tools** in the sidebar brings in the rest.

| Section | What you can turn off or change |
|---|---|
| Apple Intelligence | Siri, Writing Tools, Genmoji, Image Playground, ChatGPT, summaries in Mail, Messages, Safari, Notes and notifications, inline predictions, Spatial Photos, Photos Clean Up, Xcode predictive completion. The models are deleted and blocked from downloading again. Keep any feature you use. |
| Privacy | Mac Analytics, personalized ads, Improve Siri and Dictation, Improve Search, Spotlight internet results, Look Up suggestions, Safari search suggestions, Game Center, the personal knowledge graph |
| Annoyances | Clicking the wallpaper hiding every window, desktop widgets, the media keys, all Music launches (including AirPods; opt-in), iPhone Mirroring |
| Apple apps | Apple Music in the Music app, the Book Store, unused Apple apps in the Dock |
| Finder | File extensions, hidden files, the path and status bars, folders first, searching the current folder, the extension warning, `.DS_Store` files on network drives, emptying the Trash after 30 days, saving to your Mac instead of iCloud, the Library folder |
| Dock and windows | Recent apps, the auto-hide delay, bouncing icons, minimizing into the app icon, window animations, gaps between tiled windows, screenshot shadows |
| Typing | Autocorrect, smart quotes and dashes, the double-space period, automatic capitals, the accent menu on held keys |
| Background items | Updaters and helpers other apps install, such as Google's updater, shown with what they run and switched off one by one |
| Storage | Old macOS installers, aerial wallpaper videos, iPhone and iPad update files, Xcode build data and device support, unavailable simulators, app caches, Time Machine local snapshots, and Apple's optional apps (GarageBand and its sound library, iMovie, Keynote, Numbers, Pages) |

Two presets get you started. **Recommended** turns Apple Intelligence, analytics and ads off and removes the pop-ups, and leaves alone anything you rely on. **Maximum privacy** adds Game Center and Safari's search suggestions. Both add to what is already applied, and nothing changes until you review it.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screens/review-dark.webp">
    <img src="docs/screens/changes-light.webp" alt="Reviewing changes before they are applied" width="600">
  </picture>
</p>

## Command line

| Command | Description |
|---|---|
| `removemacai` | Show the state of Apple Intelligence, then turn it off |
| `removemacai status` | Show each Apple Intelligence feature and the size of its models |
| `removemacai off --keep <features>` | Turn Apple Intelligence off but leave the listed features on |
| `removemacai on` | Turn Apple Intelligence back on and keep the other changes |
| `removemacai tweaks` | List every tweak and whether it is applied (`--json` for scripts) |
| `removemacai apply <tweaks>` | Apply tweaks by name |
| `removemacai apply --preset recommended` | Apply a preset, Apple Intelligence off included |
| `removemacai undo <tweaks>` | Undo tweaks by name |
| `removemacai background` | List other apps' background items; `off` or `on` with their labels |
| `removemacai clean` | Show the space you can get back; name items to move them to the Trash |
| `removemacai export <file>` | Write the configuration profile for an MDM |
| `removemacai export <file> --for iphone\|ipad` | Write an iPhone or iPad profile |
| `removemacai revert` | Undo everything RemoveMacAI changed |
| `removemacai app` | Open the app |

`apply`, `undo`, `background` and `clean` show the change first and ask. `--dry-run` shows it and stops, and `--yes` skips the question.

Tab completion for zsh, bash and fish is in [completions](completions). Each script says where it goes.

<p align="center">
  <img src="docs/terminal.gif" alt="RemoveMacAI in Terminal: Pro is on and Apple Intelligence is off" width="840">
</p>

<p align="center"><a href="docs/demo.mp4">Demo video</a></p>

## For Mac admins

`removemacai export` writes the same configuration profile the app installs, so you can deploy it with Jamf, Kandji, Intune or any other MDM:

```sh
removemacai export RemoveMacAI.mobileconfig --preset recommended
removemacai export AI-off.mobileconfig --keep writing-tools
removemacai export Privacy.mobileconfig --no-ai analytics personalized-ads spotlight-web
```

It holds the Apple Intelligence restrictions, the download block for removed models and the locked tweaks. Per-user tweaks such as Finder and Dock settings aren't in the profile; `removemacai apply` sets those on each Mac. `removemacai tweaks --json` reports the state of every tweak for compliance scripts.

## iPhone and iPad

`export --for iphone` or `export --for ipad` writes a profile for that device:

```sh
removemacai export Phone.mobileconfig --for iphone
removemacai export Pad.mobileconfig --for ipad
```

An unsupervised phone only honors the Siri and ChatGPT switches.

## How it works

- **Locked settings** (Apple Intelligence and the tweaks marked with a lock) go in one configuration profile that you approve in System Settings, because macOS requires that. Removing the profile undoes all of them.
- **Other settings** are written the way `defaults write` writes them. RemoveMacAI first records each setting's previous value in `~/Library/Application Support/RemoveMacAI/journal.json`, and undo puts back exactly that value.
- **Models** are removed through Apple's asset service, and the profile points their downloads at a folder that doesn't exist on Apple's own download server, so macOS can't fetch them again.
- **Storage** cleanup moves files to the Trash, so they aren't gone until you empty it. Unavailable simulators and Time Machine local snapshots are deleted right away by `simctl` and `tmutil`.

System Integrity Protection stays on, nothing under `/System` is modified, and RemoveMacAI collects no data. It makes no network requests, except to GitHub when you choose Check for Updates… or turn on the weekly check in the app. Polar is never contacted: Pro is unlocked in this fork and the license-key code has been removed.

## What it doesn't do

- **Delete Apple's built-in apps.** They live on the sealed system volume. Removing them needs System Integrity Protection off, and a failed attempt can leave the Mac unable to start. RemoveMacAI quiets them instead and removes the optional apps that Apple lets you delete.
- **Mass-disable Apple's background services.** With System Integrity Protection on, macOS refuses to unload most of them, and many start again whenever an app asks for them. RemoveMacAI switches off the one that unloads cleanly (the media keys) and other apps' background items.

## FAQ

**Does dictation still work?**
Yes. Dictation is a separate setting, and its speech models are not removed.

**Where do I use Photos Clean Up after keeping it enabled?**
Open a photo in Photos, choose **Edit**, then **Tools > Clean Up**. Photos Clean Up is not a separate switch in System Settings.

**Do macOS updates undo the changes?**
The profile persists across updates. If an update resets one of the other settings, RemoveMacAI shows it as not applied and you can apply it again.

**A macOS update stops partway through its download.**
A profile made by RemoveMacAI 1.3.3 or earlier can cause this: macOS keeps retrying the Apple Intelligence models it blocks for about 2 hours with the Mac awake, then installs the update ([#109](https://github.com/omlahore/RemoveMacAI/issues/109)). To avoid the wait, get the latest version, run `removemacai off` and approve the new profile at least 3 hours before you update macOS. If you keep some features on, add the same `--keep` as before. A download that already started keeps retrying the old address until it times out, even after a restart.

**Storage settings still lists Apple Intelligence after the models were deleted.**
Apple's asset service releases the models right away, but macOS deletes the files on its own schedule. Until then, System Settings > General > Storage keeps counting them under Apple Intelligence.

**Spotlight lost its new look, clipboard history or conversions.**
Reports so far point at two settings. In macOS 27 the Spotlight window runs as a process named Siri, so turning Siri off can change it: run `removemacai off --keep siri` and restart to check. Keeping Siri also keeps the foundation models, about 13 GB. If only web results and conversions are missing, try `removemacai undo spotlight-web`, which Recommended includes.

**Why is a process named Siri still running?**
In macOS 27 the Spotlight window runs as a process named Siri. Some system services also stay loaded; they are protected by System Integrity Protection.

**What stops working when Apple Intelligence is off?**
The features listed above, apps that use Apple's on-device models (the Foundation Models framework and the Use Model action in Shortcuts), Visual Intelligence and natural-language editing in Calendar.

## Requirements

Apple silicon.

| macOS | Status |
|---|---|
| 27 | Supported. This fork's release was built and tested on 27.3. |
| 26 | Runs since upstream 1.1.0. Most upstream testing has been on 27. |
| 15.1 and later (Sequoia) | In testing upstream. Spatial Photos isn't on 15, so it's left out there. |
| 15.0 and earlier | Not supported, Apple Intelligence starts in 15.1 |

## Uninstall

Run `removemacai revert` or click Undo Everything in the app, then delete the app. If you installed it with Homebrew, run `brew uninstall --cask remove-macai` instead (add `--zap` to remove the app's saved data too).

## Acknowledgements

The Apple Intelligence part of RemoveMacAI is built on [pared](https://github.com/4evy/pared), a complete working tool by 4evy that first mapped the asset service, the model sets and several of the settings keys. Its license is in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Upstream contributors

Thanks to everyone who has sent fixes, features, bug reports and testing.

<a href="https://github.com/omlahore/RemoveMacAI/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=omlahore/RemoveMacAI" alt="Contributors" />
</a>

Made with [contrib.rocks](https://contrib.rocks).

## Upstream star history

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/omlahore/RemoveMacAI/stars/stars-dark.svg" />
  <img alt="RemoveMacAI GitHub stars over time" src="https://raw.githubusercontent.com/omlahore/RemoveMacAI/stars/stars-light.svg" />
</picture>

## Support

RemoveMacAI is maintained upstream by Om Lahore. If the upstream project is useful to you, you can [sponsor its author on GitHub](https://github.com/sponsors/omlahore). This fork has no separate sponsorship.

## Original author

RemoveMacAI was created by [Om Lahore](https://omlahore.github.io), who is available for work, both full-time roles and freelance projects like macOS apps, Claude Code setup for teams, and AWS and CI/CD. You can reach him at omlahorey@gmail.com or on [LinkedIn](https://linkedin.com/in/om-lahorey).

## License

[MIT](LICENSE)
