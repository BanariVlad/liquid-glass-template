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
                Text("Login").font(.title.bold())

                TextField("Email", text: .constant(""))
                    .textFieldStyle(Input())

                SecureField("Password", text: .constant(""))
                    .textFieldStyle(Input())
                    .padding(.bottom, 100)

                VStack(spacing: 16) {
                    Button("Login") {}
                        .frame(width: 200)
                        .buttonStyle(Primary())
                        .padding(.top, 35)
                        .pinchAnchor()

                    Text("Don't have an account?")
                        .foregroundStyle(Color.highlight)
                        .padding()
                        .padding(.top, 100)
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    Login()
}
