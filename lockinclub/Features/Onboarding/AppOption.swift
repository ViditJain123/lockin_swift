import SwiftUI

struct AppOption: Identifiable {
    let id: String
    let label: String
    let iconName: String
    let iconColor: Color
}

let appOptions: [AppOption] = [
    AppOption(id: "tiktok", label: "TikTok", iconName: "music.note", iconColor: .white),
    AppOption(id: "youtube", label: "YouTube", iconName: "play.rectangle.fill", iconColor: Color(red: 1.0, green: 0.0, blue: 0.0)),
    AppOption(id: "instagram", label: "Instagram", iconName: "camera.fill", iconColor: Color(red: 0.89, green: 0.25, blue: 0.37)),
    AppOption(id: "mobile_games", label: "Mobile Games", iconName: "gamecontroller.fill", iconColor: Color(red: 0.61, green: 0.35, blue: 0.71)),
    AppOption(id: "twitter", label: "Twitter (X)", iconName: "bubble.left.fill", iconColor: Color(red: 0.11, green: 0.63, blue: 0.95)),
    AppOption(id: "reddit", label: "Reddit", iconName: "globe", iconColor: Color(red: 1.0, green: 0.27, blue: 0.0)),
    AppOption(id: "discord", label: "Discord", iconName: "ellipsis.message.fill", iconColor: Color(red: 0.35, green: 0.40, blue: 0.95)),
    AppOption(id: "shopping", label: "Online Shopping", iconName: "cart.fill", iconColor: Color(red: 0.95, green: 0.61, blue: 0.07)),
    AppOption(id: "other", label: "Other Apps", iconName: "square.grid.2x2.fill", iconColor: Color(red: 0.58, green: 0.65, blue: 0.65)),
]
