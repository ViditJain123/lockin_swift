import SwiftUI

@Observable
class OnboardingStore {
    var currentStep: Int = 0
    var totalSteps: Int = 8
    var userName: String = ""
    var selectedGoals: Set<String> = []
    var selectedApps: Set<String> = []
    var screenTime: Int = 5
    var desiredScreenTime: Int = 2
    var isOnboardingComplete: Bool = false
    var navigationPath = NavigationPath()

    var progress: Double {
        guard totalSteps > 0 else { return 0 }
        return Double(currentStep) / Double(totalSteps)
    }

    var canContinueFromName: Bool {
        !userName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var canContinueFromGoals: Bool {
        !selectedGoals.isEmpty
    }

    var canContinueFromApps: Bool {
        !selectedApps.isEmpty
    }

    func goToNextStep() {
        currentStep += 1
    }

    func goToPreviousStep() {
        if currentStep > 0 {
            currentStep -= 1
        }
        if !navigationPath.isEmpty {
            navigationPath.removeLast()
        }
    }

    func toggleGoal(_ goalId: String) {
        if selectedGoals.contains(goalId) {
            selectedGoals.remove(goalId)
        } else if selectedGoals.count >= 3 {
            // Replace the most recently added goal (remove first, then add)
            if let oldest = selectedGoals.first {
                selectedGoals.remove(oldest)
            }
            selectedGoals.insert(goalId)
        } else {
            selectedGoals.insert(goalId)
        }
    }

    func toggleApp(_ appId: String) {
        if selectedApps.contains(appId) {
            selectedApps.remove(appId)
        } else if selectedApps.count >= 3 {
            if let oldest = selectedApps.first {
                selectedApps.remove(oldest)
            }
            selectedApps.insert(appId)
        } else {
            selectedApps.insert(appId)
        }
    }

    func completeOnboarding() {
        isOnboardingComplete = true
    }

    func reset() {
        currentStep = 0
        userName = ""
        selectedGoals = []
        selectedApps = []
        screenTime = 5
        desiredScreenTime = 2
        isOnboardingComplete = false
        navigationPath = NavigationPath()
    }
}
