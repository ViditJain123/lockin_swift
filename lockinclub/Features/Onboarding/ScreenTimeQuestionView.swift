import SwiftUI

struct ScreenTimeQuestionView: View {
    @Environment(OnboardingStore.self) private var store

    private let minHours = 1
    private let maxHours = 12
    private let accentColor = Color(red: 0.96, green: 0.65, blue: 0.14) // #F5A623

    private var fontSize: CGFloat {
        let t = CGFloat(store.screenTime - minHours) / CGFloat(maxHours - minHours)
        return 48 + (80 - 48) * t
    }

    private var hoursText: String {
        store.screenTime == maxHours ? "\(store.screenTime)h+" : "\(store.screenTime)h"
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
                Text("Now let's understand your phone usage a bit more.")
                    .font(AppFont.medium(16))
                    .foregroundColor(.white.opacity(0.7))

                Text("How much time do you\nspend on your phone\nevery day?")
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
                    .animation(.easeInOut(duration: 0.15), value: store.screenTime)
                    .frame(height: 100, alignment: .bottom)
            }
            .frame(maxWidth: .infinity)

            QuizSlider(
                value: $store.screenTime,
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
                    store.navigationPath.append(OnboardingDestination.desiredScreenTimeQuestion)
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
        ScreenTimeQuestionView()
            .environment(OnboardingStore())
    }
}
