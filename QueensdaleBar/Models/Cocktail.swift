import Foundation

struct Ingredient: Identifiable {
    let id = UUID()
    let name: String
    let amount: String
    let scalable: Bool

    init(name: String, amount: String, scalable: Bool = true) {
        self.name = name
        self.amount = amount
        self.scalable = scalable
    }
}

enum CocktailCategory: String, CaseIterable {
    case sour, martini, classic, batch, frozen, condiment

    var label: String {
        switch self {
        case .sour: return "Sours"
        case .martini: return "Martinis"
        case .classic: return "Classics"
        case .batch: return "Batch"
        case .frozen: return "Frozen"
        case .condiment: return "Condiments"
        }
    }
}

struct Cocktail: Identifiable {
    let id = UUID()
    let name: String
    let tag: String
    let category: CocktailCategory
    let glass: String?
    let spirits: [String]
    let ingredients: [Ingredient]
    let notes: String?
    let servings: Double?
    let garnish: String?
    let glassNote: String?

    init(
        name: String, tag: String, category: CocktailCategory, glass: String?,
        spirits: [String], ingredients: [Ingredient], notes: String?, servings: Double? = nil,
        garnish: String? = nil, glassNote: String? = nil
    ) {
        self.name = name
        self.tag = tag
        self.category = category
        self.glass = glass
        self.spirits = spirits
        self.ingredients = ingredients
        self.notes = notes
        self.servings = servings
        self.garnish = garnish
        self.glassNote = glassNote
    }

    var canFavorite: Bool {
        category != .batch || name == "Eleven 35"
    }

    // A couple of names (Margarita, Negroni) are shared between an unrelated
    // classic and batch recipe, so favouriting needs a key that tells them apart.
    var favoriteKey: String {
        "\(name)|||\(category.rawValue)"
    }

    var isBatchStyle: Bool {
        category == .batch || category == .frozen
    }

    /// Sum of scalable ingredients' ml-equivalent amounts — the recipe's base batch volume.
    var baseVolumeMl: Double {
        ingredients.reduce(0) { sum, ing in
            guard ing.scalable else { return sum }
            return sum + (MlEquivalent.of(ing.amount) ?? 0)
        }
    }
}

enum MlEquivalent {
    private static let dashToMl = 0.9

    static func of(_ amount: String) -> Double? {
        if amount.contains("–") || amount.contains("—") || amount.contains("-") { return nil }
        if let ml = firstMatch(#"^(\d+(?:\.\d+)?)\s*ml$"#, in: amount) {
            return Double(ml)
        }
        if let dashes = firstMatch(#"^(\d+(?:\.\d+)?)\s*dash(es)?$"#, in: amount) {
            return Double(dashes).map { $0 * dashToMl }
        }
        return nil
    }

    private static func firstMatch(_ pattern: String, in text: String) -> String? {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return nil }
        let range = NSRange(text.startIndex..., in: text)
        guard let match = regex.firstMatch(in: text, range: range),
              let r = Range(match.range(at: 1), in: text) else { return nil }
        return String(text[r])
    }
}
