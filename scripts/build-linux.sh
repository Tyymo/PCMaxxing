#!/usr/bin/env bash

set -euo pipefail

# ==========================================
# PCMaxxing Linux Baseline Build
# CPU-only / Generic x86-64 / No AVX
# ==========================================

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SOURCE_DIR="$ROOT/build/llama.cpp"
BUILD_DIR="$ROOT/build/linux-baseline"

JOBS="${PCMAXXING_BUILD_JOBS:-2}"

echo "========================================"
echo " PCMaxxing - Linux Baseline Build"
echo "========================================"

# Validate operating system

if [[ "$(uname -s)" != "Linux" ]]; then
    echo "ERROR: This script requires Linux."
    exit 1
fi

# Validate architecture

if [[ "$(uname -m)" != "x86_64" ]]; then
    echo "ERROR: This build targets x86-64."
    exit 1
fi

# Validate parallel build jobs

if [[ ! "$JOBS" =~ ^[1-9][0-9]*$ ]]; then
    echo "ERROR: Invalid build job count."
    exit 1
fi

# Check required development tools

for tool in python3 git cmake gcc g++; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "ERROR: Missing required tool: $tool"
        exit 1
    fi
done

echo "Build jobs: $JOBS"
echo "Architecture: $(uname -m)"
echo "Build directory: $BUILD_DIR"

# Step 1: Fetch upstream engine

echo "[1/5] Fetching and verifying engine..."

python3 "$ROOT/scripts/fetch-engine.py"

# Step 2: Configure CMake

echo "[2/5] Configuring CMake..."

cmake \
    -S "$SOURCE_DIR" \
    -B "$BUILD_DIR" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER=gcc \
    -DCMAKE_CXX_COMPILER=g++ \
    -DCMAKE_C_FLAGS="-march=x86-64 -mtune=generic" \
    -DCMAKE_CXX_FLAGS="-march=x86-64 -mtune=generic" \
    -DBUILD_SHARED_LIBS=OFF \
    -DGGML_CPU=ON \
    -DGGML_NATIVE=OFF \
    -DGGML_BACKEND_DL=OFF \
    -DGGML_CPU_ALL_VARIANTS=OFF \
    -DGGML_CCACHE=OFF \
    -DGGML_LTO=OFF \
    -DGGML_SSE42=OFF \
    -DGGML_AVX=OFF \
    -DGGML_AVX2=OFF \
    -DGGML_AVX_VNNI=OFF \
    -DGGML_AVX512=OFF \
    -DGGML_AVX512_VBMI=OFF \
    -DGGML_AVX512_VNNI=OFF \
    -DGGML_AVX512_BF16=OFF \
    -DGGML_FMA=OFF \
    -DGGML_F16C=OFF \
    -DGGML_BMI2=OFF \
    -DGGML_AMX_TILE=OFF \
    -DGGML_AMX_INT8=OFF \
    -DGGML_AMX_BF16=OFF \
    -DGGML_CUDA=OFF \
    -DGGML_VULKAN=OFF \
    -DGGML_HIP=OFF \
    -DGGML_METAL=OFF \
    -DGGML_SYCL=OFF \
    -DGGML_OPENCL=OFF \
    -DGGML_RPC=OFF \
    -DGGML_BLAS=OFF \
    -DGGML_LLAMAFILE=OFF \
    -DLLAMA_BUILD_COMMON=ON \
    -DLLAMA_BUILD_TOOLS=ON \
    -DLLAMA_BUILD_SERVER=ON \
    -DLLAMA_BUILD_UI=OFF \
    -DLLAMA_USE_PREBUILT_UI=OFF \
    -DLLAMA_BUILD_APP=OFF \
    -DLLAMA_BUILD_TESTS=OFF \
    -DLLAMA_BUILD_EXAMPLES=OFF \
    -DLLAMA_CONNECT=OFF \
    -DLLAMA_OPENSSL=OFF

# Step 3: Compile inference tools

echo "[3/5] Building inference tools..."

cmake --build "$BUILD_DIR" \
    --config Release \
    --target llama-cli llama-bench \
    --parallel "$JOBS"

# Step 4: Verify executables

echo "[4/5] Verifying build outputs..."

for binary in llama-cli llama-bench; do
    if [[ ! -x "$BUILD_DIR/bin/$binary" ]]; then
        echo "ERROR: Missing executable: $binary"
        exit 1
    fi

    echo "Found: $BUILD_DIR/bin/$binary"
done

# Step 5: Basic executable smoke tests

echo "[5/5] Running basic smoke tests..."

"$BUILD_DIR/bin/llama-cli" --version

"$BUILD_DIR/bin/llama-bench" --help

echo "========================================"
echo " PCMaxxing build completed successfully"
echo "========================================"

echo "Engine revision:"
git -C "$SOURCE_DIR" rev-parse HEAD

echo "Output directory:"
echo "$BUILD_DIR/bin"

echo "Build completed."
