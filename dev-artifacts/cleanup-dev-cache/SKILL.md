---
name: cleanup-dev-cache
description: Measure and optionally clear regenerable developer caches on macOS (Yarn, npm, Xcode DerivedData, iOS simulators/DeviceSupport, Expo, CocoaPods, Homebrew, HuggingFace, Puppeteer) to free disk space. Use when the user is low on disk, wants to find what's eating storage, or asks to clean dev/build caches. Reports sizes first and never deletes risky data (Archives, SDK runtimes, simulator devices) without explicit confirmation.
---

# Clean up dev cache

Helps a macOS developer reclaim disk space from regenerable caches. **Report first,
delete only with explicit confirmation. Never touch user data.**

## How to run

A ready-made script lives next to this file: `cleanup-cache.sh`.

1. **Report only** (default — measures, deletes nothing):
   ```bash
   bash ~/.claude/skills/cleanup-dev-cache/cleanup-cache.sh
   ```
   Show the user the output, sorted largest-first, and point out the biggest wins.

2. **Clean the safe caches** (prompts before each deletion):
   ```bash
   bash ~/.claude/skills/cleanup-dev-cache/cleanup-cache.sh --clean
   ```
   Add `-y` to skip the per-item prompts once the user has agreed.

## What's SAFE to auto-clear (all regenerate on next install/run)
Yarn cache, npm cache, Xcode DerivedData, Expo cache, CocoaPods cache, Homebrew
cache, HuggingFace cache, Puppeteer Chromium, go-build cache.

## What needs HUMAN REVIEW (report only — never auto-delete)
- **Xcode Archives** — signed release builds; needed to symbolicate App Store
  crash reports. Keep unless the user confirms they don't need them.
- **iOS DeviceSupport** — per-iOS-version debug symbols. Delete only versions the
  user no longer debugs on.
- **Simulator devices** (`~/Library/Developer/CoreSimulator/Devices`) — delete
  individual unused devices by UDID; keep the user's daily driver. Use
  `xcrun simctl delete <UDID>`. `xcrun simctl delete unavailable` only removes
  devices whose runtime is already missing, so it does nothing when all runtimes
  are installed.
- **SDK runtimes** (`xcrun simctl runtime list` / `xcrun simctl runtime delete <id>`)
  — these are the multi-GB iOS SDK images. Deleting one means re-downloading it
  later. Only delete runtimes the user explicitly says they don't use.

## Workflow
1. Run the report. Summarize the biggest offenders for the user.
2. For SAFE items, offer to run `--clean`.
3. For REVIEW items, list them with sizes and let the user choose what to delete —
   then run the specific `simctl` / `rm` commands they approve. Don't batch-delete
   simulator devices or runtimes without confirming which to keep.
