# WillayPlay — Paquete de proyecto v0.3

Aplicación educativa Android para niños de 5 años. Proyecto fuente Flutter con inicio, selector de idioma, biblioteca, cuento interactivo de seis escenas, actividad de comprensión y juego de secuencias.

## Incluye
- Código fuente Flutter en `lib/main.dart`.
- Reproducción de audio preparada con `audioplayers`.
- Cuento interactivo: Josefa, la llamita aventurera.
- Guion para grabaciones humanas en español.
- Carpetas de audio en español y reservadas para quechua de Cajamarca.
- Guías para familias y docentes.
- Orientaciones de privacidad y accesibilidad.
- Instrucciones para generar los archivos nativos Android y compilar en Windows.
- Imagen promocional de referencia.

## Estado real
Este es un **paquete de código fuente**, no un APK compilado ni una aplicación certificada en dispositivos. Este entorno no dispone de Flutter SDK/Android SDK para ejecutar la compilación ni pruebas en un teléfono.

No se incluyen grabaciones humanas reales. Deben grabarse con autorización de los narradores y copiarse a `assets/audio/es/`. La versión quechua de Cajamarca está pendiente de adaptación y validación por hablantes competentes; la interfaz informa claramente que está en preparación.

## Compilar
Seguir `docs/INSTRUCCIONES_COMPILAR_WINDOWS.md`. Resumen:

```powershell
flutter create --platforms=android .
flutter pub get
flutter run
flutter build apk --debug
```

## Próximos requisitos para una publicación real
1. Grabar y revisar los audios humanos.
2. Validar guion y contenidos con docentes de Educación Inicial.
3. Validar adaptación al quechua de Cajamarca con hablantes competentes.
4. Sustituir los emojis provisionales por ilustraciones originales optimizadas por escena.
5. Configurar icono, identificador de paquete, firma y política de privacidad.
6. Ejecutar pruebas de usabilidad, accesibilidad y funcionamiento offline.
