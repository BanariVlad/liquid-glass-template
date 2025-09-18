//
//  ContentView.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

enum Template {
    case onboarding, main, auth
}

struct ContentView: View {
    @State private var template: Template = .auth

    var body: some View {
        switch template {
        case .onboarding:
            Onboarding {
                template = .main
            }
        case .main:
            Main()
        case .auth:
            Auth()
        }
    }
}

#Preview {
    ContentView()
}
