//
//  Main.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

struct Main: View {
    var body: some View {
        TabView {
            Home()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            BigList()
                .tabItem {
                    Label("List", systemImage: "list.bullet")
                }

            Extra()
                .tabItem {
                    Label("Extra", systemImage: "externaldrive")
                }

            Settings()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

#Preview {
    Main()
}
