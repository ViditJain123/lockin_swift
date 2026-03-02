import SwiftUI

struct NameQuestionView: View {
    @Environment(OnboardingStore.self) private var store
    @FocusState private var isNameFocused: Bool

    var body: some View {
        @Bindable var store = store

        ZStack {
            // Content
            VStack(alignment: .leading, spacing: 0) {
                QuizProgressBar(
                    progress: store.progress,
                    onBack: {
                        store.goToPreviousStep()
                    }
                )

                VStack(alignment: .leading, spacing: 10) {
                    Text("First things first.")
                        .font(AppFont.medium(16))
                        .foregroundColor(.white.opacity(0.7))

                    Text("What should we\ncall you?")
                        .font(AppFont.bold(32))
                        .foregroundColor(.white)
                        .lineSpacing(4)
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)

                QuizInput(
                    placeholder: "Enter your name",
                    text: $store.userName,
                    focusState: $isNameFocused
                )
                .padding(.horizontal, 24)
                .padding(.top, 28)

                Spacer()

                Button3D(
                    title: "Continue",
                    action: {
                        store.goToNextStep()
                        store.navigationPath.append(OnboardingDestination.goalsQuestion)
                    },
                    disabled: !store.canContinueFromName
                )
                .frame(maxWidth: 320)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 10)
            }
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
        .onAppear {
            isNameFocused = true
        }
        .onTapGesture {
            isNameFocused = false
        }
    }
}

#Preview {
    NavigationStack {
        NameQuestionView()
            .environment(OnboardingStore())
    }
}
