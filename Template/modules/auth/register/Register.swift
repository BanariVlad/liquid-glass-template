//
//  Register.swift
//  Template
//
//  Created by Vlad Banari on 10.09.2025.
//

import SwiftUI

struct Register: View {
    var body: some View {
        PinchedCard {
            VStack(spacing: 24) {
                Text("Register").font(.title.bold())

                TextField("Name", text: .constant(""))
                    .textFieldStyle(Input())

                TextField("Email", text: .constant(""))
                    .textFieldStyle(Input())

                SecureField("Password", text: .constant(""))
                    .textFieldStyle(Input())
                SecureField("Confirm Password", text: .constant(""))
                    .textFieldStyle(Input())
                    .padding(.bottom, 100)

                VStack(spacing: 16) {
                    Button("Register") {}
                        .frame(width: 200)
                        .buttonStyle(Primary())
                        .padding(.top, 35)
                        .pinchAnchor()

                    Text("Already have an account?")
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
    Register()
}
