# PCMaxxing Development Roadmap

## Mission

Make local artificial intelligence accessible on
low-end computers and older laptops through efficient
inference, adaptive memory management, CPU optimization,
and storage-based model streaming.

## Development Principles

- CPU-first architecture.
- Low memory consumption.
- Compatibility with older hardware.
- Offline inference by default.
- Reproducible builds.
- Minimal dependencies.
- Measurable performance improvements.
- Preserve model quality.
- Respect upstream licenses.
- Never publish unverified benchmark results.

## Development Status

Current phase: Baseline Inference Engine

Current development version: 0.0.1.dev0

No stable releases are available yet.

---

## Phase 1 - Project Foundation

Target: v0.0.1

- [x] Create GitHub repository.
- [x] Create project README.
- [x] Add MIT license.
- [x] Initialize directory structure.
- [x] Create development roadmap.
- [x] Pin llama.cpp upstream revision.
- [x] Review third-party licenses.
- [x] Create third-party attribution notices.
- [x] Configure development branches.

### Acceptance Criteria

- Organized repository structure.
- Documented development goals.
- Reproducible upstream revision.
- Clear licensing and attribution.

---

## Phase 2 - Baseline Inference Engine

Target: v0.1.0

- [ ] Integrate unmodified llama.cpp.
- [ ] Create Linux build script.
- [ ] Create Windows build script.
- [ ] Configure CMake.
- [ ] Build generic x86-64 CPU backend.
- [ ] Investigate non-AVX compatibility.
- [ ] Build AVX-compatible backend.
- [ ] Build AVX2-compatible backend.
- [ ] Configure GitHub Actions.
- [ ] Test GGUF model loading.
- [ ] Test CPU-only inference.
- [ ] Test a small language model.
- [ ] Create downloadable build artifacts.
- [ ] Record baseline benchmark results.

### Acceptance Criteria

- Successful Windows and Linux builds.
- Successful GGUF model loading.
- Successful text generation.
- Reproducible build configuration.
- Recorded baseline performance.

---

## Phase 3 - Hardware Detection

Target: v0.2.0

- [ ] Detect operating system.
- [ ] Detect CPU architecture.
- [ ] Detect CPU model.
- [ ] Detect physical CPU cores.
- [ ] Detect logical CPU threads.
- [ ] Detect SSE instruction support.
- [ ] Detect AVX instruction support.
- [ ] Detect AVX2 instruction support.
- [ ] Detect FMA instruction support.
- [ ] Detect total system memory.
- [ ] Detect available system memory.
- [ ] Detect storage capacity.
- [ ] Detect storage type when available.
- [ ] Detect compatible GPU devices.
- [ ] Generate hardware capability report.
- [ ] Implement automatic backend selection.
- [ ] Implement pcmaxxing scan command.
- [ ] Add hardware detection tests.

### Acceptance Criteria

- Accurate hardware capability reports.
- Safe CPU backend selection.
- Graceful handling of unknown hardware.
- Cross-platform detection tests.

---

## Phase 4 - Adaptive Memory Management

Target: v0.3.0

- [ ] Implement memory budget estimation.
- [ ] Estimate model weight memory.
- [ ] Estimate KV cache memory.
- [ ] Estimate inference buffer memory.
- [ ] Implement adaptive context size.
- [ ] Implement adaptive batch size.
- [ ] Investigate KV cache quantization.
- [ ] Implement available memory monitoring.
- [ ] Implement configurable safety margins.
- [ ] Implement low-memory warnings.
- [ ] Implement graceful failure handling.
- [ ] Implement Ultra Low profile.
- [ ] Implement Low profile.
- [ ] Implement Balanced profile.
- [ ] Implement Performance profile.
- [ ] Test memory-constrained environments.
- [ ] Measure peak memory consumption.

### Acceptance Criteria

- Automatic memory-aware configuration.
- Reduced out-of-memory risk.
- Predictable memory usage.
- Documented memory estimation limitations.

---

## Phase 5 - SSD Expert Streaming

Target: v0.4.0

