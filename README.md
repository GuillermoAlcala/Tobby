# 🐾 Tobby — Base de Conocimiento del Proyecto

> App iOS para gestionar el perfil y datos de salud de mascotas.  
> Desarrollada en **SwiftUI + SwiftData** con arquitectura orientada a componentes reutilizables.

---

## 📁 Estructura del Proyecto

```
Tobby/
├── Models/
│   ├── model.swift               → Modelo persistente con SwiftData (@Model)
│   └── CardButton.swift          → Modelo local RowDog + componentes DogCard y DogInformation
├── Views/
│   ├── TabsView.swift            → Contenedor principal con TabView
│   ├── Test_Home.swift           → Vista principal con lista de mascotas
│   ├── Profile.swift             → Configuración y ajustes del usuario
│   ├── GetPhotoView.swift        → Vista para tomar una foto con la cámara
│   ├── UploadPhotoView.swift     → Vista para subir foto desde la galería
│   ├── PetDetailsView.swift      → Detalle completo de una mascota
│   └── Test_SwiftUIView.swift    → Escáner canino con Vision Framework
├── Navigation/
│   ├── Tabs.swift                → Enum Options para controlar el TabView
│   └── DestinationsButtonsEnum.swift → Enum para controlar destinos del sheet del toolbar
├── Components/
│   ├── CustomButtons.swift       → Struct CustomButtons + DesignButton (view reutilizable)
│   └── Functions&Extensions.swift → ViewModifiers y extensiones globales
└── Examples/
    └── ButtonDestinationExamples.swift → Comparativa de 3 patrones para controlar sheets
```

---

## 🗂 Modelos de Datos

### `ModelRowDog` — Modelo persistente (SwiftData)

```swift
@Model
final class ModelRowDog {
    var id: UUID
    var name: String
    var breed: String
    var birthDate: Date
    var sex: String
    var weight: Double
    var size: String
    var color: String

    @Attribute(.externalStorage)
    var photoData: Data?
}
```

- Usa `@Model` de SwiftData para persistencia automática.
- `photoData` usa `.externalStorage` para no guardar datos binarios grandes en la base de datos directamente.
- Se consulta con `@Query` en las vistas.

---

### `RowDog` — Modelo local (sin persistencia)

```swift
struct RowDog: Identifiable, Hashable {
    var id = UUID()
    let name, breed, sex, size, color: String
    let birthDate: Date
    let weight: Double
}
```

- Se usa en vistas que aún no están conectadas a SwiftData.
- Conforma `Identifiable` y `Hashable` para usarse en `List`, `ForEach` y `NavigationLink`.

---

## 🧭 Navegación

### `Options` — Enum para el TabView

```swift
enum Options: String, CaseIterable, Identifiable {
    case home, directory, profile
}
```

- Cada `case` define su icono (`icons`) y su vista de destino (`Destinations`).
- `TabsView` itera sobre `Options.allCases` para construir las tabs automáticamente.
- Agregar una nueva tab = agregar un `case` al enum.

**Patrón:**
```
Options.allCases → TabView → case.Destinations → Vista correspondiente
```

---

### `DestinationsButtonsEnum` — Enum para sheets del toolbar

```swift
enum DestinationsButtonsEnum: String, CaseIterable, Identifiable {
    case uploadPhoto = "Upload photo"
    case takePhoto   = "Take a photo"
}
```

- Cada `case` define su vista de destino en la propiedad `ToolbarDestinations`.
- Se usa con `.sheet(item:)` en `Test_Home`.
- Agregar una nueva acción al toolbar = agregar un `case` al enum.

**Patrón:**
```
Botón tocado → isButtonSelected = rows.action → sheet(item:) → case.ToolbarDestinations
```

---

## 🖼 Vistas Principales

### `TabsView`
- Punto de entrada visual de la app.
- Usa `@AppStorage("isDark")` para aplicar `preferredColorScheme` globalmente.
- Itera `Options.allCases` con `ForEach` para construir las tabs.

---

### `Test_Home`
- Vista principal con la lista de mascotas.
- Usa `@Query` para leer datos de SwiftData.
- El toolbar tiene un `Menu` con botones definidos en `RowTobbyButtons` (array de `CustomButtons`).
- El sheet se controla con `DestinationsButtonsEnum` usando `.sheet(item:)`.
- Muestra `ContentUnavailableView` cuando la lista está vacía.

```swift
// Conexión botón → sheet
isButtonSelected = rows.action        // guarda el enum
.sheet(item: $isButtonSelected) {     // abre la vista correspondiente
    item.ToolbarDestinations
}
```

---

### `Profile`
- Muestra ajustes del usuario.
- Contiene el toggle de Dark Mode con `@AppStorage("isDark")`.
- Usa `CustomOverlay` para mostrar estado vacío.

---

### `PetDetailView`
- Recibe un `RowDog` por parámetro.
- Muestra información general y características de salud con `LabeledContent`.
- Usa `NavigationLink(value:)` desde `Test_Home` → `navigationDestination(for:)`.

---

