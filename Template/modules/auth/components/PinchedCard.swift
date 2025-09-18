//
//  PinchedCard.swift
//  Template
//
//  Created by Vlad Banari on 10.09.2025.
//

import SwiftUI

nonisolated(unsafe) struct PinchedCardShape: Shape {
    var cornerRadius: CGFloat = 28
    var pinchY: CGFloat
    var pinchDepth: CGFloat = 28
    var pinchHeight: CGFloat = 10
    var sharpness: CGFloat = 0.85 // 0…1 (1 = sharpest middle)
    var edgeRoundness: CGFloat = 0.3 // 0…1 (1 = softest at start)

    var animatableData: CGFloat {
        get { pinchY }
        set { pinchY = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let r = min(cornerRadius, min(rect.width, rect.height) / 2)
        let y = max(rect.minY + r + pinchHeight / 2,
                    min(rect.maxY - r - pinchHeight / 2, pinchY))
        let y1 = y - pinchHeight / 2
        let y2 = y + pinchHeight / 2
        let d = min(pinchDepth, rect.width / 3)

        // identical handles for top/bottom; mirrored for left/right
        let h = y2 - y1
        let v = min(h * edgeRoundness, h * 100)
        let c = max(1, d * (1 - sharpness))

        var p = Path()

        func addPinch(side: CGFloat, fromTop: Bool) {
            let xSide = side > 0 ? rect.maxX : rect.minX
            let A = CGPoint(x: xSide, y: fromTop ? y1 : y2)
            let B = CGPoint(x: xSide - side * d, y: y)
            let C = CGPoint(x: xSide, y: fromTop ? y2 : y1)

            p.addLine(to: A)
            p.addCurve(
                to: B,
                control1: CGPoint(x: A.x, y: A.y + (fromTop ? +v : -v)),
                control2: CGPoint(x: B.x - side * c, y: B.y)
            )
            p.addCurve(
                to: C,
                control1: CGPoint(x: B.x + side * c - (fromTop ? 15 : 0), y: B.y - (fromTop ? 0 : 15)),
                control2: CGPoint(x: C.x, y: C.y + (fromTop ? -v : +v))
            )
        }

        // top
        p.move(to: CGPoint(x: rect.minX + r, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX - r, y: rect.minY))
        p.addArc(center: CGPoint(x: rect.maxX - r, y: rect.minY + r),
                 radius: r, startAngle: .degrees(-90),
                 endAngle: .degrees(0), clockwise: false)

        // right pinch (top -> bottom)
        addPinch(side: +1, fromTop: true)

        // bottom
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - r))
        p.addArc(center: CGPoint(x: rect.maxX - r, y: rect.maxY - r),
                 radius: r, startAngle: .degrees(0),
                 endAngle: .degrees(90), clockwise: false)
        p.addLine(to: CGPoint(x: rect.minX + r, y: rect.maxY))
        p.addArc(center: CGPoint(x: rect.minX + r, y: rect.maxY - r),
                 radius: r, startAngle: .degrees(90),
                 endAngle: .degrees(180), clockwise: false)

        // left pinch (bottom -> top) — exact mirror
        addPinch(side: -1, fromTop: false)

        // top-left corner
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY + r))
        p.addArc(center: CGPoint(x: rect.minX + r, y: rect.minY + r),
                 radius: r, startAngle: .degrees(180),
                 endAngle: .degrees(270), clockwise: false)
        p.closeSubpath()
        return p
    }
}

private struct PinchAnchorKey: PreferenceKey {
    static var defaultValue: CGFloat? = nil
    static func reduce(value: inout CGFloat?, nextValue: () -> CGFloat?) {
        value = nextValue() ?? value
    }
}

extension View {
    // Tag the view whose vertical center should drive the curve
    func pinchAnchor() -> some View {
        background(
            GeometryReader { g in
                Color.clear.preference(
                    key: PinchAnchorKey.self,
                    value: g.frame(in: .named("PinchedCardSpace")).midY
                )
            }
        )
    }
}

struct PinchedCard<Content: View>: View {
    var fill: Color = .white
    var cornerRadius: CGFloat = 48
    var stroke: Color? = Color.black
    var lineWidth: CGFloat = 2.5
    var pinchDepth: CGFloat = 50
    var pinchHeight: CGFloat = 300

    @State private var pinchY: CGFloat?

    @ViewBuilder var content: () -> Content

    var body: some View {
        ZStack {
            Color.accent.edgesIgnoringSafeArea(.all)

            ZStack {
                GeometryReader { g in
                    let s = UIScreen.main.scale
                    let y = ((pinchY ?? g.size.height / 2) * s).rounded() / s

                    PinchedCardShape(
                        cornerRadius: cornerRadius,
                        pinchY: y,
                        pinchDepth: pinchDepth,
                        pinchHeight: pinchHeight
                    )
                    .fill(fill)

                    if let stroke {
                        PinchedCardShape(
                            cornerRadius: cornerRadius,
                            pinchY: y,
                            pinchDepth: pinchDepth,
                            pinchHeight: pinchHeight
                        )
                        .stroke(stroke, lineWidth: lineWidth)
                    }
                }
                .allowsHitTesting(false)

                content()
                    .padding(24)
            }
            .padding()
            .coordinateSpace(name: "PinchedCardSpace")
            .onPreferenceChange(PinchAnchorKey.self) { y in
                withAnimation(.spring(response: 0.35, dampingFraction: 0.9)) {
                    pinchY = y
                }
            }
            .clipShape(
                PinchedCardShape(
                    cornerRadius: cornerRadius,
                    pinchY: pinchY ?? 0,
                    pinchDepth: pinchDepth,
                    pinchHeight: pinchHeight
                )
            )
            .shadow(color: Color.tertiary.opacity(0.3), radius: 6, x: 0, y: 0)
        }
    }
}

#Preview {
    PinchedCard {
        Text("Whatever")
            .padding(.top, 35)
            .pinchAnchor()
            .padding(.top, 100)
    }
    .ignoresSafeArea(edges: .bottom)
}
