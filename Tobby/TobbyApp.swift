//
//  TobbyApp.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import SwiftUI
import SwiftData
@main
struct TobbyApp: App {
    var body: some Scene {
        WindowGroup {
            TabsView()
                
        }
        .modelContainer(for: ModelRowDog.self)
    }
}
