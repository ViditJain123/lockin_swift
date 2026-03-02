import SwiftUI

struct AppsQuestionView: View {
    @Environment(OnboardingStore.self) private var store

    private let maxSelections = 3

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            QuizProgressBar(
                progress: store.progress,
                onBack: {
                    store.goToPreviousStep()
                }
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Now, let's find the cause.")
                            .font(AppFont.medium(16))
                            .foregroundColor(.white.opacity(0.7))

                        Text("Which apps are\ntaking most of\nyour time?")
                            .font(AppFont.bold(32))
                            .foregroundColor(.white)
                            .lineSpacing(4)

                        Text("Choose up to \(maxSelections)")
                            .font(AppFont.regular(14))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.top, 2)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                    Image("timer-onboarding")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)

                    VStack(spacing: 10) {
                        ForEach(appOptions) { option in
                            QuizOptionButton(
                                iconName: option.iconName,
                                iconColor: option.iconColor,
                                label: option.label,
                                isSelected: store.selectedApps.contains(option.id),
                                action: {
                                    store.toggleApp(option.id)
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 8)
                }
            }

            Button3D(
                title: "Continue",
                action: {
                    store.goToNextStep()
                    store.navigationPath.append(OnboardingDestination.solutionReveal)
                },
                disabled: !store.canContinueFromApps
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
        AppsQuestionView()
            .environment(OnboardingStore())
    }
}
