import SwiftUI

struct CloudBackground: View {
    var body: some View {
        ZStack {
            // Purple aurora glow
            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 0.48, green: 0.41, blue: 0.93).opacity(0.4),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 20,
                        endRadius: 200
                    )
                )
                .frame(width: 400, height: 300)
                .offset(x: -60, y: -80)

            // Pink aurora glow
            Ellipse()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 0.94, green: 0.27, blue: 0.38).opacity(0.3),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 20,
                        endRadius: 180
                    )
                )
                .frame(width: 350, height: 250)
                .offset(x: 80, y: -40)
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        CloudBackground()
    }
}
