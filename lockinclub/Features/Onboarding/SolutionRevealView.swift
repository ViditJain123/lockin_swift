import SwiftUI

struct SolutionRevealView: View {
    @Environment(OnboardingStore.self) private var store

    @State private var showSection1 = false
    @State private var showSection2 = false
    @State private var showResearch = false
    @State private var showButton = false

    private let haptic = UIImpactFeedbackGenerator(style: .medium)

    private var displayApps: [AppOption] {
        Array(store.selectedApps).prefix(3).compactMap { id in
            appOptions.first { $0.id == id }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header with back button only (no progress bar)
            HStack {
                Button(action: {
                    store.goToPreviousStep()
                }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                }
                Spacer()
            }
            .padding(.horizontal, 12)

            Spacer()

            // Main content
            VStack(spacing: 0) {
                // Sections container
                VStack(spacing: 0) {
                    // Section 1: Current State
                    currentStateSection
                        .opacity(showSection1 ? 1 : 0)
                        .offset(y: showSection1 ? 0 : 30)

                    // Divider line
                    Rectangle()
                        .fill(Color.white.opacity(0.3))
                        .frame(height: 1)
                        .padding(.vertical, 24)
                        .opacity(showSection1 ? 1 : 0)

                    // Section 2: With LockIn
                    withLockinSection
                        .opacity(showSection2 ? 1 : 0)
                        .offset(y: showSection2 ? 0 : 30)
                }

                // Research box
                researchBox
                    .opacity(showResearch ? 1 : 0)
                    .offset(y: showResearch ? 0 : 30)
                    .padding(.top, 56)
            }
            .padding(.horizontal, 24)

            Spacer()

            // Continue button
            Button3D(
                title: "Continue",
                action: {
                    store.goToNextStep()
                    store.navigationPath.append(OnboardingDestination.socialProof)
                }
            )
            .frame(maxWidth: 320)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 10)
            .padding(.bottom, 8)
            .opacity(showButton ? 1 : 0)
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
        .onAppear { startAnimations() }
    }

    // MARK: - Current State Section

    private var currentStateSection: some View {
        VStack(spacing: 16) {
            Text("Current State")
                .font(AppFont.bold(28))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)

            // App Icons Row
            HStack(spacing: 24) {
                ForEach(displayApps) { app in
                    Image(systemName: app.iconName)
                        .font(.system(size: 40))
                        .foregroundColor(.white)
                        .frame(width: 90, height: 50)
                }
            }
            .padding(.vertical, 8)

            // Negative State Tags
            HStack(spacing: 12) {
                StateTag(
                    label: "Anxious",
                    iconName: "exclamationmark.circle.fill",
                    style: .negative
                )
                StateTag(
                    label: "Unfocused",
                    iconName: "eye.slash.fill",
                    style: .negative
                )
            }
        }
    }

    // MARK: - With LockIn Section

    private var withLockinSection: some View {
        VStack(spacing: 16) {
            HStack(spacing: 0) {
                Text("With ")
                    .font(AppFont.bold(28))
                    .foregroundColor(.white)

                Text("LockIn")
                    .font(AppFont.bold(28))
                    .foregroundColor(Color(red: 0.94, green: 0.27, blue: 0.38))
            }

            // Positive State Tags
            HStack(spacing: 12) {
                StateTag(
                    label: "Relaxed",
                    iconName: "leaf.fill",
                    style: .positive
                )
                StateTag(
                    label: "Present",
                    iconName: "person.fill",
                    style: .positive
                )
            }
        }
    }

    // MARK: - Research Box

    private var researchBox: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "flask.fill")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.7))

                HStack(spacing: 0) {
                    Text("The ")
                        .font(AppFont.regular(16))
                        .foregroundColor(.white.opacity(0.7))
                    Text("Research")
                        .font(AppFont.bold(16))
                        .foregroundColor(.white)
                }
            }

            (
                Text("A 2024 study of 252,337 people found problematic social media use was associated with higher anxiety. From ")
                    .foregroundColor(.white.opacity(0.7))
                +
                Text("BioMed Central")
                    .foregroundColor(Color(red: 0.94, green: 0.27, blue: 0.38))
            )
            .font(AppFont.regular(14))
            .lineSpacing(6)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 0.11, green: 0.11, blue: 0.12).opacity(0.8))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
                )
        )
    }

    // MARK: - Animations

    private func startAnimations() {
        haptic.prepare()

        // Section 1: Current State (immediate)
        withAnimation(.easeOut(duration: 0.6)) {
            showSection1 = true
        }

        // Section 2: With LockIn (0.8s delay)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                showSection2 = true
            }
        }

        // Haptic when section 2 finishes animating (~1.4s)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            haptic.impactOccurred()
        }

        // Research box (1.6s delay)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                showResearch = true
            }
        }

        // Button (2.2s delay)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            withAnimation(.easeOut(duration: 0.4)) {
                showButton = true
            }
        }
    }
}

// MARK: - State Tag Style

private enum StateTagStyle {
    case negative
    case positive

    // #FF9852 = rgb(255, 152, 82) and #5298FF = rgb(82, 152, 255)
    var baseColor: Color {
        switch self {
        case .negative: Color(red: 1.0, green: 0.596, blue: 0.322)
        case .positive: Color(red: 0.322, green: 0.596, blue: 1.0)
        }
    }
}

// MARK: - State Tag Component

private struct StateTag: View {
    let label: String
    let iconName: String
    let style: StateTagStyle

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: iconName)
                .font(.system(size: 14))
                .foregroundColor(style.baseColor)
                .frame(width: 28, height: 28)
                .background(
                    Circle()
                        .fill(style.baseColor.opacity(0.3))
                )

            Text(label)
                .font(AppFont.semiBold(16))
                .foregroundColor(style.baseColor)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(
            Capsule()
                .fill(style.baseColor.opacity(0.2))
                .overlay(
                    Capsule()
                        .strokeBorder(style.baseColor.opacity(0.6), lineWidth: 1)
                )
        )
    }
}

#Preview {
    NavigationStack {
        SolutionRevealView()
            .environment({
                let store = OnboardingStore()
                store.selectedApps = ["tiktok", "youtube", "instagram"]
                return store
            }())
    }
}
