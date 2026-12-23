//
//  Functions&Extensions.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 01/12/26.
//

import Foundation
import SwiftUI


//extension se usa para modificadores.
//el viewmodifier me permite encapsular una vista

// MARK: - CUSTOMIZACIÓN PARA EL OVERLAY
struct CustomContentUnAvailable:  ViewModifier {
    let title: String
    let icon: String
    let description: String
    func body(content: Content) -> some View {
        content
            .overlay(content: {
                ContentUnavailableView(title, systemImage: icon, description: Text(description))
            })
    }
}
extension View{
    func CustomOverlay(title:String, icon: String, description: String) -> some View{
        self.modifier(CustomContentUnAvailable(title: title, icon: icon, description: description))
    }
}

//MARK: EXTENSION PARA AGREGAR ESTILO A LOS RECORDS
extension View{
    func CustomSecondaryColor() -> some View{
        self
            .font(.footnote)
            .foregroundStyle(.secondary)
    }
}



//MArk: - CON ESTA FUNCIÓN SE CONTROLA EL CERRADO DE LAS PANTALLAS CON EL ICONO DE X
struct DismissButtons:View{
    @Environment(\.dismiss)  var dismiss
    var body: some View {
        Button("Close", systemImage: "xmark"){
            dismiss()
        }.tint(.pink)
    }
}
