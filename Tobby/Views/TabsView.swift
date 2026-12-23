//
//  TabsView.swift
//  Tobby
//
//  Created by GuillermoChaconAlcala on 30/11/26.
//

import SwiftUI

struct TabsView: View {
    @AppStorage("isDark") private var isDark: Bool = false
    @State private var options: Options = .home

    var body: some View {
        TabView(selection: $options) {
            ForEach(Options.allCases) { items in
                Tab(items.rawValue, systemImage: items.icons, value: items) {
                    items.Destinations
                }
            }
        }
        .preferredColorScheme(isDark ? .dark : .light)
    }
}

#Preview {
    TabsView()
}
