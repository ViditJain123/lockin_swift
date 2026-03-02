import SwiftUI

struct SocialProofView: View {
    @Environment(OnboardingStore.self) private var store

    @State private var showFeathers = false
    @State private var showHeroText = false
    @State private var showContent = false
    @State private var digitPulseIndex = -1

    private let heroNumber = "1,000"

    private let reviews: [(avatarURL: String, name: String, username: String, review: String)] = [
        (
            "https://randomuser.me/api/portraits/women/44.jpg",
            "Sarah M.",
            "@sarahm",
            "I was spending 8+ hours on my phone daily. After using LockIn, I've cut that down to 3 hours. Life changing!"
        ),
        (
            "https://randomuser.me/api/portraits/men/32.jpg",
            "James R.",
            "@jamesr",
            "Finally broke my doom-scrolling habit. My sleep schedule has never been better."
        ),
        (
            "https://randomuser.me/api/portraits/women/68.jpg",
            "Emily K.",
            "@emilyk",
            "The accountability features are amazing. I'm more present with my family now."
        ),
    ]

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

            ScrollView {
                VStack(spacing: 24) {
                    // Hero section
                    heroSection
                        .padding(.top, 8)

                    // Goal tags
                    goalTagsSection
                        .opacity(showContent ? 1 : 0)
                        .animation(.easeOut(duration: 0.6).delay(1.6), value: showContent)

                    // Review cards
                    reviewsSection
                        .opacity(showContent ? 1 : 0)
                        .animation(.easeOut(duration: 0.6).delay(1.8), value: showContent)
                }
                .padding(.bottom, 16)
            }

            // Button pinned at bottom
            Button3D(
                title: "I'm next",
                action: {
                    store.goToNextStep()
                    store.navigationPath.append(OnboardingDestination.paywall)
                }
            )
            .frame(maxWidth: 320)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 10)
            .padding(.bottom, 8)
            .opacity(showContent ? 1 : 0)
            .animation(.easeOut(duration: 0.6).delay(2.0), value: showContent)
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
            startAnimations()
        }
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        HStack(alignment: .center, spacing: 12) {
            // Left feather
            Image("FeatherLeft")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 80)
                .offset(y: showFeathers ? 0 : 100)
                .opacity(showFeathers ? 1 : 0)
                .animation(
                    .easeOut(duration: 0.8).delay(0.1),
                    value: showFeathers
                )

            // Text column
            VStack(spacing: 4) {
                HStack(spacing: 0) {
                    Text("Over ")
                        .font(AppFont.bold(24))
                        .foregroundColor(.white)

                    // Animated digits
                    ForEach(Array(heroNumber.enumerated()), id: \.offset) { index, char in
                        Text(String(char))
                            .font(AppFont.bold(32))
                            .foregroundColor(.white)
                            .scaleEffect(digitPulseIndex == index ? 1.4 : 1.0)
                            .animation(
                                .easeInOut(duration: 0.2),
                                value: digitPulseIndex
                            )
                    }

                    Text(" People")
                        .font(AppFont.bold(24))
                        .foregroundColor(.white)
                }

                Text("started with the same goals!")
                    .font(AppFont.medium(16))
                    .foregroundColor(.white.opacity(0.8))
            }
            .opacity(showHeroText ? 1 : 0)
            .scaleEffect(showHeroText ? 1.0 : 0.8)
            .animation(
                .easeOut(duration: 0.6).delay(0.8),
                value: showHeroText
            )

            // Right feather
            Image("FeatherRight")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 80)
                .offset(y: showFeathers ? 0 : 100)
                .opacity(showFeathers ? 1 : 0)
                .animation(
                    .easeOut(duration: 0.8).delay(0.2),
                    value: showFeathers
                )
        }
        .padding(.horizontal, 24)
    }

    // MARK: - Goal Tags

    private let tagBackground = Color(red: 0.25, green: 0.08, blue: 0.1)
    private let tagBorder = Color(red: 0.55, green: 0.15, blue: 0.2)

    private let socialProofTags: [(emoji: String, label: String)] = [
        ("📱", "Reduce Screen Time"),
        ("🌙", "Better Sleep"),
        ("💪", "Build Self-Control"),
    ]

    private var goalTagsSection: some View {
        VStack(spacing: 10) {
            // First tag on its own line
            tagPill(emoji: socialProofTags[0].emoji, label: socialProofTags[0].label)

            // Last two tags side by side
            HStack(spacing: 10) {
                tagPill(emoji: socialProofTags[1].emoji, label: socialProofTags[1].label)
                tagPill(emoji: socialProofTags[2].emoji, label: socialProofTags[2].label)
            }
        }
        .padding(.horizontal, 24)
    }

    private func tagPill(emoji: String, label: String) -> some View {
        HStack(spacing: 6) {
            Text(emoji)
                .font(.system(size: 14))
            Text(label)
                .font(AppFont.medium(13))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(tagBackground)
                .overlay(
                    Capsule()
                        .strokeBorder(tagBorder, lineWidth: 1.5)
                )
        )
    }

    // MARK: - Reviews

    private var reviewsSection: some View {
        VStack(spacing: 12) {
            ForEach(Array(reviews.enumerated()), id: \.offset) { _, review in
                ReviewCard(
                    avatarURL: review.avatarURL,
                    name: review.name,
                    username: review.username,
                    review: review.review
                )
            }
        }
        .padding(.horizontal, 24)
    }

    // MARK: - Animations

    private func startAnimations() {
        // Feathers slide up
        withAnimation {
            showFeathers = true
        }

        // Hero text fades in after feathers
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            showHeroText = true
        }

        // Content fades in
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            showContent = true
        }

        // Digit wave pulse — after hero text is fully visible (0.8s delay + 0.6s duration)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            animateDigitWave()
        }
    }

    private func animateDigitWave() {
        for i in 0..<heroNumber.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.1) {
                digitPulseIndex = i
            }
        }
        // Reset after all digits
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(heroNumber.count) * 0.1 + 0.2) {
            digitPulseIndex = -1
        }
    }
}

// MARK: - Flow Layout (horizontal wrapping)

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: .unspecified
            )
        }
    }

    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (positions: [CGPoint], size: CGSize) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
            maxX = max(maxX, x - spacing)
        }

        return (positions, CGSize(width: maxX, height: y + rowHeight))
    }
}

#Preview {
    NavigationStack {
        SocialProofView()
            .environment({
                let store = OnboardingStore()
                store.selectedGoals = ["screen_time", "consistency", "present"]
                return store
            }())
    }
}
