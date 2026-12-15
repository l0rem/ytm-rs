#!/bin/bash
# Cross-compile ytm-rs.exe for Windows x64 on a Mac (cargo-xwin + Homebrew LLVM/lld).
# Set XWIN_CACHE_DIR to keep the MSVC CRT/SDK download somewhere specific.
# Output: target/x86_64-pc-windows-msvc/release/ytm-rs.exe
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="/opt/homebrew/opt/llvm/bin:/opt/homebrew/opt/lld/bin:$CARGO_HOME/bin:$HOME/.cargo/bin:$PATH"
export XWIN_ACCEPT_LICENSE=1
cargo xwin build --release --locked --target x86_64-pc-windows-msvc
ls -la target/x86_64-pc-windows-msvc/release/ytm-rs.exe
