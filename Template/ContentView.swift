//
//  ContentView.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var hasCompletedOnboarding = false

    var body: some View {
        if hasCompletedOnboarding {
            Main()
        } else {
            Onboarding {
                hasCompletedOnboarding = true
            }
        }
    }
}

#Preview {
    ContentView()
}
