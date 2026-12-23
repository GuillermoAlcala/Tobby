//
//  Menus.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import Foundation
import SwiftUI

enum Options: String, CaseIterable, Identifiable{
    case home = "Home"
    case directory = "Directory"
    case profile = "Profile"
    
    var id: String{rawValue}
    
    @ViewBuilder
    var Destinations: some View{
        switch self {
        case .home:
            //Home()
            Test_Home()
        case .directory: MedicalView()
        case .profile: Profile()
        }
    }
    
    var icons: String{
        switch self {
        case .home:
            "house.fill"
        case .directory:
            "book.pages.fill"
        case .profile:
            "pawprint.fill"
            
        }
    }
}
