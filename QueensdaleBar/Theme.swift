import SwiftUI

extension Color {
    init(hex: String) {
        var hexString = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexString = hexString.replacingOccurrences(of: "#", with: "")
        var rgbValue: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&rgbValue)
        let r = Double((rgbValue & 0xFF0000) >> 16) / 255
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255
        let b = Double(rgbValue & 0x0000FF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum Theme {
    static let bg = Color(hex: "1c1a17")
    static let surface = Color(hex: "242220")
    static let card = Color(hex: "2c2924")
    static let border = Color(hex: "423c31")
    static let gold = Color(hex: "c9a84c")
    static let goldLight = Color(hex: "e8c97a")
    static let cream = Color(hex: "f5f0e8")
    static let muted = Color(hex: "7a6f62")
    static let accent = Color(hex: "8b3a2a")
}
