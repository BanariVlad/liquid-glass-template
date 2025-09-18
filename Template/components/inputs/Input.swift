//
//  File.swift
//  Template
//
//  Created by Vlad Banari on 18.09.2025.
//

import Foundation
import SwiftUI

struct Input: TextFieldStyle {
    func _body(configuration: TextField<_Label>) -> some View {
        configuration
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 10)
                .stroke(Color.black, lineWidth: 1.5))
            .background(Color(.accent.opacity(0.2)))
    }
}

#Preview {
    VStack {
        TextField("Email", text: .constant(""))
            .textFieldStyle(Input())
    }
}
