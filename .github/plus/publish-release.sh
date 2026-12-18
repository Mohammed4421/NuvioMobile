#!/usr/bin/env bash
# Publishes tested APKs as release custom-<build>. Usage: publish-release.sh <build> <sha> <dir> [note]
# The release notes come from the top section of CHANGELOG.md, which must be the "## Next build"
# section (what changed since the last published build); it is published as "Build <build>".
# Refused, so a build never goes out with wrong notes: no "## Next build" section on top, or the
# same section the previous release was published with (its SHA-256 is kept in the notes).
# After publishing, rename the section to "## Build <build> — …" and start a new "## Next build".
set -euo pipefail
channel="${PLUS_CHANNEL:-stable}"
if [[ "${1:-}" != --check-notes ]]; then
  build="$1"; sha="$2"; dir="$3"; note="${4:-}"
  [[ "${build}" =~ ^[0-9]+$ ]] || { echo "::error::Build number '${build}' is not a number"; exit 1; }
  tag="custom-${build}"
  # The name the release is shown with (release-names.json), e.g. "15.5 (build 16)"; the tag stays custom-<build>.
  name="$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1])).get(sys.argv[2], ""))' \
    "$(dirname "$0")/release-names.json" "${build}" 2>/dev/null || true)"
  shown="build ${build}"; heading_name="Build ${build}"
  if [[ -n "${name}" ]]; then shown="${name} (build ${build})"; heading_name="Build ${name} (build ${build})"; fi
  [[ "${channel}" == beta ]] && tag="custom-${build}-beta"
  if gh release view "${tag}" --repo "${GITHUB_REPOSITORY}" > /dev/null 2>&1; then
    echo "${tag} is already published."
    exit 0
  fi
fi
section="$(awk '/^## /{n++} n==1' CHANGELOG.md)"
heading="$(head -n 1 <<< "${section}")"
if [[ "${heading}" != "## Next build"* ]]; then
  echo "::error::CHANGELOG.md must start with a '## Next build' section describing this build (found: '${heading:-nothing}'). Nothing is published."
  exit 1
fi
fingerprint="$(printf '%s' "${section}" | sha256sum | cut -c1-64)"
previous="$(bash "$(dirname "$0")/previous-release.sh")" \
  || { echo "::error::Could not read the published releases to compare the notes. Nothing is published."; exit 1; }
if [[ -n "${previous}" ]]; then
  previous_body="$(gh release view "${previous}" --repo "${GITHUB_REPOSITORY}" --json body --jq .body)"
  if [[ "${previous_body}" == *"changelog-section: ${fingerprint}"* ]]; then
    echo "::error::The '## Next build' section of CHANGELOG.md is the one ${previous} was published with. Rename it to '## Build …' and describe what changed since. Nothing is published."
    exit 1
  fi
fi
if [[ "${1:-}" == --check-notes ]]; then
  echo "Release changelog is ready for ${channel}."
  exit 0
fi
{
  echo "Unofficial build of Nuvio Mobile with subtitle and download improvements."
  echo
  echo "**Install:** \`NuvioPlus-build${build}-arm64-v8a.apk\` fits most phones and tablets. Needs Android 9 or later."
  echo
  echo "**From build 13 or later:** update in the app (Settings › Updates) or install this APK over it; your data is kept."
  echo
  echo "**From build 12 or earlier:** the signing key changed with build 13 (the old one was public). The old app's updater cannot install this build: download the APK here once and install it over the old app, without uninstalling it. On Android 9 and later your data is kept, and the app's updater works again from then on."
  echo
  echo "**Android 7 and 8** cannot install this build (it needs Android 9 or later) and stay on build 12."
  echo
  echo "<details dir=\"rtl\"><summary>التثبيت والتحديث بالعربية</summary>"
  echo
  echo "- الملف المناسب لأغلب الجوالات والأجهزة اللوحية: \`NuvioPlus-build${build}-arm64-v8a.apk\`، ويحتاج أندرويد 9 أو أحدث."
  echo "- **من البناء 13 أو أحدث:** حدّث من داخل التطبيق (الإعدادات › التحديثات) أو ثبّت هذا الملف فوقه، وتبقى بياناتك."
  echo "- **من البناء 12 أو أقدم:** تغيّر مفتاح التوقيع مع البناء 13 لأن المفتاح القديم كان مكشوفًا، فمحدّث التطبيق القديم لا يستطيع تثبيت هذا البناء. نزّل الملف من هذه الصفحة مرة واحدة وثبّته فوق التطبيق القديم دون حذفه؛ على أندرويد 9 وأحدث تبقى بياناتك، وبعدها يعمل التحديث من داخل التطبيق."
  echo "- **أندرويد 7 و8** لا يستطيعان تثبيت هذا البناء ويبقيان على البناء 12."
  echo
  echo "</details>"
  [[ "${channel}" == beta ]] && echo && echo "**Beta:** built from the \`plus-beta\` branch with a Nuvio beta. Offered in the app only on the Beta update channel."
  if [[ -n "${note}" ]]; then echo; echo "${note}"; fi
  echo
  # "## Next build (anything) — title" becomes "### Build <build> — title".
  sed -E "1s/^## Next build( \([^)]*\))?/### ${heading_name}/" <<< "${section}"
  echo
  echo "### Checks passed before publishing"
  cat "${dir}"/checks*.md 2>/dev/null || true
  echo
  echo "Full list: [CHANGELOG.md](https://github.com/${GITHUB_REPOSITORY}/blob/${sha}/CHANGELOG.md) · Commit: ${sha::7}"
  echo
  echo "<!-- changelog-section: ${fingerprint} -->"
} > release-notes.md
if [[ "${channel}" == beta ]]; then
  # Beta builds are pre-releases: only the Beta update channel offers them.
  gh release create "${tag}" "${dir}"/*.apk --repo "${GITHUB_REPOSITORY}" --target "${sha}" \
    --title "Nuvio Plus · ${shown} (beta)" --notes-file release-notes.md --prerelease --latest=false
else
  gh release create "${tag}" "${dir}"/*.apk --repo "${GITHUB_REPOSITORY}" --target "${sha}" \
    --title "Nuvio Plus · ${shown}" --notes-file release-notes.md --latest
fi
