//
//  Settings.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

struct Settings: View {
    var body: some View {
        NavigationView {
            Form {
                Section {
                    NavigationLink("Profile", destination: Profile())
                    NavigationLink("Notifications", destination: Profile())
                }

                Section {
                    Toggle("Dark Mode", isOn: .constant(true))
                }

                Section {
                    Button("Sign Out", role: .destructive) {}
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    Settings()
}
