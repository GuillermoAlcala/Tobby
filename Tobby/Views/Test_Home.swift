//
//  Test_Home.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 06/12/26.
//

import SwiftUI
import SwiftData
import _PhotosUI_SwiftUI


struct Test_Home: View {
    
    @AppStorage("isDark") private var isDark: Bool = false
    @Query(sort: \ModelRowDog.name,order: .reverse) private var dataDog: [ModelRowDog]
    @Environment(\.modelContext) private var modelContext
    
    
    
    let RowTobbyButtons = [
        CustomButtons(title: "Take a photo", icon: "camera", color: .indigo, action: .takePhoto),
        CustomButtons(title: "Upload photo", icon: "square.and.arrow.up", color:.pink, action: .uploadPhoto)
    ] // se usa para mostrar el botón en el toolbar.
    
    
    @State private var isPresented: Bool = false
    @State private var dogs = [
        RowDog(name: "Tobby", breed: "Chihuahua", birthDate: .now, sex: "Macho", weight: 1.5, size: "Pequeño", color: "Café")
    ]
    @State private var isButtonSelected: DestinationsButtonsEnum?
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var selectedImage: UIImage? // Aquí guardarás la imagen

    var body: some View {
        NavigationStack {
            List {
                ForEach(dogs) { pet in
                    NavigationLink(value: pet){
                        DogCard(pet: pet)
                            .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                    }
                    
                }
                // MARK: - PRUEBA
                .onDelete { indexSet in
                    dogs.remove(atOffsets: indexSet)
                }
            }
            .navigationDestination(for: RowDog.self){ pet in
                PetDetailView(RowDog: pet)
                
                
            }
            .listStyle(.plain)
            .navigationTitle("Tobby")
            .navigationBarTitleDisplayMode(.large)
            .toolbar(content: {
                Menu("", systemImage: "plus"){
                    ForEach(RowTobbyButtons){ rows in
                        DesignButton(title: rows.title,
                                     icon: rows.icon,
                                     color: rows.color,
                                     action: {
                            // se agrega la conexión para los botones controlados mediante un enum
                            isButtonSelected = rows.action
                        })
                        
                    }
                }
            })
        }
            .overlay(content: {ContentUnavailable})
//            .sheet(isPresented: $isPresented){
//                GetPhotoView()
//                    .presentationDetents([.medium])
//                
//            }
            .sheet(item: $isButtonSelected){ item in
                item.ToolbarDestinations
                    .presentationDetents([.medium])
            }
    }

    // MARK: - Toggle Modo Oscuro
    @ViewBuilder
    private var DarkModeToggle: some View {
        Button("", systemImage: isDark ? "moon.fill" : "sun.min") {
            withAnimation(.easeInOut(duration: 0.3)) {
                isDark.toggle()
            }
        }
        .foregroundStyle(isDark ? .indigo : .orange)
        .buttonStyle(.plain)
        .contentTransition(.symbolEffect(.replace))
    }
    @ViewBuilder
    private var ContentUnavailable: some View{
        if dogs.isEmpty{
            ContentUnavailableView("No data found",
                                   systemImage: "pawprint.fill",
                                   description: Text("Add your family on the plus button"))
        }
        
    }
}

#Preview {
    Test_Home()
}
