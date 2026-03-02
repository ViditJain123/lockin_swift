import SwiftUI

struct OnboardingView: View {
    @Environment(OnboardingStore.self) private var store

    var body: some View {
        ZStack {
            // Content overlay
            VStack {
                Spacer()

                // Get Started button at bottom
                Button3D(title: "Get Started  →", action: {
                    store.goToNextStep()
                    store.navigationPath.append(OnboardingDestination.nameQuestion)
                })
                .frame(maxWidth: 320)
                .padding(.horizontal, 10)
            }
        }
        .background {
            Image("Background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    NavigationStack {
        OnboardingView()
            .environment(OnboardingStore())
    }
}
