import Foundation

struct StockCategoryData {
    let label: String
    let items: [String]
}

enum StockCatalog {
    static let categories: [StockCategoryData] = [
        StockCategoryData(label: "Spirits & Base Liquors", items: [
            "Bourbon", "Gin", "Mezcal",
            "Pisco", "Rum (Dark)", "Rum (Light)", "Rye", "Tequila Anejo", "Tequila Blanco",
            "Tequila Reposado", "Vodka", "Vodka (apple)", "Whisky",
        ]),
        StockCategoryData(label: "Liqueurs & Wine", items: [
            "Amaretto", "Aperol", "Campari", "Champagne (to serve)", "Dry Curaçao",
            "Coffee Liqueur", "Green Chartreuse", "Lychee Liqueur", "Maraschino Liqueur", "Sake",
            "Triple Sec", "Vermouth (Dry)", "Vermouth (Sweet)", "Yellow Chartreuse",
        ]),
        StockCategoryData(label: "Syrups & Sweeteners", items: [
            "Agave Nectar", "Agave Syrup", "Ginger Syrup", "Honey Syrup (2:1)",
            "Honey Water", "Lime Cordial / Sugar Syrup", "Passionfruit Syrup",
            "Simple Syrup", "Sugar Syrup", "Sugar Syrup (salted)", "Vanilla Syrup",
        ]),
        StockCategoryData(label: "Juices & Fresh Produce", items: [
            "Coco López", "Fresh Lemon Juice", "Fresh Lime Juice", "Fresh Passionfruit",
            "Lemon Juice", "Lime Juice", "Lychee Juice",
            "Passionfruit", "Passionfruit Purée", "Pineapple Juice",
            "Pink Grapefruit Juice", "Pink Grapefruit Soda", "Tomato Juice", "Whole Milk",
        ]),
        StockCategoryData(label: "Bitters, Sauces & Seasoning", items: [
            "Angostura Bitters", "Bitters", "Black Pepper", "Celery Salt", "Horseradish",
            "Island Girl Hot Sauce", "Mole Bitters", "Orange Bitters", "Pepper Sauce",
            "Saline / Salt", "Saline Solution", "Salt", "Tajín", "Togarashi", "Worcestershire Sauce",
        ]),
        StockCategoryData(label: "Other", items: ["Egg White", "Lemon Twist", "Water"]),
    ]

    // Brands pre-seeded the first time the app loads, mirroring bottles that used
    // to be listed as standalone ingredients before being folded into their base spirit.
    static let defaultBrands: [String: [String]] = [
        "Gin": ["Hendrick's"],
        "Tequila Blanco": ["Fortaleza"],
        "Whisky": ["Lagavulin", "Nikka Whisky"],
        "Coffee Liqueur": ["Kahlúa"],
    ]

    static func cleanQueryTerm(_ name: String) -> String {
        var result = name
        if let range = result.range(of: #"\s*\([^)]*\)"#, options: .regularExpression) {
            result.removeSubrange(range)
        }
        result = result.components(separatedBy: "/").first ?? result
        result = result.components(separatedBy: " or ").first ?? result
        return result.trimmingCharacters(in: .whitespaces)
    }

    static func diffordsURL(for name: String) -> URL {
        let query = cleanQueryTerm(name)
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        return URL(string: "https://www.diffordsguide.com/search-extended?area=cocktails&q=\(encoded)")!
    }

    static func ingredientIndex() -> [String: Int] {
        var counts: [String: Set<String>] = [:]
        for cocktail in CocktailData.all {
            for ingredient in cocktail.ingredients {
                counts[ingredient.name, default: []].insert(cocktail.name)
            }
        }
        return counts.mapValues { $0.count }
    }
}
