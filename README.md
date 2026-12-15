# waydeck-aur

AUR packaging and automated publishing repository for [**waydeck**](https://github.com/waydeck-dev/waydeck).

## Packages

| Package | Description |
| --- | --- |
| `waydeck-git` | Builds the latest `main` branch from `waydeck-dev/waydeck` |
| `waydeck` | Stable release package template (for tagged `vX.Y.Z` releases) |

## Install (Arch Linux)

```bash
yay -S waydeck-git
# or
paru -S waydeck-git
```

## Setup Automated AUR Publishing

Add the following secrets in **Settings → Secrets and variables → Actions**:

| Secret | Description |
| --- | --- |
| `AUR_SSH_PRIVATE_KEY` | SSH private key registered on your AUR account (`https://aur.archlinux.org/account/`) |
| `AUR_GIT_NAME` *(optional)* | Git commit author name (default: `waydeck-bot`) |
| `AUR_GIT_EMAIL` *(optional)* | Git commit author email (default: `noreply@github.com`) |

Then either push changes to `waydeck-git/PKGBUILD` / `waydeck/PKGBUILD`, or trigger **Actions → Publish AUR** manually.

## Manual Local Publish

```bash
./scripts/push-aur.sh waydeck-git
```
