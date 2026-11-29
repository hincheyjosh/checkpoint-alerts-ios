import SwiftUI

/// Joshua's color scheme, Nov 29, 2026.
/// Dark mode: black background, dark gray #242526 boxes, white text.
/// Light mode: white background, light gray #F0F2F5 boxes, black text.
/// Both modes: Facebook blue #1877F2 highlights.
/// The system light/dark setting picks which side of each dynamic
/// color is used, so no in-app toggle is needed.
extension Color {
    /// Facebook blue, #1877F2.
    static let facebookBlue = Color(
        red: 0x18 / 255.0,
        green: 0x77 / 255.0,
        blue: 0xF2 / 255.0
    )

    /// App background: black in dark mode, white in light mode.
    static let appBackground = Color(UIColor { trait in
        trait.userInterfaceStyle == .dark ? .black : .white
    })

    /// Card / text-box background: #242526 in dark mode, #F0F2F5 in light.
    static let cardBackground = Color(UIColor { trait in
        if trait.userInterfaceStyle == .dark {
            return UIColor(red: 0x24 / 255.0, green: 0x25 / 255.0, blue: 0x26 / 255.0, alpha: 1)
        }
        return UIColor(red: 0xF0 / 255.0, green: 0xF2 / 255.0, blue: 0xF5 / 255.0, alpha: 1)
    })

    /// Secondary text: #B0B3B8 in dark mode, #65676B in light mode.
    static let appSecondaryText = Color(UIColor { trait in
        if trait.userInterfaceStyle == .dark {
            return UIColor(red: 0xB0 / 255.0, green: 0xB3 / 255.0, blue: 0xB8 / 255.0, alpha: 1)
        }
        return UIColor(red: 0x65 / 255.0, green: 0x67 / 255.0, blue: 0x6B / 255.0, alpha: 1)
    })
}
