#!/bin/bash
# ============================================================
#  build.sh - mygame build script (Linux / WSL2 / macOS)
#  Usage:
#    ./build.sh              -> Release build
#    ./build.sh debug        -> Debug build
#    ./build.sh clean        -> Delete build directory
#    ./build.sh run          -> Build then launch the game
# ============================================================

set -e

BUILD_TYPE=Release
BUILD_DIR=build
GAME_DIR=game
ENGINE_DIR=engine
JOBS=$(nproc 2>/dev/null || sysctl -n hw.logicalcpu 2>/dev/null || echo 4)
 
# Parse argument
case "${1,,}" in
    clean)
        echo "==> Cleaning build directory..."
        rm -rf "$BUILD_DIR"
        echo "    Deleted: $BUILD_DIR/"
        exit 0
        ;;
    debug)
        BUILD_TYPE=Debug
        ;;
    run)
        DO_RUN=1
        ;;
esac
 
# ============================================================
echo ""
echo "==> [1/3] Configuring CMake ($BUILD_TYPE)..."
echo ""
 
cmake -B "$BUILD_DIR" \
    -DCMAKE_BUILD_TYPE="$BUILD_TYPE" \
    -G Ninja
 
echo ""
echo "==> [2/3] Building game DLLs..."
echo ""
 
cmake --build "$BUILD_DIR" -j"$JOBS"
 
echo ""
echo "==> [3/3] Build complete!"
echo "    SOs are in: $GAME_DIR/dlls/"
echo ""
 
# ============================================================
if [[ -n "$DO_RUN" ]]; then
    ENGINE_BIN="$ENGINE_DIR/xash3d"
 
    if [[ ! -f "$ENGINE_BIN" ]]; then
        echo "ERROR: xash3d binary not found at $ENGINE_BIN"
        echo "       Build the engine first or copy the binary there."
        exit 1
    fi
 
    echo "==> Launching game..."
    "$ENGINE_BIN" -game "$GAME_DIR" -dev 2
fi