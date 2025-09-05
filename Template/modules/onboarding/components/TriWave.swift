//
//  TriWave.swift
//  Template
//
//  Created by Vlad Banari on 04.09.2025.
//

import SwiftUI

struct TriWave: Shape, Sendable {
    func path(in rect: CGRect) -> Path {
        let W = rect.width
        let w = W / 3
        let h = rect.height

        let y0 = h * 0.55, y1 = h * 0.38, y2 = h * 0.62, y3 = h * 0.42
        let c0 = h * 0.72, c1 = h * 0.58, c2 = h * 0.68

        var p = Path()
        p.move(to: .zero)
        p.addLine(to: CGPoint(x: 0, y: h))
        p.addLine(to: CGPoint(x: W, y: h))
        p.addLine(to: CGPoint(x: W, y: y3))
        p.addQuadCurve(
            to: CGPoint(x: 2 * w, y: y2),
            control: CGPoint(x: 2.5 * w, y: c2)
        )
        p.addQuadCurve(
            to: CGPoint(x: 1 * w, y: y1),
            control: CGPoint(x: 1.5 * w, y: c1)
        )
        p.addQuadCurve(
            to: CGPoint(x: 0, y: y0),
            control: CGPoint(x: 0.5 * w, y: c0)
        )

        return p
    }
}
