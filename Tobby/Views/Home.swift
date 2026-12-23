//
//  ContentView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import SwiftUI
//sample struct


struct rowrecord:Identifiable, Hashable{
    var id = UUID()
    let nombre: String
    let raza: String
    let nacimiento: String
    let peso: Double
    let alergias: String
    let tamano: String
    let color: String
    
}
struct Home: View {
    @State private var isPresented: Bool = false
    @State private var isExpanded: Bool = false
    
    
    @State private var record = [
    rowrecord(nombre: "Tobby",
          raza: "Chihuahua",
          nacimiento: "03031989",
          peso: 8,
          alergias: "Tos",
          tamano: "Chico",
          color: "Cafe")
    ]
    let RowTobbyButtons = [
        CustomButtons(title: "Add Pet ", icon: "camera", color: .indigo)
  //      CustomButtons(title: "hola", icon: "pet.carrier", color: .brown)
    ]
    var body: some View {
        NavigationStack{
               RowRecord
            
            //Toolbar
            .toolbar(content: {
                Menu("", systemImage: "plus"){
                    ForEach(RowTobbyButtons){ rows in
                        DesignButton(title: rows.title,
                                     icon: rows.icon,
                                     color: rows.color,
                                     action: {
                            isPresented = true
                            
                        })
                        
                    }
                }
            })
            .navigationTitle("Tobby")
            
        }
            .overlay(content: {ContentUnavailable})
            .sheet(isPresented: $isPresented){
                GetPhotoView()
                    .presentationDetents([.medium])
                
            }
        
        
    }
    
    @ViewBuilder
    private var ContentUnavailable: some View{
        if record.isEmpty{
            ContentUnavailableView("No data found",
                                   systemImage: "pawprint.fill",
                                   description: Text("Add your family on the plus button"))
        }
        
    }
    
    @ViewBuilder
    private var RowRecord: some View {
        
        //MARK: - 🟡 REEMPLAZAR ESTE CÓDIGO POR EL CARD_DESIGN QUE CONTIENE LA ESTRUCTURA
            List {
                Section("Records"){
               //     DisclosureGroup("The family 🐾", isExpanded: $isExpanded){
                        ForEach(record) { rows in
                            NavigationLink(value: rows){
                                HStack{
                                    Circle() // foto después de hacer el scan o cargarla
                                        .frame(width: 50, height: 50)
                                    VStack(alignment: .leading) {
                                        Text("Nombre: \(rows.nombre)")
                                        Group{
                                            Text("Raza: \(rows.raza)")
                                            Text("Nacimiento: \(rows.nacimiento)")
                                            
                                        }.CustomSecondaryColor()
                                    }
                                }
                            }
                           
                        }//ForEach
                        // MARK: - PRUEBA
                        .onDelete { indexSet in
                            record.remove(atOffsets: indexSet)
                        }
               //     } //Disclosure
                }
            }
            .navigationDestination(for: rowrecord.self){ pet in
             //   PetDetailView(pet: pet)
                
                
            }
        
        }
    }

#Preview {
    Home()
}
