# Sample Projects

Este directorio contiene esqueletos de código para las plataformas propuestas.

## Desktop (JavaFX)

- `Main.java` lanza una ventana construida con `dashboard.fxml`.
- `DashboardController.java` maneja la lógica mínima.

Para compilar y ejecutar:
```bash
javac -d out samples/desktop/*.java
java -cp out Main
```

## Mobile (Flutter)

- `pubspec.yaml` configura el proyecto básico.
- `lib/main.dart` contiene un `Scaffold` con navegación inferior y FAB.

Para lanzar el emulador:
```bash
cd samples/mobile
flutter pub get
flutter run
```

Estos ejemplos ilustran la estructura y pueden servir como punto de partida para desarrollar las interfaces según los wireframes y plantillas de Figma.