### `GetPhotoView`
- Vista para tomar foto con la cámara.
- Tiene `DismissButtons` en el toolbar para cerrar el sheet.
- Usa `CustomOverlay` para mostrar estado vacío.

---

### `UploadPhotoView`
- Usa `PhotosPicker` nativo de SwiftUI.
- Carga la imagen seleccionada con `.loadTransferable(type: Data.self)`.
- Muestra la imagen seleccionada en un `Image(uiImage:)`.

---

### `Test_SwiftUIView` — Escáner Canino
- Permite tomar o subir una foto y analiza la raza con **Vision Framework**.
- Usa `VNClassifyImageRequest` para clasificar la imagen.
- Llena automáticamente campos de un formulario (`FichaPerro`) según la raza detectada.
- `CamaraView` es un `UIViewControllerRepresentable` que adapta `UIImagePickerController`.

---

## 🧩 Componentes Reutilizables

### `CustomButtons` — Modelo de botón del toolbar

```swift
struct CustomButtons: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
    let action: DestinationsButtonsEnum   // ← conecta con la navegación
}
```

---

### `DesignButton` — Vista de botón reutilizable

```swift
struct DesignButton: View {
    let title: String
    let icon: String
    let color: Color?
    let action: () -> Void
}
```

- Se usa dentro de `Menu` en el toolbar.
- Recibe un closure `action` para desacoplar la lógica de navegación.

---

### `DogCard` — Tarjeta visual de mascota

- Muestra foto de fondo, nombre, raza y estadísticas (peso, tamaño, color).
- Usa `LinearGradient` sobre la imagen para legibilidad del texto.
- Se adapta al `colorScheme` para ajustar la sombra en modo oscuro.

---

### `DogInformation` — Chip de dato individual

```swift
struct DogInformation: View {
    let icon: String
    let value: String
    let title: String
}
```

- Icono + valor + etiqueta en columna vertical.
- Se usa dentro de `DogCard` para mostrar las estadísticas.

---

## 🔧 Extensions y Utilidades

### `CustomOverlay` — Estado vacío reutilizable

```swift
view.CustomOverlay(title: "No data found", icon: "pawprint.fill", description: "...")
```

- Envuelve `ContentUnavailableView` en un `ViewModifier`.
- Evita repetir el código de estado vacío en cada vista.

---

### `CustomSecondaryColor` — Estilo de texto secundario

```swift
view.CustomSecondaryColor()
// equivale a: .font(.footnote).foregroundStyle(.secondary)
```

---

### `DismissButtons` — Botón de cierre estándar

```swift
struct DismissButtons: View  // muestra botón "Close" con ícono xmark
```

- Usa `@Environment(\.dismiss)` para cerrar el sheet.
- Se coloca en el `toolbar` de las vistas presentadas como sheet.

---

## 📋 Patrones Clave del Proyecto

### Patrón 1 — `Bool` simple (un solo destino)
```swift
@State private var showSheet = false

Button("Acción") { showSheet = true }
.sheet(isPresented: $showSheet) { MiVista() }
```
✅ Usar cuando hay **un único sheet** posible.

---

### Patrón 2 — `Bool` + `String` (varios destinos sin Identifiable)
```swift
@State private var selectedAction: String?
@State private var showSheet = false

Button(action) {
    selectedAction = action
    showSheet = true
}
.sheet(isPresented: $showSheet) {
    switch selectedAction {
    case "Opción A": VistaA()
    case "Opción B": VistaB()
    default: EmptyView()
    }
}
```
✅ Usar cuando los destinos vienen de Strings y no quieres extender tipos externos.

---

### Patrón 3 — `Enum Identifiable` ✅ Patrón principal del proyecto
```swift
@State private var selectedDestination: DestinationsButtonsEnum?

Button(destination.rawValue) { selectedDestination = destination }
.sheet(item: $selectedDestination) { item in
    item.ToolbarDestinations
}
```
✅ Usar cuando hay **múltiples destinos** posibles.  
✅ El enum encapsula la lógica de navegación.  
✅ Escala fácilmente: agregar destino = agregar `case`.

---

## ⚠️ Notas Técnicas

| Tema | Decisión |
|---|---|
| `String` no es `Identifiable` | No extender — usar `Bool` + `String` o un enum en su lugar |
| Persistencia | `ModelRowDog` para datos reales, `RowDog` para datos dummy/preview |
| Dark Mode | Controlado globalmente con `@AppStorage("isDark")` en `TabsView` |
| Fotos | `PhotosPicker` para galería (SwiftUI nativo), `UIImagePickerController` para cámara |
| Vision | `VNClassifyImageRequest` para clasificación de razas (no requiere modelo externo) |

---

## 🗺 Roadmap (pendiente)

- [ ] Conectar `Test_Home` a `ModelRowDog` (SwiftData) en lugar de datos dummy
- [ ] Implementar `GetPhotoView` con captura de cámara real
- [ ] Conectar `Test_SwiftUIView` al flujo principal de creación de mascota
- [ ] Persistir foto en `ModelRowDog.photoData`
- [ ] Completar sección de Medical/Directory (`MedicalView`)

---

*Última actualización: Diciembre 2026*
