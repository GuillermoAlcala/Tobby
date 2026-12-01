//
//  CustomButtons.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import Foundation
import SwiftUI

//
struct CustomButtons:Identifiable{
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
}

struct DesignButton: View {
    let title: String
    let icon: String
    let color: Color?
    let action: () -> Void
    var body: some View {
        Button{
            action()
        }label: {
            Text(title)
            Image(systemName: icon)
            
        }.tint(color)
    }
}



