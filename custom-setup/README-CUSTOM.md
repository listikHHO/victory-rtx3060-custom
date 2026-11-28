# VIctory-NVIDIA Custom Build — RTX 3060 Laptop 6GB + Ryzen 7 6800H

Base: `trustno1-coder/VIctory-NVIDIA` **v2026.11.28.01** (`63b902f`)

## Included PRs & Custom Optimizations
- **Compiler / Allocator:** `target-cpu=x86-64-v3` (AVX2/BMI2/FMA), ThinLTO, `codegen-units=1`, `panic=abort`, release `Counting` allocator disabled.
- **CPU / GPU Performance Pack:**
  - **PR #1014** — Clip GPU-read-only `PAGE_GRAPHICS_*` sub-ranges from shader UAV writes (+16% FPS, `VICTORY_GPU_RO_SKIP=1`).
  - **PR #1066** — Pipelined two-thread submission (`VICTORY_SUBMIT_SPLIT=1`, `VICTORY_OFF_LINE=1`).
  - **PR #1038** — Write-watch large `XMemAllocDefault` allocations.
  - **PR #801** — Stall-free per-draw zero-alloc & COM fast paths (up to 2.74x).
  - **PR #814** — Textures on time with less CPU & zero `MakeResident` stalls.
  - **PR #501** — Lazy compare for 174 MB constants heap (`VICTORY_LAZY_COMPARE_MB=64`, `VICTORY_LAZY_NARROW=1`).
  - **PR #961** — Leaner indirect-light passes for 32-lane NVIDIA warps (`VICTORY_AMBIENT_LEAN=7`).
  - **PR #76, #423, #428, #703, #933, #941** — Dynamic RT room, bake anti-freeze, floor grain fix, faces fix, unlocked kernel write-watch, buffered archive reads.
- **Stability & QoL:**
  - **PR #1067** — Runtime `F11` borderless fullscreen toggle.
  - **PR #1089** — Load MFG Unlocker only when DLSS FrameGen is active.
  - **PR #747** — Prevent Series S + DLAA startup crash.
  - **PR #1002** — Pause mouse capture/warp while dragging or resizing the window.
- **Controls (GTA V PC Standard + Custom Fixes):**
  - Based on **PR #482** + smooth 45 ms half-life mouse look & held-button capture guard (from **PR #989**).
  - **F2** toggles cursor visibility/capture; **F8** opens Key/Mouse remapping menu; **F11** toggles fullscreen; **Caps Lock** / **F** switches On-Foot <-> Vehicle/Boat with a 3-second HUD banner.
  - Launcher & saved config included in `custom-setup/`.

## Build
```powershell
cargo build --release --locked -p victory
```
*(Place NVIDIA Streamline SDK in `nvidia-sdk/` and AMD FidelityFX SDK in `amd-sdk/` — both excluded from git.)*