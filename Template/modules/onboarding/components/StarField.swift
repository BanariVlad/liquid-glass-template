//
//  StarField.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

/// A view that renders a field of stars with a horizontal parallax offset.
struct StarField: View, Animatable {
    let starCount: Int
    let size: CGSize
    let seed: Int
    var xOffset: CGFloat

    private let stars: [(x: CGFloat, y: CGFloat, radius: CGFloat)]

    init(starCount: Int, size: CGSize, seed: Int, xOffset: CGFloat) {
        self.starCount = starCount
        self.size = size
        self.seed = seed
        self.xOffset = xOffset

        var rng = SeededGenerator(seed: seed)
        var generatedStars: [(x: CGFloat, y: CGFloat, radius: CGFloat)] = []
        generatedStars.reserveCapacity(starCount)
        for _ in 0..<starCount {
            let x = CGFloat.random(in: 0..<size.width, using: &rng)
            let y = CGFloat.random(in: 0..<size.height, using: &rng)
            let radius = CGFloat.random(in: 0.5 ... 2.5, using: &rng)
            generatedStars.append((x: x, y: y, radius: radius))
        }
        self.stars = generatedStars
    }

    // Enables smooth animation of the stars as xOffset animates
    var animatableData: CGFloat {
        get { xOffset }
        set { xOffset = newValue }
    }

    var body: some View {
        Canvas { context, _ in
            for star in stars {
                var x = star.x - xOffset
                x = x.truncatingRemainder(dividingBy: size.width)
                if x < 0 {
                    x += size.width
                }
                let rect = CGRect(x: x, y: star.y, width: star.radius * 2, height: star.radius * 2)
                context.fill(
                    Path(ellipseIn: rect),
                    with: .color(.white.opacity(0.9))
                )
            }
        }
        .frame(width: size.width, height: size.height)
    }
}

// Helper random number generator for repeatable randomness
private struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64

    init(seed: Int) { self.state = UInt64(seed) }

    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1
        return state
    }
}
