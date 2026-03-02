import SwiftUI

struct ReviewCard: View {
    let avatarURL: String
    let name: String
    let username: String
    let review: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: avatarURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Circle()
                        .fill(Color.white.opacity(0.1))
                }
                .frame(width: 40, height: 40)
                .clipShape(Circle())

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text(name)
                            .font(AppFont.bold(14))
                            .foregroundColor(.white)

                        HStack(spacing: 1) {
                            ForEach(0..<5, id: \.self) { _ in
                                Image(systemName: "star.fill")
                                    .font(.system(size: 10))
                                    .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                            }
                        }
                    }

                    Text(username)
                        .font(AppFont.regular(12))
                        .foregroundColor(.white.opacity(0.5))
                }
            }

            Text(review)
                .font(AppFont.regular(14))
                .foregroundColor(.white.opacity(0.9))
                .lineSpacing(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .frame(minHeight: 140, alignment: .top)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.08))
        )
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ReviewCard(
            avatarURL: "https://randomuser.me/api/portraits/women/44.jpg",
            name: "Sarah M.",
            username: "@sarahm",
            review: "I was spending 8+ hours on my phone daily. After using LockIn, I've cut that down to 3 hours. Life changing!"
        )
        .padding()
    }
}
