import SwiftUI

struct GoalsQuestionView: View {
    @Environment(OnboardingStore.self) private var store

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
                        Text("So, tell us, \(store.userName).")
                            .font(AppFont.medium(16))
                            .foregroundColor(.white.opacity(0.7))

                        Text("What goals do you\nwant to achieve\nusing LockIn?")
                            .font(AppFont.bold(32))
                            .foregroundColor(.white)
                            .lineSpacing(4)

                        Text("Choose up to 3")
                            .font(AppFont.regular(14))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.top, 2)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                    Image("GoalFlag")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 16)

                    VStack(spacing: 10) {
                        ForEach(goalOptions) { option in
                            QuizOptionButton(
                                emoji: option.emoji,
                                label: option.label,
                                isSelected: store.selectedGoals.contains(option.id),
                                action: {
                                    store.toggleGoal(option.id)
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
                    store.navigationPath.append(OnboardingDestination.screenTimeQuestion)
                },
                disabled: !store.canContinueFromGoals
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
        GoalsQuestionView()
            .environment(OnboardingStore())
    }
}
