# VODKA Continued: Version Timeline, 1.0.0 to 1.1.4

> Last verified: 2026-12-30. Compiled from the project's public README and release notes as summarized by VODKA Ports. Dates before 1.1.2 are known only to the month; 1.1.2, 1.1.3 and 1.1.4 are dated by their release tags.

## Context

- Before December 2026: the original VODKA project shipped 0.9.x compatibility-layer builds for the Xbox Series version of GTA 6.
- December 22, 2026: VODKA Continued began as a modified community fork maintained by ClemEsBot1, built from the last original release.
- December 24, 2026: the original project's shutdown was widely discussed after a takedown action; its pages are gone.
- December 27, 2026: VODKA Continued 1.1.2 and 1.1.3 were both released.
- December 29, 2026: VODKA Continued 1.1.4 was tagged as the current stable release.

## Timeline

| Release | Date | Main focus | Upgrade recommendation |
|---|---|---|---|
| 1.0.0 | December 2026 | First release continuing the original project after its shutdown. Old launcher addressing could miss later fork releases. | Oldest rollback point; do not start here. |
| 1.0.2 | December 2026 | Early continuation build; community interest around 12 GB cards, smoother shadows, upscaler work, Linux packaging. | Historical baseline; update to 1.1.2 for regular play. |
| 1.1.0 | December 2026 | Near-full VRAM cards stayed faster; Performance preset advice for 8 GB cards; benchmark restored; 60 FPS default limit; optional crash reports. | Good transition point from 1.0.2, but 1.1.2 is newer. |
| 1.1.1 | December 2026 | Attempted fix for NVIDIA DLSS frame-generation crashes; better retention of important crash-report lines. | Use only if 1.1.2 has a confirmed regression. |
| 1.1.2 Beta 1 | Before 1.1.2 | VISE mod packages; AMD device-removed work; Anti-Lag 2 menu test; Max Quality preset; MFG-Unlocker update. | Superseded by 1.1.2. |
| 1.1.2 Beta 2 | Before 1.1.2 | CPU-bound gains; better CPU-limit advice; more specific crash reports. | Superseded by 1.1.2. |
| 1.1.2 Beta 3 | Before 1.1.2 | AMD VRAM fix; DLSS frame-generation switch that did not help; presets preserve the frame-generation setting. | Superseded by 1.1.2. |
| **1.1.2** | **December 27, 2026 (previous)** | Lower and more honest VRAM use; fewer freezes; experimental native renderer; clearer crash messages; Resizable BAR setting; warning for unstable NVIDIA 621 drivers. | **Use only to reproduce a 1.1.2 result; new installs should use 1.1.4.** |
   | 1.1.3 | December 27, 2026 | Released the same day as 1.1.2 and superseded by 1.1.4 two days later; see the GTA Hub release page for its notes. | Only to reproduce a 1.1.3-specific report. |
   | **1.1.4** | **December 29, 2026 (current)** | Native renderer is the default; the previous path is renamed Legacy and selectable under Renderer; multiplayer has its own page (FasterMP); experimental path tracing stays off by default (`VODKA_PT_FULL=1` to enable); NVIDIA guidance stays on 617.42; first start compiles native shaders and is slower. | **Use for new installs.** From 1.0.0 or later, update in the launcher (Update, then Check for updates). |

## What 1.1.4 changed

- The native renderer is now the default; the previous renderer is renamed Legacy and can be selected under Renderer.
- Multiplayer has its own page (FasterMP).
- Experimental path tracing stays off by default; `VODKA_PT_FULL=1` enables it.
- NVIDIA guidance stays on 617.42; the release page says 621.47 with DLSS frame generation crashes.
- The first start after updating compiles the native shaders and is slower for a while.

## What 1.1.2 changed, in detail

- VRAM handling: shared render targets on 12 GB cards, smaller reserved blocks under 14 GB, textures trimmed to their real limit, upload and copy memory released sooner. The launcher learns from the last run and warns when the fit is tight.
- Stability: shader-wait stacking reduced, slow builds stop blocking the frame, preparation reads only shader-bearing files.
- NVIDIA: the launcher warns about 621 drivers, which the project says appear in more crash reports than 617.42 when DLSS frame generation is active.
- Presets: graphics presets leave frame generation as you set it instead of resetting that choice.
- Native renderer: opt-in experiment, Windows 11 24H2 only, off by default. Not a reason to switch blindly.
- Launcher: new fork launcher names (`vodka-continued-launcher.exe`). From 1.0.0 onward the fork launcher can detect later fork releases, verify the checksum and back up saves before an update.

## Update and rollback

- From 1.0.0 or later, update through the launcher (Update, then Check for updates)
- From 1.0.0 onward, the fork launcher can notify you about later fork versions and install an update when you choose. It checks the download against the published checksum and backs up saves first.
- Older launchers that still point at the original project will not see the fork reliably; update manually once.
- The launcher's version menu can return to releases from 1.0.0 onward. To go further back, use the release page manually. Installing an original-project release by hand replaces the fork's changes.
- Never mix one release's launcher with another release's runtime files.

## Hardware testing note

The project reports hands-on testing on one PC: RTX 4070 SUPER, Ryzen 9 7900X3D, 32 GB RAM, Windows 11, 2560x1440. AMD RX 6000 and newer is experimental, Linux is experimental, and other GPUs were not equivalently tested.

---

Full version tracker with benchmark context: https://vodkaports.com/vodka-continued-versions/
