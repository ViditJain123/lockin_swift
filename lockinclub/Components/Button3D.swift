import SwiftUI
import UIKit

// MARK: - Button Color Variants

struct Button3DColors {
    let gradientTop: Color
    let gradientMid: Color
    let gradientBottom: Color
    let shadow: Color
    let highlight: Color
    let text: Color

    static let pink = Button3DColors(
        gradientTop: Color(red: 1.0, green: 0.42, blue: 0.51),    // #FF6B82
        gradientMid: Color(red: 0.94, green: 0.27, blue: 0.38),   // #F04560
        gradientBottom: Color(red: 0.78, green: 0.19, blue: 0.31), // #C83050
        shadow: Color(red: 0.63, green: 0.13, blue: 0.25),         // #A02040
        highlight: Color.white.opacity(0.25),
        text: .white
    )

    static let blue = Button3DColors(
        gradientTop: Color(red: 0.2, green: 0.71, blue: 1.0),     // #33B5FF
        gradientMid: Color(red: 0.0, green: 0.64, blue: 1.0),     // #00A3FF
        gradientBottom: Color(red: 0.0, green: 0.53, blue: 0.8),  // #0088CC
        shadow: Color(red: 0.0, green: 0.4, blue: 0.6),           // #006699
        highlight: Color.white.opacity(0.3),
        text: .white
    )

    static let orange = Button3DColors(
        gradientTop: Color(red: 1.0, green: 0.57, blue: 0.28),    // #FF9147
        gradientMid: Color(red: 1.0, green: 0.42, blue: 0.21),    // #FF6B35
        gradientBottom: Color(red: 0.91, green: 0.36, blue: 0.17), // #E85D2C
        shadow: Color(red: 0.77, green: 0.29, blue: 0.11),        // #C44A1D
        highlight: Color.white.opacity(0.3),
        text: .white
    )

    static let purple = Button3DColors(
        gradientTop: Color(red: 0.61, green: 0.55, blue: 1.0),    // #9B8BFF
        gradientMid: Color(red: 0.48, green: 0.41, blue: 0.93),   // #7B68EE
        gradientBottom: Color(red: 0.40, green: 0.33, blue: 0.79), // #6554C9
        shadow: Color(red: 0.29, green: 0.24, blue: 0.67),        // #4B3DAA
        highlight: Color.white.opacity(0.3),
        text: .white
    )

    static let disabled = Button3DColors(
        gradientTop: Color(red: 0.29, green: 0.29, blue: 0.30),   // #4A4A4C
        gradientMid: Color(red: 0.23, green: 0.23, blue: 0.24),   // #3A3A3C
        gradientBottom: Color(red: 0.17, green: 0.17, blue: 0.18), // #2C2C2E
        shadow: Color(red: 0.11, green: 0.11, blue: 0.12),        // #1C1C1E
        highlight: .clear,
        text: Color.white.opacity(0.4)
    )
}

enum Button3DVariant {
    case pink, blue, orange, purple

    var colors: Button3DColors {
        switch self {
        case .pink: return .pink
        case .blue: return .blue
        case .orange: return .orange
        case .purple: return .purple
        }
    }
}

// MARK: - Button3D Component

struct Button3D: View {
    let title: String
    let action: () -> Void
    var icon: String? = nil
    var iconPosition: IconPosition = .right
    var disabled: Bool = false
    var variant: Button3DVariant = .pink
    var fullWidth: Bool = true

    enum IconPosition {
        case left, right
    }

    private let buttonHeight: CGFloat = 58
    private let shadowOffset: CGFloat = 5
    private let cornerRadius: CGFloat = 18

    private var activeColors: Button3DColors {
        disabled ? .disabled : variant.colors
    }

    private let haptic = UIImpactFeedbackGenerator(style: .medium)

    var body: some View {
        Button(action: {
            guard !disabled else { return }
            haptic.impactOccurred()
            action()
        }) {
            ZStack {
                // Shadow layer - creates 3D depth
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(activeColors.shadow)
                    .frame(height: buttonHeight)
                    .offset(y: shadowOffset)

                // Main button face
                ZStack {
                    // Gradient background
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                stops: [
                                    .init(color: activeColors.gradientTop, location: 0),
                                    .init(color: activeColors.gradientMid, location: 0.4),
                                    .init(color: activeColors.gradientBottom, location: 0.85),
                                    .init(color: activeColors.shadow, location: 1.0),
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(height: buttonHeight)

                    // Inner highlight for glass effect (upper half)
                    if !disabled {
                        VStack {
                            Color.white.opacity(0.08)
                                .frame(height: buttonHeight / 2)
                            Spacer()
                        }
                        .frame(height: buttonHeight)
                        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
                    }

                    // Button content
                    HStack(spacing: 10) {
                        if let icon = icon, iconPosition == .left {
                            Image(systemName: icon)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(activeColors.text)
                        }

                        Text(title)
                            .font(AppFont.semiBold(18))
                            .tracking(0.5)
                            .foregroundColor(activeColors.text)

                        if let icon = icon, iconPosition == .right {
                            Image(systemName: icon)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(activeColors.text)
                        }
                    }
                    .frame(height: buttonHeight)
                }
            }
            .frame(height: buttonHeight + shadowOffset)
            .frame(maxWidth: fullWidth ? .infinity : nil)
        }
        .buttonStyle(Button3DPressStyle(shadowOffset: shadowOffset))
        .disabled(disabled)
    }
}

// MARK: - Press Animation Style

struct Button3DPressStyle: ButtonStyle {
    let shadowOffset: CGFloat

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .offset(y: configuration.isPressed ? shadowOffset - 2 : 0)
            .opacity(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        VStack(spacing: 30) {
            Button3D(title: "Get Started  →", action: {})
            Button3D(title: "Continue", action: {}, icon: "arrow.right", variant: .blue)
            Button3D(title: "Subscribe", action: {}, variant: .orange)
            Button3D(title: "Unlock", action: {}, variant: .purple)
            Button3D(title: "Disabled", action: {}, disabled: true)
        }
        .padding(.horizontal, 24)
    }
}
