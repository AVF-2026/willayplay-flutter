# Cómo preparar y compilar WillayPlay en Windows

## Requisitos
1. Instalar Flutter SDK siguiendo la guía oficial: https://docs.flutter.dev/get-started/install/windows
2. Instalar Android Studio y Android SDK.
3. En Android Studio, instalar Android SDK Platform, Build-Tools y Platform-Tools.
4. Aceptar licencias con `flutter doctor --android-licenses`.
5. Comprobar el entorno con `flutter doctor`.

## Abrir el proyecto
1. Extraer `WillayPlay_Prototipo_Flutter_v0.3.zip`.
2. Abrir PowerShell en la carpeta `willayplay_flutter`.
3. Ejecutar:

```powershell
flutter create --platforms=android .
flutter pub get
flutter run
```

El comando `flutter create --platforms=android .` genera los archivos nativos Android que no se incluyen en este paquete fuente.

## Compilar APK de prueba

```powershell
flutter build apk --debug
```

Archivo esperado:
`build\app\outputs\flutter-apk\app-debug.apk`

## Compilar APK de distribución

```powershell
flutter build apk --release
```

Antes de distribuir, configurar firma de lanzamiento (keystore), nombre de paquete definitivo, icono, versión y política de privacidad.

## Añadir las voces humanas
Copiar los MP3 autorizados a `assets/audio/es/` con los nombres indicados en `docs/Guion_Grabacion_Josefa_01.md`. Luego:

```powershell
flutter pub get
flutter build apk --release
```

La carpeta `assets/audio/qu/` queda reservada para la adaptación de quechua de Cajamarca, una vez revisada por hablantes competentes. La selección de quechua en esta versión muestra avisos de contenido en preparación; no debe interpretarse como una traducción validada.

## Pruebas antes de usar con niños
- Instalar en al menos un teléfono Android de gama baja y otro de gama media.
- Probar orientación, tamaños de pantalla, botones, navegación y reproducción de audio.
- Confirmar que no hay desbordamientos ni enlaces externos.
- Probar el uso sin Internet.
- Realizar una prueba acompañada con docentes y familias, con autorizaciones correspondientes.