- [ ] Review Swap-MoE architecture.
- [ ] Verify upstream revision compatibility.
- [ ] Verify licensing requirements.
- [ ] Build isolated experimental backend.
- [ ] Reproduce upstream benchmark scenarios.
- [ ] Investigate on-demand expert loading.
- [ ] Implement or integrate expert caching.
- [ ] Investigate expert prefetching.
- [ ] Implement configurable cache budgets.
- [ ] Monitor disk read volume.
- [ ] Measure cache hit rates.
- [ ] Compare SATA SSD performance.
- [ ] Compare NVMe SSD performance.
- [ ] Evaluate HDD limitations.
- [ ] Compare output quality with baseline.
- [ ] Test models exceeding physical RAM.

### Acceptance Criteria

- Successful experimental MoE inference.
- Measured memory reduction.
- Documented storage requirements.
- Reproducible benchmark results.
- No undocumented quality degradation.

---

## Phase 6 - Legacy CPU Optimization

Target: v0.5.0

- [ ] Investigate SSE2 compatibility.
- [ ] Investigate SSE4 compatibility.
- [ ] Validate non-AVX builds.
- [ ] Optimize AVX backend selection.
- [ ] Optimize AVX2 backend selection.
- [ ] Implement automatic thread tuning.
- [ ] Benchmark CPU cache behavior.
- [ ] Profile quantized matrix operations.
- [ ] Investigate x86 SIMD optimizations.
- [ ] Investigate integrated GPU acceleration.
- [ ] Evaluate Vulkan backend.
- [ ] Test Intel Atom processors.
- [ ] Test Intel Celeron processors.
- [ ] Test older Intel Core processors.
- [ ] Test older AMD processors.
- [ ] Publish CPU compatibility matrix.

### Acceptance Criteria

- Safe execution on tested processors.
- No unsupported CPU instructions.
- Measurable performance improvements.
- Published hardware compatibility results.

---

## Phase 7 - smolmaxxing Research

Target: v0.6.0

- [ ] Review smolmaxxing implementation.
- [ ] Identify portable optimization techniques.
- [ ] Evaluate low-bit quantization.
- [ ] Investigate 1-bit inference.
- [ ] Investigate 2-bit inference.
- [ ] Investigate dense model streaming.
- [ ] Investigate adaptive prefetching.
- [ ] Evaluate model repacking.
- [ ] Investigate vocabulary pruning.
- [ ] Evaluate Arabic language quality.
- [ ] Evaluate English language quality.
- [ ] Evaluate reasoning quality.
- [ ] Evaluate coding quality.
- [ ] Port suitable techniques to x86-64.
- [ ] Document all quality and speed trade-offs.

### Acceptance Criteria

- Independently tested optimizations.
- Measured memory or speed improvements.
- Acceptable output quality.
- Experimental features disabled by default
  until validated.

---

## Phase 8 - Model Manager

Target: v0.7.0

- [ ] Create model catalog.
- [ ] Implement GGUF metadata inspection.
- [ ] Implement local model import.
- [ ] Implement Hugging Face downloads.
- [ ] Support resumable downloads.
- [ ] Verify model file integrity.
- [ ] Display model license information.
- [ ] Estimate model memory requirements.
- [ ] Implement hardware-aware recommendations.
- [ ] Implement model storage management.
- [ ] Implement pcmaxxing models command.
- [ ] Implement pcmaxxing download command.
- [ ] Implement pcmaxxing run command.
- [ ] Implement pcmaxxing benchmark command.
- [ ] Implement pcmaxxing serve command.

### Acceptance Criteria

- Reliable model management.
- Verified model downloads where checksums exist.
- Hardware-aware model recommendations.
- Support for offline local models.

---

## Phase 9 - Lightweight User Interface

Target: v0.8.0

