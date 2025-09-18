//
//  Auth.swift
//  Template
//
//  Created by Vlad Banari on 10.09.2025.
//

import SwiftUI

enum AuthState {
    case login, register, forgotPassword
}

struct Auth: View {
    @State private var state: AuthState = .login

    var body: some View {
        switch state {
        case .login:
            Login()
        case .register:
            Register()
        case .forgotPassword:
            ForgotPassword()
        }
    }
}

#Preview {
    Auth()
}
