# AuroraStore for iOS — Catalog starter

This is a **separate, native SwiftUI iOS catalog starter** for the AuroraStore concept. It is intentionally not a port of the Android APK installer.

## Current scope
- SwiftUI catalog screen with search and category filtering.
- Example catalog entries that open official project pages.
- iOS 17+ target, iPhone and iPad layout.
- GitHub Actions workflow that builds for the iOS Simulator on a macOS runner.

## Important iOS limitations
This starter does not install Android APK files and does not implement an alternative iOS app store or sideloading service. iOS app distribution is governed by Apple's platform rules and varies by region and distribution method. The current sample entries are placeholders, not a live or vetted app feed.

## GitHub setup
1. Create a separate repository named `AuroraStore-iOS`.
2. Push the contents of this folder to `main`.
3. Open **Actions** to run the iOS Simulator build.
4. To publish/distribute an iOS app, configure the required Apple Developer account, signing, provisioning, and the distribution route allowed for your region. Do not commit certificates or private keys.

## Local build
Open `AuroraStore.xcodeproj` in Xcode on macOS, select an iOS Simulator, and build the `AuroraStore` scheme.

This is a starter implementation. The GitHub workflow checks compilation; it does not certify App Store acceptance or guarantee zero defects.

## Pantalla de presentación y créditos

Al iniciar la aplicación se muestra una pantalla breve de presentación con los créditos indicados por el propietario del proyecto: **XODOS-blip**, conocido como **Raúlersito / Raúl Parra** — creador del proyecto y responsable de compilación.