- [ ] Create lightweight HTML interface.
- [ ] Implement responsive CSS.
- [ ] Implement local API integration.
- [ ] Implement streaming text generation.
- [ ] Implement model selection.
- [ ] Implement conversation management.
- [ ] Implement local conversation storage.
- [ ] Implement system performance dashboard.
- [ ] Display RAM usage.
- [ ] Display token generation speed.
- [ ] Display active CPU backend.
- [ ] Implement performance profile selection.
- [ ] Implement English localization.
- [ ] Implement Arabic localization.
- [ ] Support right-to-left layouts.
- [ ] Implement dark mode.
- [ ] Bind local inference server to localhost.
- [ ] Minimize frontend dependencies.

### Acceptance Criteria

- Functional local chat interface.
- Low frontend resource consumption.
- Offline inference after setup.
- Arabic and English interface support.

---

## Phase 10 - Benchmarking and Validation

Target: v0.9.0

- [ ] Create automated benchmark runner.
- [ ] Create standardized test prompts.
- [ ] Measure prompt processing speed.
- [ ] Measure token generation speed.
- [ ] Measure time to first token.
- [ ] Measure model loading time.
- [ ] Measure peak RAM usage.
- [ ] Measure disk read volume.
- [ ] Measure CPU utilization.
- [ ] Measure cache efficiency.
- [ ] Test 2 GB RAM environments.
- [ ] Test 4 GB RAM environments.
- [ ] Test 8 GB RAM environments.
- [ ] Test 16 GB RAM environments.
- [ ] Compare against original llama.cpp.
- [ ] Compare against Swap-MoE.
- [ ] Evaluate Arabic output quality.
- [ ] Evaluate English output quality.
- [ ] Evaluate reasoning and coding quality.
- [ ] Perform long-running stability tests.
- [ ] Publish reproducible benchmark results.
- [ ] Fix critical bugs.

### Acceptance Criteria

- Published performance measurements.
- Fair comparisons using identical settings.
- Documented hardware specifications.
- Verified stability on supported devices.
- Clearly documented experimental limitations.

---

## Phase 11 - Stable Release

Target: v1.0.0

- [ ] Finalize engine configuration.
- [ ] Finalize installation scripts.
- [ ] Create Windows portable package.
- [ ] Create Windows legacy package.
- [ ] Create Linux portable package.
- [ ] Create Linux legacy package.
- [ ] Generate SHA256 checksums.
- [ ] Complete installation documentation.
- [ ] Complete troubleshooting documentation.
- [ ] Complete hardware compatibility guide.
- [ ] Complete Arabic documentation.
- [ ] Review third-party licenses.
- [ ] Complete security review.
- [ ] Publish CHANGELOG.md.
- [ ] Create v1.0.0 Git tag.
- [ ] Publish GitHub Release.

### Acceptance Criteria

- Verified release artifacts.
- Successful installation and inference tests.
- No known release-blocking bugs.
- Complete documentation.
- Published hardware compatibility matrix.

---

## Research Hardware Targets

| RAM | Everyday Target | Experimental MoE |
|---|---|---|
| 2 GB | 0.5B-1B | Up to 4B |
| 4 GB | 1B-3B | 8B-16B |
| 6 GB | 2B-4B | Up to 16B |
| 8 GB | 3B-7B | 16B-35B |
| 12 GB | 7B-8B | 35B-80B |
| 16 GB | 7B-14B | 35B-122B |

These are experimental research targets,
not guaranteed hardware capabilities.

## Benchmark Requirements

Every published benchmark should include:

- CPU model and supported instructions.
- Total and available RAM.
- Operating system.
- Storage type.
- Model name and revision.
- Quantization format.
- Context length.
- Thread count.
- Engine revision.
- Prompt processing speed.
- Generation speed.
- Peak memory consumption.
- Storage read volume.
- Relevant quality measurements.

## Release Policy

A version is considered complete only when its
acceptance criteria have been met.

Experimental optimizations must be clearly labeled.

Failed experiments should be documented rather than
hidden.

Performance claims must be supported by measured
and reproducible results.

## Upstream Projects

- [llama.cpp](https://github.com/ggml-org/llama.cpp)
- [Swap-MoE](https://github.com/ek15072809/Swap-MoE)
- [smolmaxxing](https://github.com/hyperionaidev/smolmaxxing)

All third-party code remains subject to its
respective license.

---

Old hardware. New intelligence.
