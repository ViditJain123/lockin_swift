import SwiftUI

struct DesiredScreenTimeQuestionView: View {
    @Environment(OnboardingStore.self) private var store

    private let minHours = 1
    private let maxHours = 6
    private let accentColor = Color(red: 0.0, green: 0.71, blue: 0.85) // #00B4D8

    private var fontSize: CGFloat {
        let t = CGFloat(store.desiredScreenTime - minHours) / CGFloat(maxHours - minHours)
        return 48 + (80 - 48) * t
    }

    private var hoursText: String {
        "\(store.desiredScreenTime)h"
    }

    var body: some View {
        @Bindable var store = store

        VStack(alignment: .leading, spacing: 0) {
            QuizProgressBar(
                progress: store.progress,
                onBack: {
                    store.goToPreviousStep()
                }
            )

            VStack(alignment: .leading, spacing: 10) {
                Text("Don't feel bad, \(store.userName). What matters is you're here to change that.")
                    .font(AppFont.medium(16))
                    .foregroundColor(.white.opacity(0.7))

                Text("How much time would\nyou like to spend\ninstead?")
                    .font(AppFont.bold(32))
                    .foregroundColor(.white)
                    .lineSpacing(4)
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)

            Spacer()

            VStack(spacing: 0) {
                Text(hoursText)
                    .font(AppFont.bold(fontSize))
                    .foregroundColor(accentColor)
                    .contentTransition(.numericText())
                    .animation(.easeInOut(duration: 0.15), value: store.desiredScreenTime)
                    .frame(height: 100, alignment: .bottom)
            }
            .frame(maxWidth: .infinity)

            QuizSlider(
                value: $store.desiredScreenTime,
                range: minHours...maxHours,
                accentColor: accentColor
            )
            .padding(.horizontal, 24)
            .padding(.top, 16)

            Spacer()
                .frame(maxHeight: .infinity)

            Spacer()
                .frame(maxHeight: .infinity)

            Button3D(
                title: "Continue",
                action: {
                    store.goToNextStep()
                    store.navigationPath.append(OnboardingDestination.appsQuestion)
                }
            )
            .frame(maxWidth: 320)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 10)
            .padding(.bottom, 8)
        }
        .background {
            Image("Background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
        }
        .background {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
        }
        .background {
            VStack {
                CloudBackground()
                Spacer()
            }
            .ignoresSafeArea()
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    NavigationStack {
        DesiredScreenTimeQuestionView()
            .environment(OnboardingStore())
    }
}
