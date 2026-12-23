import SwiftUI
struct PetDetailView: View {
    //let pet: rowrecord
    let RowDog : RowDog
    
    var body: some View {
        List {
            Section("Información General") {
                LabeledContent("Nombre", value: RowDog.name)
                LabeledContent("Raza", value: RowDog.breed)
                LabeledContent("Nacimiento", value: RowDog.birthDate.formatted())
            }
            
            Section("Características y Salud") {
                LabeledContent("Peso", value: "\(RowDog.weight) kg")
                LabeledContent("Tamaño", value: RowDog.size)
                LabeledContent("Color", value: RowDog.color)
         //       LabeledContent("Alergias", value: RowDog.)
            }
        }
        .navigationTitle(RowDog.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
