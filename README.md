# LarpCode for Termux (Android)

[![GitHub](https://img.shields.io/badge/GitHub-yuurhakids--blip/larpcode--termux-blue?logo=github)](https://github.com/yuurhakids-blip/larpcode-termux)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Run **LarpCode** (OpenCode fork) natively di **Termux** — tanpa proot, tanpa Ubuntu, tanpa glibc.  
Run **LarpCode** (OpenCode fork) natively on **Termux** — no proot, no Ubuntu, no glibc required.

---

## 📦 Apa yang ada di repo ini / What's in this repo

| File | Fungsi / Function |
|------|-------------------|
| `lib/libopentui.so` | Native renderer OpenTUI untuk Android aarch64 (bionic) / OpenTUI native renderer for Android aarch64 (bionic) |
| `scripts/install-termux.sh` | One-line installer untuk Termux / One-line installer for Termux |
| `scripts/wrapper-larpcode.sh` | Wrapper `larpcode` otomatis / Automatic `larpcode` wrapper |
| `patches/build.ts.android.patch` | Patch build script untuk target Android / Patch build script for Android target |
| `patches/package.json.android.patch` | Patch package.json (tambah platform android) / Patch package.json (add android platform) |
| `README.md` | Tutorial ini / This tutorial |

---

## 🚀 Instalasi cepat (one-liner) / Quick install (one-liner)

```bash
curl -fsSL https://raw.githubusercontent.com/yuurhakids-blip/larpcode-termux/main/scripts/install-termux.sh | sh
```

---

## 🛠 Instalasi manual (langkah demi langkah) / Manual installation (step by step)

### 1. Install dependensi Termux / Install Termux dependencies

```bash
pkg update -y
pkg install -y bun git zig clang make python3
```

### 2. Clone repo ini / Clone this repo

```bash
cd ~
git clone https://github.com/yuurhakids-blip/larpcode-termux.git larpcode-termux
cd larpcode-termux
```

### 3. Install dependensi Node/Bun / Install Node/Bun dependencies

```bash
bun install
```

### 4. Build binary larpcode untuk Android / Build larpcode binary for Android

```bash
OPENCODE_TARGET=linux-arm64-bionic bun run --cwd packages/cli script/build.ts --skip-web-ui
```

Binary akan dihasilkan di / Binary will be generated at:
```
packages/cli/dist/cli-linux-arm64-bionic/bin/opencode
```

### 5. Pasang libopentui.so (native renderer) / Install libopentui.so (native renderer)

File `libopentui.so` sudah ada di repo ini. Pastikan tersedia di / File `libopentui.so` is already in this repo. Make sure it's available at:
```
lib/libopentui.so
```

### 6. Pasang wrapper `larpcode` / Install `larpcode` wrapper

Simpan ke / Save to `~/.local/bin/larpcode`:

```bash
mkdir -p ~/.local/bin
cp scripts/wrapper-larpcode.sh ~/.local/bin/larpcode
chmod +x ~/.local/bin/larpcode
```

Pastikan `~/.local/bin` ada di PATH / Make sure `~/.local/bin` is in PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

---

## 🎯 Cara pakai / Usage

| Perintah / Command | Fungsi / Function |
|--------------------|-------------------|
| `larpcode` | Buka TUI interaktif full screen / Open full-screen interactive TUI |
| `larpcode --version` | Cek versi / Check version |
| `larpcode --help` | Bantuan / Help |
| `larpcode doctor` | Diagnosa sistem / System diagnosis |
| `larpcode settings` | Lihat konfigurasi / View configuration |
| `larpcode models` | Daftar model / List models |
| `larpcode --prompt "pesan"` | Jalankan satu prompt (non-interaktif) / Run one prompt (non-interactive) |
| `larpcode service start/stop/status` | Kelola background server / Manage background server |

---

## ⚠️ Catatan penting / Important notes

- `larpcode` interaktif (tanpa argumen) membuka TUI full screen dengan branding **LarpCode**.  
  Interactive `larpcode` (no arguments) opens full-screen TUI with **LarpCode** branding.
- Perintah non-interaktif (`--version`, `--help`, `doctor`, `settings`) menggunakan compiled binary langsung.  
  Non-interactive commands (`--version`, `--help`, `doctor`, `settings`) use compiled binary directly.
- Semua data sesi dan konfigurasi disimpan di `~/.local/share/opencode` dan `~/.config/opencode`.  
  All session data and configuration are stored in `~/.local/share/opencode` and `~/.config/opencode`.
- Tidak perlu `proot-distro`, tidak perlu `Ubuntu`, tidak perlu `glibc`.  
  No `proot-distro`, no `Ubuntu`, no `glibc` needed.

---

## 🔧 Troubleshooting

### `cannot execute: required file not found`

Binary lama dari GitHub Release direkompilasi untuk glibc Linux, tidak kompatibel dengan Termux (bionic). Gunakan wrapper dan binary dari repo ini.  
Old binary from GitHub Release was compiled for glibc Linux, not compatible with Termux (bionic). Use wrapper and binary from this repo.

### TUI tidak muncul / error OpenTUI / TUI not showing / OpenTUI error

Pastikan `lib/libopentui.so` ada dan wrapper mengeset `OPENTUI_LIB_PATH` dengan benar.  
Make sure `lib/libopentui.so` exists and wrapper sets `OPENTUI_LIB_PATH` correctly.

### Server connection gagal (`ECONNREFUSED`) / Server connection failed (`ECONNREFUSED`)

```bash
larpcode service stop
larpcode service start
larpcode doctor
```

---

## 📄 Lisensi / License

MIT — lihat / see [LICENSE](LICENSE).

---

LarpCode adalah fork dari [OpenCode](https://github.com/anomalyco/opencode).  
LarpCode is a fork of [OpenCode](https://github.com/anomalyco/opencode).

Native renderer OpenTUI untuk Android dari [Hope2333/opencode-termux](https://github.com/Hope2333/opencode-termux).  
OpenTUI native renderer for Android from [Hope2333/opencode-termux](https://github.com/Hope2333/opencode-termux).
