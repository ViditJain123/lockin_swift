import SwiftUI

struct ContentView: View {
    @Environment(OnboardingStore.self) private var store

    var body: some View {
        @Bindable var store = store

        NavigationStack(path: $store.navigationPath) {
            OnboardingView()
                .navigationDestination(for: OnboardingDestination.self) { destination in
                    switch destination {
                    case .nameQuestion:
                        NameQuestionView()
                    case .goalsQuestion:
                        GoalsQuestionView()
                    case .screenTimeQuestion:
                        ScreenTimeQuestionView()
                    case .desiredScreenTimeQuestion:
                        DesiredScreenTimeQuestionView()
                    case .appsQuestion:
                        AppsQuestionView()
                    case .solutionReveal:
                        SolutionRevealView()
                    case .socialProof:
                        SocialProofView()
                    case .paywall:
                        PaywallView()
                    }
                }
        }
    }
}

#Preview {
    ContentView()
        .environment(OnboardingStore())
}
