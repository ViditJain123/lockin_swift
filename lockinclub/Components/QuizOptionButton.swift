import SwiftUI
import UIKit

struct QuizOptionButton: View {
    let emoji: String?
    let iconName: String?
    let iconColor: Color?
    let label: String
    let isSelected: Bool
    let action: () -> Void

    private let haptic = UIImpactFeedbackGenerator(style: .light)

    init(emoji: String, label: String, isSelected: Bool, action: @escaping () -> Void) {
        self.emoji = emoji
        self.iconName = nil
        self.iconColor = nil
        self.label = label
        self.isSelected = isSelected
        self.action = action
    }

    init(iconName: String, iconColor: Color, label: String, isSelected: Bool, action: @escaping () -> Void) {
        self.emoji = nil
        self.iconName = iconName
        self.iconColor = iconColor
        self.label = label
        self.isSelected = isSelected
        self.action = action
    }

    var body: some View {
        Button {
            haptic.impactOccurred()
            action()
        } label: {
            HStack(spacing: 14) {
                if let emoji {
                    Text(emoji)
                        .font(.system(size: 22))
                } else if let iconName {
                    Image(systemName: iconName)
                        .font(.system(size: 20))
                        .foregroundColor(iconColor ?? .white)
                        .frame(width: 28, alignment: .center)
                }

                Text(label)
                    .font(AppFont.semiBold(16))
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Spacer()

                // Checkbox circle
                ZStack {
                    Circle()
                        .stroke(
                            isSelected
                                ? Color(red: 0.94, green: 0.27, blue: 0.38).opacity(0.8)
                                : Color.white.opacity(0.3),
                            lineWidth: 2
                        )
                        .frame(width: 24, height: 24)

                    if isSelected {
                        Circle()
                            .fill(Color(red: 0.94, green: 0.27, blue: 0.38))
                            .frame(width: 24, height: 24)

                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        isSelected
                            ? Color(red: 0.94, green: 0.27, blue: 0.38).opacity(0.15)
                            : Color.white.opacity(0.1)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        isSelected
                            ? Color(red: 0.94, green: 0.27, blue: 0.38).opacity(0.5)
                            : Color.white.opacity(0.15),
                        lineWidth: 1.5
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        VStack(spacing: 12) {
            QuizOptionButton(emoji: "📱", label: "Reduce Screen Time", isSelected: false, action: {})
            QuizOptionButton(emoji: "🌙", label: "Quit late-night scrolling", isSelected: true, action: {})
        }
        .padding(.horizontal, 24)
    }
}
