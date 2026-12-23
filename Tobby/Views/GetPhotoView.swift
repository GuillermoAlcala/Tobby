//
//  GetPhotoView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 04/12/26.
//

import SwiftUI

struct GetPhotoView: View {
    var body: some View {
        NavigationStack{
            VStack{
                
            }
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    DismissButtons()
                }
            }
            .navigationTitle("Photo Details")
            .navigationBarTitleDisplayMode(.inline)
        }
            .CustomOverlay(title: "Let's start!", icon: "camera",
                           description: "Take or upload your photo")
    }
}

#Preview {
    GetPhotoView()
}
