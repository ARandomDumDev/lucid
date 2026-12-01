# lucid

Your phone is dreaming.

## What it is

Lucid is a jailbreak compatibility research explorer with an in-app virtual
device simulation. It does not execute exploits, jailbreak the host device,
or modify MobileGestalt.
 
  # boring legal stuff
App-selection tiles use SF Symbols
because redistribution permission for those apps' artwork was not
clear. Package-manager icon attributions and licenses are in
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and in [LICENSES](LICENSES).

## Build an IPA

The **Build iOS preview** GitHub Actions workflow runs on pull requests
to `main`, pushes to `main`, and can also be started manually. It uses
the macOS 26 runner's default Xcode 26 toolchain, builds for iOS 26, and
publishes `Lucid-unsigned.ipa` as the `lucid-unsigned-ipa` workflow
artifact.

The IPA is unsigned and is not ready to install on a device without
appropriate signing.

## Compatibility research data

The explorer loads `Data/CompatibilityCatalog.json` as a bundled local
dataset. Public iOS version/build records are sourced from the
[Apple version history dataset](https://github.com/gordey4doronin/apple-version-history/blob/main/ios-version-history.json).
Cross-check release notices with [Apple security releases](https://support.apple.com/en-us/100100).
That feed omits beta releases and may not include every historical point release. Project compatibility, device support,
chip support, licenses, and maintenance details remain unverified unless
an explicit compatibility record is added; unverified records cannot
start a Dream simulation. Simulations update and persist only in Lucid
and never execute an exploit or modify the host device.
