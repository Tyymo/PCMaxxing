# ==========================================
# PCMaxxing Windows Baseline Build
# CPU-only / Generic x86-64 / No AVX
# ==========================================

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot

$SourceDir = Join-Path $Root "build/llama.cpp"
$BuildDir = Join-Path $Root "build/windows-baseline"

$Jobs = $env:PCMAXXING_BUILD_JOBS

if ([string]::IsNullOrWhiteSpace($Jobs)) {
    $Jobs = "2"
}

function Invoke-Checked {
    param(
        [string]$Program,
        [string[]]$Arguments
    )

    & $Program @Arguments

    if ($LASTEXITCODE -ne 0) {
        throw "$Program failed with exit code $LASTEXITCODE"
    }
}

Write-Host "========================================"
Write-Host " PCMaxxing - Windows Baseline Build"
Write-Host "========================================"

# Validate operating system

if ($env:OS -ne "Windows_NT") {
    throw "This script requires Windows."
}

# Validate architecture

$Architecture = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture

if ($Architecture.ToString() -ne "X64") {
    throw "This build targets x86-64."
}

# Validate parallel build jobs

if ($Jobs -notmatch '^[1-9][0-9]*$') {
    throw "Invalid build job count."
}

# Check required development tools

foreach ($Tool in @("python", "git", "cmake")) {
    if (-not (Get-Command $Tool -ErrorAction SilentlyContinue)) {
        throw "Missing required tool: $Tool"
    }
}

Write-Host "Build jobs: $Jobs"
Write-Host "Architecture: $Architecture"
Write-Host "Build directory: $BuildDir"

# Step 1: Fetch upstream engine

Write-Host "[1/5] Fetching and verifying engine..."

Invoke-Checked -Program "python" -Arguments @(
    (Join-Path $Root "scripts/fetch-engine.py")
)

# Step 2: Configure CMake

Write-Host "[2/5] Configuring CMake..."

$CMakeArguments = @(
    "-S"
    $SourceDir
    "-B"
    $BuildDir
    "-G"
    "Visual Studio 17 2022"
    "-A"
    "x64"

    "-DBUILD_SHARED_LIBS=OFF"

    "-DGGML_CPU=ON"
    "-DGGML_NATIVE=OFF"
    "-DGGML_BACKEND_DL=OFF"
    "-DGGML_CPU_ALL_VARIANTS=OFF"

    "-DGGML_CCACHE=OFF"
    "-DGGML_LTO=OFF"

    "-DGGML_SSE42=OFF"
    "-DGGML_AVX=OFF"
    "-DGGML_AVX2=OFF"
    "-DGGML_AVX_VNNI=OFF"
    "-DGGML_AVX512=OFF"
    "-DGGML_AVX512_VBMI=OFF"
    "-DGGML_AVX512_VNNI=OFF"
    "-DGGML_AVX512_BF16=OFF"
    "-DGGML_BMI2=OFF"

    "-DGGML_CUDA=OFF"
    "-DGGML_VULKAN=OFF"
    "-DGGML_HIP=OFF"
    "-DGGML_METAL=OFF"
    "-DGGML_SYCL=OFF"
    "-DGGML_OPENCL=OFF"
    "-DGGML_RPC=OFF"
    "-DGGML_BLAS=OFF"

    "-DGGML_LLAMAFILE=OFF"
    "-DGGML_OPENMP=OFF"

    "-DLLAMA_BUILD_COMMON=ON"
    "-DLLAMA_BUILD_TOOLS=ON"
    "-DLLAMA_BUILD_SERVER=ON"

    "-DLLAMA_BUILD_UI=OFF"
    "-DLLAMA_USE_PREBUILT_UI=OFF"
    "-DLLAMA_BUILD_APP=OFF"
    "-DLLAMA_BUILD_TESTS=OFF"
    "-DLLAMA_BUILD_EXAMPLES=OFF"

    "-DLLAMA_CONNECT=OFF"
    "-DLLAMA_OPENSSL=OFF"
)

Invoke-Checked -Program "cmake" -Arguments $CMakeArguments

# Step 3: Compile inference tools

Write-Host "[3/5] Building inference tools..."

Invoke-Checked -Program "cmake" -Arguments @(
    "--build"
    $BuildDir
    "--config"
    "Release"
    "--target"
    "llama-cli"
    "llama-bench"
    "--parallel"
    $Jobs
)

# Step 4: Verify executables

Write-Host "[4/5] Verifying build outputs..."

$BinDir = Join-Path $BuildDir "bin/Release"

$Cli = Join-Path $BinDir "llama-cli.exe"
$Bench = Join-Path $BinDir "llama-bench.exe"

foreach ($Binary in @($Cli, $Bench)) {

    if (-not (Test-Path $Binary -PathType Leaf)) {
        throw "Missing executable: $Binary"
    }

    Write-Host "Found: $Binary"
}

# Step 5: Basic executable smoke tests

Write-Host "[5/5] Running basic smoke tests..."

Invoke-Checked -Program $Cli -Arguments @("--version")

Invoke-Checked -Program $Bench -Arguments @("--help")

Write-Host "========================================"
Write-Host " PCMaxxing build completed successfully"
Write-Host "========================================"

Write-Host "Engine revision:"

Invoke-Checked -Program "git" -Arguments @(
    "-C"
    $SourceDir
    "rev-parse"
    "HEAD"
)

Write-Host "Output directory:"
Write-Host $BinDir

Write-Host "Build completed."
