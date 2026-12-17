# NFS Most Wanted Android (For NVIDIA Shield TV) and Native Controller Support

A personal-use Android project for running and modifying **Need for Speed: Most Wanted** (package: `com.ea.games.nfs13_row`), with a focus on NVIDIA Shield TV and native game-controller input.

## Repository contents

- `.github/workflows/build.yml` — GitHub Actions build, signing and release workflow.
- `build.sh` — decodes a supplied base APK, applies the project patches, rebuilds, aligns and signs it.
- `patches/` — Android activity patches and Smali additions, including the controller input bridge.
- `tools/logs.sh` — helper for pulling or clearing game logs from a connected rooted Android device.

This repository contains the project's modification and build code. The original game APK and expansion data are not part of the source tree.

## Expansion data (OBB)

The existing **v1.0** GitHub Release contains the expansion-data OBB:

`main.1003128.com.ea.games.nfs13_row.obb`

Keep large OBB data as a Release asset rather than committing it to Git history. The OBB is intended for the owner's personal use; do not redistribute it. For a private personal archive, set this repository's visibility to **Private** in GitHub settings.

## Building

Supply your own legally obtained base APK. The GitHub Actions workflow expects a `base-apk` Release containing an APK asset, plus the signing secrets `KEYSTORE_B64`, `KS_PASS`, and `KS_ALIAS`.

Local build:

```bash
BASE_APK=/path/to/your/base.apk ./build.sh
./build.sh --clean
```

Requirements: Apktool, `zipalign`, `apksigner`, `keytool`, and JDK 17 or newer.

On Termux, install the available packages with:

```bash
pkg install apktool zipalign apksigner openjdk-17
```

Optional environment variables: `BASE_APK`, `OUT_DIR`, `KS`, `KS_ALIAS`, `KS_PASS`, and `TAG`.

Place additional or modified Smali files under `patches/smali/`, mirroring the decoded APK's Smali directory structure.

## NVIDIA Shield TV and controller support

The project includes controller-related Smali code under `patches/smali/com/ea/ironmonkey/`. The intended target is Android TV use with native controller input. Actual compatibility should be validated on the target Shield TV hardware and controller after installing a build.

## Personal-use notice

This is a personal modification/build workspace. You must provide your own game installation files and comply with the applicable game/software licence. Do not use this repository to redistribute copyrighted game files.
