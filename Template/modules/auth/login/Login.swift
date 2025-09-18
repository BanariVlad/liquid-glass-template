//
//  Login.swift
//  Template
//
//  Created by Vlad Banari on 10.09.2025.
//

import SwiftUI

struct Login: View {
    @State private var pinchCenter: CGFloat = 0.5

    var body: some View {
        PinchedCard {
            VStack(spacing: 24) {
                Text("Login").font(.title2.bold())
                TextField("Email", text: .constant(""))
                    .textFieldStyle(.roundedBorder)
                SecureField("Password", text: .constant(""))
                    .textFieldStyle(.roundedBorder)
                    .padding(.bottom, 100)

                VStack(spacing: 16) {
                    Button("Login") {}
                        .frame(width: 200)
                        .buttonStyle(Primary())
                        .padding(.top, 35)
                        .pinchAnchor()

//                    Button("Register") {}
//                        .buttonStyle(.bordered)
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    Login()
}
