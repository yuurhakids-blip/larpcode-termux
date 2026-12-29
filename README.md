# LarpCode for Termux (Android)

[![GitHub](https://img.shields.io/badge/GitHub-yuurhakids--blip/larpcode--termux-blue?logo=github)](https://github.com/yuurhakids-blip/larpcode-termux)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Run **LarpCode** (OpenCode fork) natively di **Termux** — tanpa proot, tanpa Ubuntu, tanpa glibc.

## 📦 Apa yang ada di repo ini

| File | Fungsi |
|------|--------|
| `libopentui.so` | Native renderer OpenTUI untuk Android aarch64 (bionic) |
| `scripts/install-termux.sh` | One-line installer untuk Termux |
| `scripts/wrapper-larpcode.sh` | Wrapper `larpcode` yang otomatis |
| `patches/build.ts.android.patch` | Patch build script untuk target Android |
| `patches/package.json.android.patch` | Patch package.json (tambah platform android) |
| `README.md` | Tutorial ini |

## 🚀 Instalasi cepat (one-liner)

```bash
curl -fsSL https://raw.githubusercontent.com/yuurhakids-blip/larpcode-termux/main/scripts/install-termux.sh | sh
```

## 🛠 Instalasi manual (langkah demi langkah)

### 1. Install dependensi Termux

```bash
pkg update -y
pkg install -y bun git zig clang make python3
```

### 2. Clone repo ini

```bash
cd ~
git clone https://github.com/yuurhakids-blip/larpcode-termux.git larpcode-termux
cd larpcode-termux
```

### 3. Install dependensi Node/Bun

```bash
bun install
```

### 4. Build binary larpcode untuk Android

```bash
OPENCODE_TARGET=linux-arm64-bionic bun run --cwd packages/cli script/build.ts --skip-web-ui
```

Binary akan dihasilkan di:
```
packages/cli/dist/cli-linux-arm64-bionic/bin/opencode
```

### 5. Pasang libopentui.so (native renderer)

File `libopentui.so` sudah ada di repo ini. Pastikan tersedia di:
```
lib/libopentui.so
```

### 6. Pasang wrapper `larpcode`

Simpan ke `~/.local/bin/larpcode`:

```bash
mkdir -p ~/.local/bin
cp scripts/wrapper-larpcode.sh ~/.local/bin/larpcode
chmod +x ~/.local/bin/larpcode
```

Pastikan `~/.local/bin` ada di PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

## 🎯 Cara pakai

| Perintah | Fungsi |
|----------|--------|
| `larpcode` | Buka TUI interaktif full screen |
| `larpcode --version` | Cek versi |
| `larpcode --help` | Bantuan |
| `larpcode doctor` | Diagnosa sistem |
| `larpcode settings` | Lihat konfigurasi |
| `larpcode models` | Daftar model |
| `larpcode --prompt "pesan"` | Jalankan satu prompt (non-interaktif) |
| `larpcode service start/stop/status` | Kelola background server |

## ⚠️ Catatan penting

- `larpcode` interaktif (tanpa argumen) membuka TUI full screen dengan branding **LarpCode**.
- Perintah non-interaktif (`--version`, `--help`, `doctor`, `settings`) menggunakan compiled binary langsung.
- Semua data sesi dan konfigurasi disimpan di `~/.local/share/opencode` dan `~/.config/opencode`.
- Tidak perlu `proot-distro`, tidak perlu `Ubuntu`, tidak perlu `glibc`.

## 🔧 Troubleshooting

### `cannot execute: required file not found`

Binary lama dari GitHub Release direkompilasi untuk glibc Linux, tidak kompatibel dengan Termux (bionic). Gunakan wrapper dan binary dari repo ini.

### TUI tidak muncul / error OpenTUI

Pastikan `lib/libopentui.so` ada dan wrapper mengeset `OPENTUI_LIB_PATH` dengan benar.

### Server connection gagal (`ECONNREFUSED`)

```bash
larpcode service stop
larpcode service start
larpcode doctor
```

## 📄 Lisensi

MIT — lihat [LICENSE](LICENSE).

---

LarpCode adalah fork dari [OpenCode](https://github.com/anomalyco/opencode).  
Native renderer OpenTUI untuk Android dari [Hope2333/opencode-termux](https://github.com/Hope2333/opencode-termux).
