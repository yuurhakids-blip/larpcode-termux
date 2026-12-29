#!/data/data/com.termux/files/usr/bin/sh
# ============================================================================
# larpcode — hybrid wrapper for Termux (no glibc, no proot, no Ubuntu)
#
# Uses compiled larpcode binary + libopentui.so for all commands when available.
# Falls back to bun wrapper (headless) only if binary is missing.
# ============================================================================

TERMUX_PREFIX="/data/data/com.termux/files/usr"
LARPCODE_SRC="$HOME/larpcode-src"
LARPCODE_BIN="$LARPCODE_SRC/packages/cli/dist/cli-linux-arm64-bionic/bin/opencode"
LARPCODE_LIB="$LARPCODE_SRC/lib/libopentui.so"
BUN_WRAPPER="$TERMUX_PREFIX/bin/bun run --cwd $LARPCODE_SRC/packages/cli src/index.ts"

# Primary: use compiled larpcode binary with bundled libopentui.so
if [ -x "$LARPCODE_BIN" ] && [ -f "$LARPCODE_LIB" ]; then
  export OPENTUI_LIB_PATH="$LARPCODE_LIB"
  exec "$LARPCODE_BIN" "$@"
fi

# Fallback: bun wrapper (headless) — requires source code present
exec $BUN_WRAPPER "$@"
