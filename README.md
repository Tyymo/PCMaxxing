# PCMaxxing

Run large language models on low-end PCs and laptops.

![Status](https://img.shields.io/badge/Status-Early%20Development-orange)
![License](https://img.shields.io/badge/License-MIT-green)
![Windows](https://img.shields.io/badge/Windows-Planned-blue)
![Linux](https://img.shields.io/badge/Linux-Planned-yellow)
![Architecture](https://img.shields.io/badge/Architecture-x86__64-red)
![GPU](https://img.shields.io/badge/GPU-Optional-blueviolet)

## Overview

PCMaxxing is an open-source project designed to make
local AI accessible on low-end computers, old laptops,
and memory-constrained devices.

Inspired by smolmaxxing and powered by llama.cpp,
PCMaxxing aims to combine adaptive memory management,
CPU optimization, quantized inference, and SSD-based
expert streaming.

Our goal is to run useful AI models on hardware that
would otherwise struggle with modern AI workloads.

No expensive GPU. No required cloud subscription.
No internet connection required during local inference.

## Project Status

PCMaxxing is currently in early development.

The features, hardware support, and performance targets
described below represent planned development goals.

No performance benchmarks or stable releases are
available yet.

## Project Goals

- Support low-end PCs and older laptops.
- Minimize RAM consumption.
- Run AI models without a dedicated GPU.
- Explore inference beyond physical RAM capacity.
- Optimize inference for older x86-64 processors.
- Automatically detect hardware capabilities.
- Automatically select suitable inference settings.
- Support Windows and Linux.
- Provide a lightweight local chat interface.
- Preserve user privacy through offline inference.

## Planned Features

| Feature | Status |
|---|---|
| llama.cpp integration | Planned |
| Windows support | Planned |
| Linux support | Planned |
| CPU-only inference | Planned |
| Legacy CPU support | Planned |
| Hardware detection | Planned |
| Adaptive RAM management | Planned |
| GGUF model support | Planned |
| Quantized inference | Planned |
| SSD expert streaming | Planned |
| MoE expert caching | Planned |
| Adaptive prefetching | Planned |
| KV cache optimization | Planned |
| Vulkan acceleration | Planned |
| Model manager | Planned |
| Lightweight web interface | Planned |
| Arabic language support | Planned |
| Automated benchmarks | Planned |
| GitHub Actions builds | Planned |

## Architecture

```mermaid
flowchart TD
    A[User Interface / CLI] --> B[Hardware Detection]
    B --> C[Adaptive Configuration Engine]

    C --> D[CPU Optimization]
    C --> E[Memory Management]
    C --> F[SSD Expert Streaming]
    C --> G[Optional GPU Acceleration]

    D --> H[PCMaxxing Inference Engine]
    E --> H
    F --> H
    G --> H

    H --> I[llama.cpp]
    I --> J[GGUF Models]
    I --> K[RAM Cache]
    I --> L[SSD Storage]
```

## Planned Technologies

### Adaptive Memory Management

Dynamically configure inference settings based on
available system memory.

- Context size optimization
- Batch size optimization
- KV cache quantization
- Memory usage monitoring
- Adaptive cache budgets
- Out-of-memory risk reduction

### SSD Expert Streaming

Explore running Mixture-of-Experts models that exceed
physical RAM capacity by loading required expert
weights from storage.

- On-demand expert loading
- Expert caching
- Memory-mapped model files
- Adaptive prefetching
- Storage performance monitoring

### CPU Optimization

Select compatible inference backends based on the
processor's supported instruction sets.

- SSE / SSE2
- SSE4.1 / SSE4.2
- AVX
- AVX2
- FMA
- Thread optimization
- Quantized matrix operations

Support for older instruction sets will depend on
upstream compatibility and real hardware testing.

### Optional GPU Acceleration

Explore Vulkan acceleration for compatible integrated
and dedicated graphics processors.

A dedicated GPU will not be required for CPU mode.

## Target Hardware

| Component | Target |
|---|---|
| Architecture | x86-64 |
| CPU | Intel and AMD |
| RAM | 2 GB and above |
| GPU | Optional |
| Storage | HDD / SSD / NVMe |
| Operating System | Windows / Linux |
| Internet | Optional after setup |

SSD storage is recommended for experimental
disk-streaming features.

Actual minimum requirements will be established
through benchmarking.

## Target Processors

- Intel Atom
- Intel Celeron
- Intel Pentium
- Intel Core 2 series (experimental)
- Intel Core i3
- Intel Core i5
- Intel Core i7
- AMD Athlon
- AMD A-Series
- AMD Ryzen

Not all processor generations support the same
instruction sets. Compatibility is not guaranteed
until tested.

## Model Research Targets

| System RAM | Everyday Target | Experimental MoE |
|---|---|---|
| 2 GB | 0.5B - 1B | Up to 4B |
| 4 GB | 1B - 3B | 8B - 16B |
| 6 GB | 2B - 4B | Up to 16B |
| 8 GB | 3B - 7B | 16B - 35B |
| 12 GB | 7B - 8B | 35B - 80B |
| 16 GB | 7B - 14B | 35B - 122B |

These are research targets, not verified results.

Performance depends on model architecture,
quantization, active parameters, CPU capabilities,
available RAM, context size, and storage speed.

## Planned Performance Profiles

| Profile | Target RAM | Purpose |
|---|---|---|
| Ultra Low | 2-4 GB | Minimum memory usage |
| Low | 4-6 GB | Low-end computers |
| Balanced | 8-12 GB | Balanced inference |
| Performance | 16+ GB | Higher throughput |

## Planned Command Line Interface

The following commands describe the intended CLI.
They are not implemented yet.

```bash
pcmaxxing scan
pcmaxxing models
pcmaxxing download MODEL
pcmaxxing run MODEL
pcmaxxing benchmark MODEL
pcmaxxing serve MODEL
```

## Roadmap

- [ ] Phase 1: Project foundation
- [ ] Phase 2: Baseline inference engine
- [ ] Phase 3: Hardware detection
- [ ] Phase 4: Adaptive memory management
- [ ] Phase 5: Swap-MoE integration research
- [ ] Phase 6: Legacy CPU optimization
- [ ] Phase 7: smolmaxxing optimization research
- [ ] Phase 8: Model manager
- [ ] Phase 9: Lightweight user interface
- [ ] Phase 10: Benchmarks and validation
- [ ] Phase 11: Stable v1.0.0 release

## Benchmarking

PCMaxxing will evaluate:

- Prompt processing speed
- Token generation speed
- Time to first token
- Peak RAM usage
- Model loading time
- CPU utilization
- Disk read volume
- System stability
- Arabic language quality
- English language quality
- Reasoning quality
- Coding quality

Results will be published with hardware specifications,
model versions, quantization settings, and test
configurations.

## Installation

Installation instructions will be published after
the first working prototype is available.

## Privacy

PCMaxxing aims to perform inference locally.

Models and conversations should remain on the user's
device by default.

Internet access may be required for downloading
models, dependencies, and updates.

## Contributing

Contributions are welcome.

We are particularly interested in:

- C and C++ development
- Python development
- CPU optimization
- Memory management
- Quantization
- Disk-based inference
- Testing on old hardware
- Documentation
- Arabic localization

Please use GitHub Issues to report bugs, suggest
improvements, or share benchmark results.

## Acknowledgements

PCMaxxing is inspired by and plans to build upon
research and software from the following projects:

- [llama.cpp](https://github.com/ggml-org/llama.cpp)
- [GGML](https://github.com/ggml-org/ggml)
- [smolmaxxing](https://github.com/hyperionaidev/smolmaxxing)
- [Swap-MoE](https://github.com/ek15072809/Swap-MoE)
- [Hugging Face](https://huggingface.co/)

PCMaxxing is an independent project and is not
officially affiliated with these projects.

Third-party code and dependencies will retain their
respective licenses and attribution notices.

## License

Original PCMaxxing code is licensed under the
MIT License.

Third-party software and AI models may be subject
to separate licenses.

See [LICENSE](LICENSE) for details.

---

**Old hardware. New intelligence.**

Built for everyone, not just high-end machines.
