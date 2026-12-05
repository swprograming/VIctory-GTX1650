# VIctory-GTX1650 V0.1 Experimental

## Target hardware
- NVIDIA GeForce GTX 1650 4 GB
- AMD Ryzen 5 4600H
- 24 GB installed RAM
- Windows 10 x64

## Improvements
- Wave32 divergent-loop reconvergence correction
- Agility SDK support for Windows unit tests
- GTX 1650 low-memory launcher
- Native mesh and barycentric rendering verification
- Native versus emulated mesh benchmarks
- GPU timestamp instrumentation
- Optional VRAM admission guard
- Padding-aware buffer admission
- Driver allocation size diagnostics
- Live VRAM allocation and release diagnostics

## Validation
- Shader tests: 314 passed, 0 failed, 6 ignored
- GPU tests: 400 passed, 0 failed, 34 ignored
- Allocation size verification: 22/22 matched
- Live allocation verification: 512.5 MiB
- Native/emulated rendering comparisons: 52/52 matched

## Known limitations
- Actual game boot and gameplay remain untested.
- Some tests conditionally skip hardware execution.
- The VRAM guard is experimental.
- Game FPS improvements are not established.
- No game files are included.

## Quick diagnostics
target\diag\victory.exe gpu

## Show the experimental low-memory profile
scripts\play-1650.ps1 -ShowProfile -VramGuard

## Credits
Based on GabeGTA6 and the upstream VIctory project.
Original licenses and contributor attribution are retained.
