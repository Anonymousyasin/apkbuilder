# 🛠 apkbuilder

Build any open-source Android app from GitHub — right from your phone (Termux) or PC.
**No Android SDK needed on your device**: builds run on free GitHub Actions CI, and the
finished APK is downloaded back to you.

## Features

- 🔨 One command or an interactive menu — your choice
- 📱 **Termux compatible** — auto-detects Termux, saves APKs to shared Downloads,
  can auto-install `gh`/`git` via `pkg`
- ☁️ Builds run on GitHub Actions (free for public repos) — works on low-RAM phones
- 🧠 Battle-tested: handles NDK/JNI apps, broken gradle wrappers, AGP/Gradle
  version mismatches, transient API failures (retries built in)
- 🧹 Auto-cleans up the temporary build repo after each build

## Quick start (Termux)

```bash
pkg install gh git python
gh auth login          # follow the prompts
curl -LO https://raw.githubusercontent.com/<you>/apkbuilder/main/apkbuilder
chmod +x apkbuilder && mv apkbuilder $PREFIX/bin/
termux-setup-storage   # allow saving APKs to Downloads
apkbuilder             # launches the menu
```

## Quick start (Linux / macOS)

```bash
# needs: gh (https://cli.github.com), git, python3
gh auth login
sudo curl -Lo /usr/local/bin/apkbuilder https://raw.githubusercontent.com/<you>/apkbuilder/main/apkbuilder
sudo chmod +x /usr/local/bin/apkbuilder
apkbuilder                  # menu
apkbuilder TeamNewPipe/NewPipe   # one-shot build
```

## Menu options

| Option | What it does |
|---|---|
| 1. Build an APK | Paste any public Android repo URL → get installable APK(s) |
| 2. List APKs | Show everything you've built so far |
| 3. Login status | Check your GitHub authentication |
| 4. Settings/info | Output dir + how the tool works |

## How it works

1. Mirrors the target repo into a temporary **public** repo under your account
2. Adds a workflow that builds `assembleDebug` on GitHub's runners (with NDK r27c)
3. Waits for the build (~2–10 min), downloads the APK artifact
4. Deletes the temp repo (unless you ask it to keep it)

> ⚠️ Requires a GitHub account with a token that has `repo` + `workflow`
> scopes (default from `gh auth login`). Add `delete_repo` scope with
> `gh auth refresh -s delete_repo` if you want automatic temp-repo cleanup.

## Notes

- APKs are **debug-signed** — fine for personal installs.
- Private repos work too but consume Actions minutes.
- Some apps may fail to build if they need special secrets/keystores — the
  error message will link to the CI logs.
