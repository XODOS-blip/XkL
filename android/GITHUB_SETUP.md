# GitHub setup — AuroraStore Android

This repository contains the existing Android/Kotlin Aurora Store source plus a GitHub Actions workflow.

## Create the repository
1. Create a **separate** GitHub repository named `AuroraStore-Android`.
2. Keep the repository visibility and licensing consistent with the upstream project's GPL-3.0-or-later license and notices.
3. Upload/push the contents of this folder to the repository's `main` branch.
4. Open **Actions**. The workflow runs `ktlintCheck` and `assembleVanillaDebug` on pushes and pull requests.
5. Download the APK from the completed workflow run's **Artifacts** section.

## Important
- CI is an automated check, not a guarantee of zero defects. Review the Actions log if a build fails.
- The workflow creates a **debug/test APK**, not a production release. Do not distribute it as an official signed release.
- For a release build, configure a private signing keystore using GitHub Actions Secrets and a protected release workflow. Never commit signing passwords or private release keys.
- The upstream Android app is a Google Play client. Preserve the upstream disclaimer, policy, license, attribution, and app identity unless you have the rights and a reviewed plan to change them.
- GitHub Actions hosted macOS runners are not needed for this Android build.
