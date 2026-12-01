# lucid

Your phone is dreaming.

## What it is

Lucid is a jailbreak compatibility research explorer with read-only local
device identification and upstream project documentation. It does not
execute exploits, jailbreak the host device, or modify MobileGestalt.
 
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
start a Dream operation. Repository documentation and some license details
are recorded for selected upstream projects, but those statements are not
exact build/device compatibility verification. Older saved virtual-preview
records are displayable and clearable; Lucid no longer runs fake progress.

## Device and upstream-project integration limits

The app reads the local hardware identifier (`hw.machine`), iOS version,
and kernel build (`kern.osversion`) where iOS makes them available. It
does not infer a chip family, inspect whether the device is jailbroken,
or enumerate a phone attached to a separate computer. An iOS app has no
documented connection to the palera1n/checkra1n macOS/Linux command-line
tools, and the other listed projects are standalone apps or research
proofs of concept rather than documented Lucid SDKs. The catalog records
their upstream statements, host requirements, and limits, but marks
their operations unavailable in Lucid.

Lucid does not write MobileGestalt, install or run jailbreaks, execute
sandbox escapes, reboot, or respring. The existing files under
`Lucid/exploits` are not part of the application target. Project release
claims are documentation summaries, not exact verified build/device
compatibility; the operation gate remains closed until exact compatibility
and a supported, safe integration are independently implemented.

The XCTest target covers mocked device inventory, missing-value handling,
and the invariant that catalogued projects are not marked as executable
integrations.
