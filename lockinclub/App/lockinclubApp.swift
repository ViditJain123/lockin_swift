import SwiftUI
import SuperwallKit

@main
struct lockinclubApp: App {
    @State private var onboardingStore = OnboardingStore()

    init() {
        Superwall.configure(apiKey: "pk_Ug1R9-3cauY7wH7RWSgmW")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(onboardingStore)
        }
    }
}
