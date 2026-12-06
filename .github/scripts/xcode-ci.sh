#!/usr/bin/env bash
# Builds a Swift package for the iOS Simulator and runs its tests, if it has any.
# Usage: .github/scripts/xcode-ci.sh build|test
set -euo pipefail

action="${1:-build}"

# SwiftPM makes a "<Package>-Package" scheme when a package has several products;
# use it when present, otherwise the first scheme.
scheme=$(xcodebuild -list -json | jq -r '
  (.workspace // .project).schemes as $s
  | ([$s[] | select(endswith("-Package"))] + $s)[0]')
echo "Scheme: $scheme"

common=(-scheme "$scheme" -skipPackagePluginValidation -skipMacroValidation CODE_SIGNING_ALLOWED=NO)

case "$action" in
  build)
    # Apple-silicon runners only need the arm64 simulator slice.
    xcodebuild build "${common[@]}" -destination 'generic/platform=iOS Simulator' ARCHS=arm64
    ;;
  test)
    if [ ! -d Tests ]; then
      echo "No Tests folder; skipping tests."
      exit 0
    fi
    device=$(xcrun simctl list devices available -j | jq -r '
      [.devices | to_entries[] | select(.key | contains("iOS")) | .value[]
       | select(.name | startswith("iPhone"))][0].udid')
    echo "Simulator: $device"
    xcodebuild test "${common[@]}" -destination "id=$device"
    ;;
  *)
    echo "Unknown action: $action" >&2
    exit 1
    ;;
esac
