import SwiftUI

// MARK: - Ejemplo real basado en el proyecto Tobby
// Muestra 3 formas de controlar el destino de un sheet
// usando los mismos casos de uso del proyecto.

struct ButtonDestinationExamples: View {

    // MARK: - 1. Bool simple (un solo destino)
    @State private var showTakePhoto = false

    // MARK: - 2. Bool + String (título para decidir destino)
    @State private var selectedAction: String?
    @State private var showActionSheet = false

    // MARK: - 3. Enum Identifiable (patrón real del proyecto)
    @State private var selectedDestination: DestinationsButtonsEnum?

    var body: some View {
        ScrollView {
            VStack(spacing: 40) {

                // MARK: - 1. Bool simple
                // Útil cuando solo hay un destino posible
                VStack(spacing: 15) {
                    Text("1. Bool simple — un destino")
                        .font(.headline)
                    Text("Un botón, un sheet. No necesitas saber qué abrir.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    Button("Take a photo") {
                        showTakePhoto = true
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                }
                .sheet(isPresented: $showTakePhoto) {
                    GetPhotoView()
                        .presentationDetents([.medium])
                }

                Divider()

                // MARK: - 2. Bool + String
                // Útil cuando tienes los títulos como Strings pero no quieres conformar Identifiable
                VStack(spacing: 15) {
                    Text("2. Bool + String — varios destinos")
                        .font(.headline)
                    Text("Guardas el título tocado y usas un switch para decidir qué mostrar.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    ForEach(["Take a photo", "Upload photo"], id: \.self) { action in
                        Button(action) {
                            selectedAction = action
                            showActionSheet = true
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .sheet(isPresented: $showActionSheet) {
                    switch selectedAction {
                    case "Take a photo":
                        GetPhotoView()
                            .presentationDetents([.medium])
                    case "Upload photo":
                        UploadPhotoView()
                            .presentationDetents([.medium])
                    default:
                        EmptyView()
                    }
                }

                Divider()

                // MARK: - 3. Enum Identifiable ✅ Patrón real del proyecto
                // Es la forma más limpia: el enum sabe a qué vista ir.
                VStack(spacing: 15) {
                    Text("3. Enum Identifiable — patrón del proyecto")
                        .font(.headline)
                    Text("El enum lleva la lógica de navegación dentro, como en DestinationsButtonsEnum.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    ForEach(DestinationsButtonsEnum.allCases) { destination in
                        Button(destination.rawValue) {
                            selectedDestination = destination
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.pink)
                    }
                }
                .sheet(item: $selectedDestination) { destination in
                    destination.ToolbarDestinations
                        .presentationDetents([.medium])
                }
            }
            .padding()
        }
        .navigationTitle("Button Destinations")
    }
}

#Preview {
    NavigationStack {
        ButtonDestinationExamples()
    }
}
