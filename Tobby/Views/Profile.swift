//
//  SwiftUIView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 01/12/26.
//

import SwiftUI
import SwiftData

struct Profile: View {
    @Query(sort: \ModelRowDog.name) private var dogs: [ModelRowDog]
    @AppStorage("isDark") private var isDark: Bool = false
    @State private var isOn = false

    var body: some View {
        NavigationStack{
            List{
                Section("Settings"){
                    CustomToggleAppearance
                    

                }
            }
            }
            .navigationTitle("Profile")
        .CustomOverlay(title: "No data found",
                       icon: "pawprint.circle", description: "Your profile is empty")
        }
    
    @ViewBuilder
    private var CustomToggleAppearance: some View{
        Toggle(isOn: $isDark, label: {
            HStack{
                    Text("Light mode")
                    Image(systemName: isDark ? "moon.fill" : "sun.min")
                        .contentTransition(.symbolEffect(.replace))
            }
            .sensoryFeedback(.impact, trigger: isOn)
        }).tint(isDark ? .orange : .mint)

    }
    }

#Preview {
    Profile()
}
