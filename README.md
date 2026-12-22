# AuroraStore — Android + iOS

Repositorio único para mantener las dos versiones de AuroraStore y compilar ambas en paralelo con GitHub Actions.

## Estructura

- `android/`: aplicación Android existente basada en Kotlin, Gradle y Jetpack Compose.
- `ios/`: aplicación iOS basada en SwiftUI con catálogo de proyectos.
- `.github/workflows/build.yml`: pipeline que ejecuta los trabajos Android e iOS en paralelo en cada push, pull request o ejecución manual.

## Compilación automática

En GitHub, abre **Actions** y selecciona **AuroraStore - Android + iOS**. Los trabajos se ejecutan de forma independiente y simultánea:

1. **Android**: comprueba formato Kotlin, ejecuta pruebas unitarias y genera el APK `vanillaDebug`.
2. **iOS**: compila la aplicación para el simulador de iOS sin firma de distribución.

Los resultados aparecen como artefactos descargables en la ejecución de Actions. El artefacto iOS es para simulador; para distribuir en iPhone real o App Store se necesita firma y certificados de Apple.

## Compilación local

### Android

Requiere JDK 21 y Android SDK compatible con `compileSdk 37`.

```bash
cd android
./gradlew ktlintCheck testVanillaDebugUnitTest assembleVanillaDebug
```

### iOS

Requiere macOS y Xcode.

```bash
xcodebuild -project ios/AuroraStore.xcodeproj \
  -scheme AuroraStore \
  -sdk iphonesimulator \
  -configuration Debug \
  -destination 'generic/platform=iOS Simulator' \
  CODE_SIGNING_ALLOWED=NO build
```

## Créditos de este proyecto

- Identificador del creador/maintainer: **XODOS-blip**
- Nombre conocido: **Raúlersito**
- Nombre: **Raúl Parra**
- Responsabilidad declarada: creación y mantenimiento de esta adaptación, integración y compilación del proyecto.

Se conservan los avisos de copyright, licencias y atribuciones que ya formaban parte del código Android original. No se eliminan ni se reasignan derechos de autor de terceros.

## Estado y limitaciones

El workflow automatiza las dos compilaciones, pero ningún sistema puede prometer que todo cambio futuro estará libre de errores. Si una comprobación falla, GitHub Actions mostrará el paso y el registro exacto. La versión iOS actual es una base de catálogo SwiftUI; no instala APK ni aplicaciones iOS de terceros. La instalación/distribución iOS requiere los mecanismos permitidos por Apple.
