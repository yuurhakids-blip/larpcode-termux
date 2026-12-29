#!/data/data/com.termux/files/usr/bin/sh
# ============================================================================
# larpcode — hybrid wrapper for Termux (no glibc, no proot, no Ubuntu)
#
# Interactive mode (no args + TTY)  → larpcode binary + libopentui.so bionic
#                                       (full TUI, "larpcode" branding)
# Non-interactive (--help, etc.)    → bun wrapper (headless)
# ============================================================================

TERMUX_PREFIX="/data/data/com.termux/files/usr"
LARPCODE_SRC="$HOME/larpcode-src"
LARPCODE_BIN="$LARPCODE_SRC/packages/cli/dist/cli-linux-arm64-bionic/bin/opencode"
LARPCODE_LIB="$LARPCODE_SRC/lib/libopentui.so"
BUN_WRAPPER="$TERMUX_PREFIX/bin/bun run --cwd $LARPCODE_SRC/packages/cli src/index.ts"

# If no arguments AND stdin is a TTY, use larpcode binary with bundled libopentui.so
if [ "$#" -eq 0 ] && [ -t 0 ]; then
  if [ -x "$LARPCODE_BIN" ] && [ -f "$LARPCODE_LIB" ]; then
    export OPENTUI_LIB_PATH="$LARPCODE_LIB"
    exec "$LARPCODE_BIN" "$@"
  fi
fi

# Fallback: bun wrapper (headless)
exec $BUN_WRAPPER "$@"
