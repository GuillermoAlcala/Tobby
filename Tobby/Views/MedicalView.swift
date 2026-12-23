//
//  MedicalView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import SwiftUI

struct MedicalView: View {
    var body: some View {
        NavigationStack{
            VStack{
                
            }
        .navigationTitle("Medical")
        }//NavStack
        .CustomOverlay(title: "No data found",
                       icon: "heart.text.clipboard",
                       description: "There aren't medical records yet")
    }
}

#Preview {
    MedicalView()
}
