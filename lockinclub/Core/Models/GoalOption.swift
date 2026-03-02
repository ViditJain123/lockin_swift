import Foundation

struct GoalOption: Identifiable {
    let id: String
    let emoji: String
    let label: String
}

let goalOptions: [GoalOption] = [
    GoalOption(id: "screen_time", emoji: "📱", label: "Reduce Screen Time"),
    GoalOption(id: "late_night", emoji: "🌙", label: "Quit late-night / early-morning scrolling"),
    GoalOption(id: "consistency", emoji: "💪", label: "Build consistency & self-control"),
    GoalOption(id: "study", emoji: "📚", label: "Better focus for study"),
    GoalOption(id: "work", emoji: "💼", label: "Improved productivity at work"),
    GoalOption(id: "present", emoji: "🧘", label: "Be more present"),
    GoalOption(id: "social", emoji: "👥", label: "Less social isolation"),
]
