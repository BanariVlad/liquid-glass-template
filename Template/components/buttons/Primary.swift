//
//  Primary.swift
//  Template
//
//  Created by Vlad Banari on 18.09.2025.
//

import Foundation
import SwiftUI

struct Primary: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(configuration.isPressed ? Color.highlight.opacity(0.7) : Color.highlight)
                    .stroke(Color.black, lineWidth: 1.5)
            )
            .foregroundColor(.white)
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
    }
}

#Preview {
    VStack {
        Button(action: {}) {
            Text("test")
        }
        .buttonStyle(Primary())
    }
}
