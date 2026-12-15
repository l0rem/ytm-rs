#!/bin/bash
# Build ytm-rs.app for Apple Silicon (ad-hoc signed by macos/bundle.sh). Output: target/macos/ytm-rs.app
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$CARGO_HOME/bin:$HOME/.cargo/bin:$PATH"
export MACOSX_DEPLOYMENT_TARGET=11.0
cargo build --release --locked --target aarch64-apple-darwin
version=$(grep -m1 '^version' Cargo.toml | cut -d'"' -f2)
sh macos/bundle.sh target/aarch64-apple-darwin/release/ytm-rs "$version" target/macos
