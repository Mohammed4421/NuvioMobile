#!/usr/bin/env bash
# Run on the disposable debug emulator before the regular playback suite.
set -euo pipefail
aapt2="$(find "${ANDROID_HOME}/build-tools" -name aapt2 | sort -V | tail -1)"
package="$("${aapt2}" dump packagename device-test/control.apk)"
[[ -n "${package}" && "${package}" != com.nuvio.app.plus ]]
for layout in control debug-app; do
    bash .github/plus/adb-install.sh -r "device-test/${layout}.apk"
    apk_path="$(adb shell pm path "${package}" | tr -d '\r' | sed -n 's/^package://p')"
    [[ "${apk_path}" == /data/app/*/base.apk ]]
    adb root >/dev/null
    adb wait-for-device
    size="$(adb shell du -sk "${apk_path%/base.apk}" | tr -d '\r')"
    echo "${LABEL} ${layout} installed code directory (KiB): ${size}"
    if [[ "${layout}" == control ]]; then
        adb shell run-as "${package}" touch files-build19-upgrade-marker
    else
        adb shell run-as "${package}" ls -l files-build19-upgrade-marker >/dev/null
    fi
done
