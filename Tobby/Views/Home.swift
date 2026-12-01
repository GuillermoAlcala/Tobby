//
//  ContentView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import SwiftUI

struct Home: View {
    let sample = [""]
    let RowTobbyButtons = [
        CustomButtons(title: "Add Pet", icon: "pawprint.circle.fill", color: .indigo),
        CustomButtons(title: "String", icon: "fish",color: .primary),
        CustomButtons(title: "hola", icon: "pet.carrier", color: .brown)
    ]
    var body: some View {
        NavigationStack{
            VStack{
                //row records
                //navigationlink
                //navigationdestination
            }
            //Toolbar
            .toolbar(content: {
                Menu("", systemImage: "plus"){
                    ForEach(RowTobbyButtons){ rows in
                        DesignButton(title: rows.title, icon: rows.icon, color: rows.color,
                                     action: {
                            
                        })
                        
                    }
                }
            })
        }.navigationTitle("Tobby")
            .overlay(content: {
                    ContentUnavailable
                })
        
        
    }
    
    @ViewBuilder
    private var ContentUnavailable: some View{
            ContentUnavailableView("No data found",
                                   systemImage: "pawprint.fill",
                                   description: Text("Add your family on the plus button"))
        
    }
}

#Preview {
    Home()
}
