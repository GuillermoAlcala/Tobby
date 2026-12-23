import SwiftUI
import PhotosUI
import Vision

// 1. Modelo de datos que se llenará automáticamente
struct FichaPerro {
    var raza: String = ""
    var confianza: String = ""
    var tamano: String = ""
    var energia: String = ""
    var cuidados: String = ""
}

struct Test_SwiftUIView: View {
    @State private var itemSeleccionado: PhotosPickerItem?
    @State private var imagenPerro: UIImage?
    @State private var ficha = FichaPerro()
    @State private var analizando = false
    
    // Estado para abrir la cámara
    @State private var mostrarCamara = false
    
    var body: some View {
        NavigationStack {
            Form {
                // SECCIÓN 1: Foto y botones
                Section {
                    if let imagen = imagenPerro {
                        Image(uiImage: imagen)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 250)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    } else {
                        ContentUnavailableView(
                            "Sin foto",
                            systemImage: "pawprint.fill",
                            description: Text("Sube o toma una foto de tu perrito")
                        )
                    }
                    
                    HStack {
                        // Botón Galería (Nativo de SwiftUI)
                        PhotosPicker(selection: $itemSeleccionado, matching: .images) {
                            Label("Galería", systemImage: "photo")
                        }
                        .buttonStyle(.bordered)
                        
                        Spacer()
                        
                        // Botón Cámara
                        Button {
                            mostrarCamara = true
                        } label: {
                            Label("Cámara", systemImage: "camera")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
                
                // SECCIÓN 2: Formulario autollenado
                Section("Información Detectada") {
                    if analizando {
                        HStack {
                            ProgressView()
                            Text("Analizando perrito...")
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        TextField("Raza / Especie", text: $ficha.raza)
                        TextField("Precisión", text: $ficha.confianza)
                        TextField("Tamaño estimado", text: $ficha.tamano)
                        TextField("Nivel de energía", text: $ficha.energia)
                        TextField("Cuidados", text: $ficha.cuidados, axis: .vertical)
                    }
                }
            }
            .navigationTitle("Escáner Canino")
            // Detectar cuando se elige foto de galería
            .onChange(of: itemSeleccionado) { _, nuevoItem in
                Task {
                    if let data = try? await nuevoItem?.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        imagenPerro = uiImage
                        analizarImagen(uiImage)
                    }
                }
            }
            // Hoja modal para la cámara
            .sheet(isPresented: $mostrarCamara) {
                CamaraView { imagenCapturada in
                    imagenPerro = imagenCapturada
                    analizarImagen(imagenCapturada)
                }
            }
        }
    }
    
    // 2. Lógica de reconocimiento con Vision
    func analizarImagen(_ imagen: UIImage) {
        guard let cgImage = imagen.cgImage else { return }
        analizando = true
        
        // Usamos el clasificador nativo de Apple (no requiere archivos extra para probar)
        let request = VNClassifyImageRequest { request, error in
            DispatchQueue.main.async {
                analizando = false
                guard let resultados = request.results as? [VNClassificationObservation],
                      let top = resultados.first else { return }
                
                let porcentaje = Int(top.confidence * 100)
                ficha.raza = top.identifier.replacingOccurrences(of: "_", with: " ").capitalized
                ficha.confianza = "\(porcentaje)%"
                
                // Llenado de atributos según la raza detectada
                completarAtributos(para: ficha.raza)
            }
        }
        
        DispatchQueue.global(qos: .userInitiated).async {
            let handler = VNImageRequestHandler(cgImage: cgImage)
            try? handler.perform([request])
        }
    }
    
    // 3. Base de conocimiento (Aquí puedes conectar un JSON local o una API como Gemini)
    func completarAtributos(para raza: String) {
        let razaLower = raza.lowercased()
        
        if razaLower.contains("golden") || razaLower.contains("retriever") {
            ficha.tamano = "Grande (25 - 34 kg)"
            ficha.energia = "Alta - Requiere ejercicio diario"
            ficha.cuidados = "Cepillado frecuente por doble capa de pelo y socialización activa."
        } else if razaLower.contains("chihuahua") {
            ficha.tamano = "Miniatura (1.5 - 3 kg)"
            ficha.energia = "Media - Juguetón en interiores"
            ficha.cuidados = "Proteger del frío y cuidar higiene dental."
        } else if razaLower.contains("pug") || razaLower.contains("bulldog") {
            ficha.tamano = "Pequeño / Mediano (6 - 14 kg)"
            ficha.energia = "Baja - Propenso a golpe de calor"
            ficha.cuidados = "Limpiar pliegues faciales y evitar ejercicio intenso en horas de calor."
        } else {
            ficha.tamano = "Por definir (Mestizo o raza no catalogada)"
            ficha.energia = "Media"
            ficha.cuidados = "Chequeos veterinarios regulares, hidratación y paseos diarios."
        }
    }
}

// 4. Adaptador sencillo de UIKit para usar la cámara en SwiftUI
struct CamaraView: UIViewControllerRepresentable {
    var alCapturar: (UIImage) -> Void
    @Environment(\.dismiss) var dismiss
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator { Coordinator(self) }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: CamaraView
        init(_ parent: CamaraView) { self.parent = parent }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.alCapturar(image)
            }
            parent.dismiss()
        }
    }
}
