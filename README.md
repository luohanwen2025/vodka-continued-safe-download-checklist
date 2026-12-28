# VODKA Continued — Safe Download Checklist

> Last verified: 2026-12-27. This checklist links only to sources named by the project's own README. It hosts nothing.

## Current status

- The original VODKA project stopped after a takedown action; its pages are gone.
- VODKA Continued is a modified community continuation maintained by ClemEsBot1.
- Current tracked release: **1.1.2**, tagged December 27, 2026.
- VODKA Continued is licensed GPL-3.0-or-later and requires no paid account.
- The package contains no game files. You need your own lawfully acquired copy of the Xbox Series title.

## Official sources (only these two)

The project README names exactly two official websites. Per the maintainer, any other site claiming to be official is fake.

| Source | URL | Role |
|---|---|---|
| GTA Hub | https://git.gtahub.st/ClemEsBot1/vodka-continued | Primary repository: releases + `SHA256SUMS.txt` |
| CodeFloe | https://codefloe.com/ClemEsBot1/vodka-continued | Mirror: source, issues, releases |

Source only (no website): `rad:z3jnQhPdrqGfy1WTBNJPwV5q1KvCt` (Radicle).

## Fake-domain warning (maintainer statement)

The VODKA Continued maintainer states that `vodkacontinued[.]com` is not an official project website and identifies its offered download as password-stealing malware. Source: the project's published README and linked VirusTotal report. This checklist has not independently analyzed that file.

If you already ran an unknown installer: disconnect the PC, change passwords from another device, revoke sessions, reinstall Windows.

## Verify before you extract

1. Download the release archive and `SHA256SUMS.txt` from the same release page (GTA Hub or CodeFloe).
2. Run the verifier for your platform against the archive (or compare by hand):

   - Windows (PowerShell): `.\verify.ps1 .\vodka-continued-win64.zip`
   - Linux: `./verify.sh vodka-continued-linux-x86_64.tar.gz`
   - By hand, Windows: `Get-FileHash -Algorithm SHA256 .\vodka-continued-win64.zip` and `Get-Content .\SHA256SUMS.txt`
   - By hand, Linux: `sha256sum -c SHA256SUMS.txt`

3. Only an exact match is acceptable. A mismatch means: delete the archive and redownload from the release page. Never extract a mismatched file. Never disable antivirus or SmartScreen to make an unverified file run.

## Before you install

- Back up the VODKA folder, saves, and `launcher-config.json`.
- Own a lawfully acquired copy of the Xbox Series title (no game files are included).
- Baseline: Windows 10/11 64-bit, AVX2-capable CPU, NVIDIA RTX with 8 GB+ VRAM. AMD RX 6000 and newer is experimental; Linux is experimental with manual updates.

## What this repository contains

- `README.md`: this checklist.
- `VERSIONS.md`: release timeline from 1.0.0 to 1.1.2, what each release changed, and update/rollback notes.
- `verify.ps1`: Windows PowerShell verifier. Downloads nothing, extracts nothing; compares one archive against `SHA256SUMS.txt`. Exit codes: 0 match, 1 mismatch, 2 usage error or missing file.
- `verify.sh`: Linux/macOS verifier with the same checks and exit codes.

## Disclosure

I also maintain **[VODKA Ports](https://vodkaports.com/)**: an independent, non-affiliated guide that tracks VODKA Continued releases, sources, checksums, settings, and safety information. This repository is informational only; it does not host or mirror any software or game files.

## Keeping this current

Full source-verification guide, including the fake-site evidence chain: [Is VODKA Continued safe? Sources and risks explained](https://vodkaports.com/is-vodka-safe/)

Re-check the GTA Hub or CodeFloe release page before each download. "Current" above means the latest release visible in the project's published documentation on the last-verified date. Update the date whenever you re-verify.

---

Full source-verification guide, including the fake-site evidence chain: https://vodkaports.com/is-vodka-safe/
