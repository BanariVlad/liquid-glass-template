//
//  Onboarding.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

struct Onboarding: View {
    var onFinish: () -> Void = {}

    @State private var step = 0

    private let steps: [Step] = [
        Step(image: "StepOne", title: "Welcome Guide", subtitle: "See how Template helps organize your life and increase productivity. Let's get started"),
        Step(image: "StepTwo", title: "Your Setup", subtitle: "Personalize settings and preferences for your workflow. Enjoy a tailored experience"),
        Step(image: "StepThree", title: "Stay Updated", subtitle: "Get timely updates, tips, and reminders. Stay on top of your tasks and never miss anything")
    ]

    var body: some View {
        VStack {
            Image(steps[step].image)
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 300)
                .padding(.top, 40)

            Text(steps[step].title)
                .font(.title)
                .bold()

            Text(steps[step].subtitle)
                .font(.subheadline)
                .padding()
                .padding(.top, 130)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)

            Spacer()

            HStack {
                Button(action: prevStep) {
                    Text("Go Back").padding().foregroundColor(.white)
                }
                .padding()
                .opacity(step == 0 ? 0 : 1)
                Spacer()
                Button(action: nextStep) {
                    HStack { Text(step == 2 ? "Sign Up" : "Continue"); Image(systemName: "arrow.forward") }
                        .foregroundColor(.white)
                }
                .padding()
                .glassEffect()
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            GeometryReader { geo in
                TriWave()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: 0x03107F), Color(hex: 0x4B0909)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: geo.size.width * 3,
                           height: geo.size.height,
                           alignment: .leading)
                    .offset(x: -CGFloat(step) * geo.size.width)
                    .animation(.easeInOut(duration: 0.45), value: step)
                    .shadow(radius: 8)

                StarField(starCount: 80, size: geo.size, seed: 42, xOffset: CGFloat(step) * geo.size.width * 0.25)
                    .ignoresSafeArea()
                    .opacity(0.8)
                    .animation(.easeInOut(duration: 0.45), value: step)
            }
            .ignoresSafeArea(.container, edges: .bottom)
        }
    }

    private func nextStep() {
        if step == 2 {
            onFinish()
            return
        }

        withAnimation { step += 1 }
    }

    private func prevStep() { withAnimation { step = max(step - 1, 0) } }
}

#Preview {
    Onboarding()
}
