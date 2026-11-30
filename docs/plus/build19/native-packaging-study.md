# Build 19 native library packaging study

The release comparison uses version 1.0.1-plus.19. The control was built at `a67e56fd`. The candidate was built at `beaab015`, the test merge of `c714a5ea` into that same base. The Gradle packaging setting was the only source change. [Control run](https://github.com/Mohammed4421/NuvioMobile/actions/runs/45892942454) · [Candidate run](https://github.com/Mohammed4421/NuvioMobile/actions/runs/46178119592)

| ABI | Extracted control APK (bytes) | Direct-loading candidate APK (bytes) |
| --- | ---: | ---: |
| arm64-v8a | 58,583,915 | 88,484,715 |
| armeabi-v7a | 56,957,845 | 81,005,461 |
| x86 | 59,075,309 | 92,125,933 |
| x86_64 | 59,984,684 | 96,860,972 |

All eight APKs matched their artifact's SHA-256 manifest. Each contained 21 native libraries. The controls deflated all 21 and the candidates stored all 21 uncompressed. Within each ABI pair, the ZIP entries had identical uncompressed sizes and CRCs except for the Android manifest and the revision metadata.

Android Build Tools 35.0.0 `zipalign -c -P 16 4` succeeded on all four candidate release APKs. All ELF load segments in the arm64-v8a and x86_64 candidates had alignment of at least 16,384 bytes. The original candidate's CI also passed the Android 9 emulator update check.

To repeat the packaging experiment, build the same revision and variant twice with `-I .github/plus/native-packaging-study.init.gradle`, once with `-Pnuvio.legacyNativePackaging=true` and once with `-Pnuvio.legacyNativePackaging=false`. The standard build uses extracted packaging.

The debug comparison built both universal APKs in one job at `96290267`. The control APK was 157,490,612 bytes and the candidate was 274,303,080 bytes. Each contained 84 native libraries. The candidate passed the 16 KiB ZIP alignment check. The emulator measured the installed code directory with `du -sk` immediately after installing each layout. These figures cover the universal debug APK on x86_64. The split arm64 release APK still needs an installation measurement on a phone. [Debug build and device results](https://github.com/Mohammed4421/NuvioMobile/actions/runs/46392938026)

| Emulator API | Extracted control (KiB) | Direct-loading candidate (KiB) |
| --- | ---: | ---: |
| 28 | 214,020 | 267,892 |
| 34 | 214,120 | 267,908 |
| 36 | 214,120 | 267,748 |

On APIs 34 and 36, the in-place upgrade retained the app-data marker and the playback suite passed. The first API 28 run recorded both sizes, then stopped because `run-as` could not execute the marker check's `test` command. The study now checks the marker with `ls` on all versions.
