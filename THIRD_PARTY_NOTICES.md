# Third-Party Notices

## Introduction

PCMaxxing is an independent open-source project
designed to make local AI inference accessible
on low-end computers and older laptops.

PCMaxxing acknowledges the work of upstream
developers, researchers, and open-source communities.

Original PCMaxxing code is licensed under the MIT
License. Third-party components remain subject
to their respective licenses.

## Third-Party Component Registry

| Component | License | Integration Status |
|---|---|---|
| llama.cpp | MIT | Pinned baseline, build pending |
| GGML | MIT | Via planned llama.cpp integration |
| Swap-MoE | MIT | Planned, disabled |
| smolmaxxing | MIT | Research, disabled |

The integration status reflects the current
development stage, not completed functionality.

---

## 1. llama.cpp

Repository:
https://github.com/ggml-org/llama.cpp

License: MIT

Copyright (c) 2023-2026 The ggml authors

Pinned upstream revision:

    dd002b91f583af0b80140f9a140dc04856bfc2e0

License source:

https://github.com/ggml-org/llama.cpp/blob/dd002b91f583af0b80140f9a140dc04856bfc2e0/LICENSE

### Purpose

llama.cpp is the planned primary inference engine
for PCMaxxing.

Planned usage includes:

- GGUF model loading.
- CPU-based inference.
- Quantized inference.
- Memory-mapped model files.
- Token generation.
- Context management.
- Optional GPU acceleration.

The initial baseline will use unmodified upstream
source code.

Any future modifications will be documented,
versioned, and tested independently.

---

## 2. GGML

Repository:
https://github.com/ggml-org/ggml

License: MIT

### Purpose

GGML provides tensor computation and quantized
operations used by llama.cpp.

PCMaxxing plans to use the GGML components included
with its pinned llama.cpp revision.

Any additional copyright notices and component-specific
licenses must be preserved when distributing builds.

---

## 3. Swap-MoE

Repository:
https://github.com/ek15072809/Swap-MoE

License: MIT

Copyright (c) 2026 ek15072809

License source:

https://github.com/ek15072809/Swap-MoE/blob/main/LICENSE

### Purpose

Swap-MoE is a research reference and planned
experimental integration for storage-based
Mixture-of-Experts inference.

Areas of interest include:

- On-demand expert loading.
- SSD-based inference.
- Memory mapping.
- Expert caching.
- Expert prefetching.
- Low-memory MoE inference.

### Integration Status

Not integrated.

Disabled by default.

The compatible source revision must be pinned
and its licensing notices preserved before integration.

Experimental features must be benchmarked against
the unmodified inference engine.

---

## 4. smolmaxxing

Repository:
https://github.com/hyperionaidev/smolmaxxing

License: MIT

Copyright (c) 2026 Mohamed Rashad

License source:

https://github.com/hyperionaidev/smolmaxxing/blob/main/LICENSE

### Purpose

smolmaxxing is an inspiration and research
reference for PCMaxxing.

Areas of interest include:

- Resource-constrained inference.
- Low-bit quantization.
- Memory-efficient inference.
- Expert paging.
- Model streaming.
- Adaptive prefetching.
- Hardware-specific optimizations.

### Integration Status

Research only.

No integration is enabled at this stage.

Architecture-specific optimizations must be evaluated
before adaptation to x86-64 processors.

Any reused source code must retain the relevant
copyright and licensing notices.

---

## 5. Hugging Face

Website:
https://huggingface.co/

Hugging Face is a planned source for downloading
compatible AI models and related metadata.

Referencing Hugging Face does not imply that all
models hosted on the platform are open-source
or licensed under MIT.

Each model must be reviewed individually.

---

## 6. AI Model Licensing

AI models are separate from PCMaxxing source code.

Models may be distributed under different licenses,
including permissive, research-only, commercial,
or custom model licenses.

The planned model manager should provide:

- Model name and author.
- Original repository.
- Model revision.
- License information.
- Usage restrictions.
- File integrity information.

PCMaxxing will not automatically redistribute models
without verifying their redistribution permissions.

---

## 7. Third-Party Integration Policy

Before integrating any external source code:

1. Identify the original repository.
2. Verify the applicable license.
3. Record the exact upstream revision.
4. Preserve copyright notices.
5. Preserve required license texts.
6. Document modifications.
7. Review bundled dependencies.
8. Verify redistribution permissions.
9. Test compatibility and functionality.
10. Update the third-party component registry.

Components with unclear licensing must not be
redistributed until their permissions are verified.

---

## 8. Binary Distribution Policy

Distributed PCMaxxing builds must include applicable
third-party copyright notices and license texts.

Release packages should include:

    LICENSE
    THIRD_PARTY_NOTICES.md
    licenses/
        llama.cpp-LICENSE.txt

Additional license files must be included when
their corresponding components are distributed.

The license inventory must be generated or reviewed
against the actual contents of each release.

Links to upstream license files do not replace
required copies of those licenses.

---

## 9. Modification Policy

PCMaxxing will distinguish between:

- Original PCMaxxing source code.
- Unmodified upstream source code.
- Modified upstream source code.
- Experimental third-party patches.
- Independently implemented research concepts.

PCMaxxing will not claim ownership of code
developed by upstream contributors.

Third-party license terms remain applicable
to modified and redistributed components.

---

## 10. Acknowledgements

Special thanks to:

- The ggml authors.
- The llama.cpp contributors.
- The GGML contributors.
- ek15072809 and the Swap-MoE project.
- Mohamed Rashad and the smolmaxxing contributors.
- The Hugging Face community.
- Open-source AI researchers and developers.

PCMaxxing is not officially affiliated with,
endorsed by, or sponsored by these projects.

---

## 11. Maintenance

This document is a preliminary third-party registry.

It must be updated whenever:

- An external dependency is introduced.
- An upstream revision changes.
- A third-party patch is integrated.
- A dependency license changes.
- A model is redistributed.
- A new binary release is prepared.

The actual licenses accompanying third-party
components take precedence over this summary.

---

Old hardware. New intelligence.

PCMaxxing Contributors
