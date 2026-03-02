# Figma Template: App Móvil Clientes

Plantilla base para la aplicación Flutter (iOS/Android) con fluidez y componentes móviles.

## 1. Frame inicial

- Tamaño: 360×640 (Android mdpi) y duplicar para iPhone 13 (390×844).
- Activar grilla de 8px (sistema de espaciado "8pt").
- Añadir layout para móviles de 3 columnas (120px cada una) si se usan filas horizontales.

## 2. Tipografía y estilos

- `Title` 24px Bold para pantallas principales.
- `Subtitle` 16px Regular para tarjetas.
- `Body` 14px Regular para listas.
- `Caption` 12px para textos auxiliares.

## 3. Componentes clave

- **FAB**: 56×56 circular con sombra 8dp.
- **Bottom Navigation Bar**: 56px de altura, iconos 24px.
- **Card**: 16px de borde redondeado, sombra leve.
- **Gesture Area**: rectángulo transparente 48x48 para swipes.

## 4. Colores y Modo Oscuro

- **Primario**: `#0055A4`
- **Secundario**: `#FFC107`
- **Background light**: `#FFFFFF`
- **Background dark**: `#121212`
- **Texto light**: `#212121`
- **Texto dark**: `#FFFFFF`

> 💡 Añade componentes variantes para `light/dark` y utiliza `Auto Layout` para ajustar tamaño de tarjetas.

## 5. Flujos y prototipos

1. **Home → Nueva transacción** (usa el FAB expandible).
2. **Cuentas ↔ Transferir** (gesto lateral).
3. **Historial → Detalle de movimiento** (modal deslizable).

---

Guarda este archivo como plantilla `GlobalFin-Mobile-Template` y actívalo como librería para el equipo de diseño.