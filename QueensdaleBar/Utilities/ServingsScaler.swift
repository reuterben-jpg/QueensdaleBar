import Foundation

enum ServingsScaler {
    private static let unitPlurals: [String: String] = [
        "dash": "dashes", "drop": "drops", "crack": "cracks", "pinch": "pinches",
    ]
    private static let fractions: [String: Double] = [
        "½": 0.5, "¼": 0.25, "¾": 0.75, "⅓": 1.0 / 3.0, "⅔": 2.0 / 3.0,
    ]
    private static let amountPattern = try? NSRegularExpression(
        pattern: #"^(\d+(?:\.\d+)?|[½¼¾⅓⅔])(\s*)(.*)$"#
    )

    static func scale(_ amount: String, by multiplier: Int) -> String {
        scale(amount, by: Double(multiplier))
    }

    static func scale(_ amount: String, by multiplier: Double, scalable: Bool = true) -> String {
        guard multiplier != 1 else { return amount }
        guard scalable else { return amount }
        if amount.contains("–") || amount.contains("—") || amount.contains("-") { return amount }
        guard let regex = amountPattern else { return amount }

        let range = NSRange(amount.startIndex..., in: amount)
        guard let match = regex.firstMatch(in: amount, range: range) else { return amount }

        func group(_ index: Int) -> String {
            guard let r = Range(match.range(at: index), in: amount) else { return "" }
            return String(amount[r])
        }

        let qtyRaw = group(1)
        let sep = group(2)
        let rest = group(3)

        let qty = fractions[qtyRaw] ?? Double(qtyRaw) ?? 1
        var scaled = qty * multiplier
        if isDash(rest) { scaled = (scaled * 2).rounded() / 2 }
        let num = formatNumber(scaled)

        if rest.isEmpty { return num }
        return num + sep + pluralize(rest, scaled)
    }

    private static func isDash(_ word: String) -> Bool {
        let lower = word.lowercased()
        return lower == "dash" || lower == "dashes"
    }

    private static func formatNumber(_ n: Double) -> String {
        let rounded = (n * 100).rounded() / 100
        if rounded == rounded.rounded() {
            return String(Int(rounded))
        }
        let oneDecimal = (rounded * 10).rounded() / 10
        return String(oneDecimal)
    }

    private static func pluralize(_ word: String, _ n: Double) -> String {
        let lower = word.lowercased()
        for (singular, plural) in unitPlurals where lower == singular || lower == plural {
            return n == 1 ? singular : plural
        }
        return word
    }
}
