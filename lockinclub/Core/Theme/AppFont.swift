import SwiftUI

enum AppFont {
    static func light(_ size: CGFloat) -> Font { .custom("Quicksand", size: size).weight(.light) }
    static func regular(_ size: CGFloat) -> Font { .custom("Quicksand", size: size).weight(.regular) }
    static func medium(_ size: CGFloat) -> Font { .custom("Quicksand", size: size).weight(.medium) }
    static func semiBold(_ size: CGFloat) -> Font { .custom("Quicksand", size: size).weight(.semibold) }
    static func bold(_ size: CGFloat) -> Font { .custom("Quicksand", size: size).weight(.bold) }
}
