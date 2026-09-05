import Foundation

struct StockCategoryData {
    let label: String
    let items: [String]
}

enum StockCatalog {
    static let categories: [StockCategoryData] = [
        StockCategoryData(label: "Spirits & Base Liquors", items: [
            "Pisco", "Mezcal", "Vodka", "Vodka (apple)", "Vodka (or Sake)",
            "Tequila Reposado", "Tequila Blanco or Reposado", "Fortaleza Blanco",
            "Gin", "Hendrick's Gin", "White Rum", "Dark Rum", "Rum / Rye / Bourbon",
            "Nikka Whisky", "Lagavulin", "Champagne (to serve)",
        ]),
        StockCategoryData(label: "Liqueurs & Fortified Wine", items: [
            "Amaretto", "Kahlúa", "Triple Sec", "Triple Sec / Cointreau",
            "Lychee Liqueur", "Dry Vermouth (Dolin Blanc)", "Aperol", "Campari", "Yellow Chartreuse",
        ]),
        StockCategoryData(label: "Syrups & Sweeteners", items: [
            "Sugar Syrup", "Sugar Syrup (salted)", "Agave Nectar", "Agave Syrup",
            "Ginger Syrup", "Passionfruit Syrup", "Vanilla Syrup", "Simple Syrup",
            "Honey Water", "Honey Syrup (2:1)", "Lime Cordial / Sugar Syrup",
        ]),
        StockCategoryData(label: "Juices & Fresh Produce", items: [
            "Lemon or Lime", "Lime", "Lime Juice", "Lemon Juice", "Fresh Lime Juice",
            "Fresh Lemon Juice", "Fresh Passionfruit", "Passionfruit (to float)",
            "Passionfruit Purée", "Pineapple Juice", "Coco López", "Lychee Juice",
            "Tomato Juice", "Pink Grapefruit Juice", "Pink Grapefruit Soda", "Whole Milk",
        ]),
        StockCategoryData(label: "Bitters, Sauces & Seasoning", items: [
            "Bitters", "Orange Bitters", "Angostura Bitters", "Mole Bitters",
            "Worcestershire Sauce", "Pepper Sauce", "Island Girl Hot Sauce", "Horseradish",
            "Black Pepper", "Celery Salt", "Salt", "Saline / Salt", "Saline Solution",
            "Tajín", "Togarashi",
        ]),
        StockCategoryData(label: "Other", items: ["Egg White", "Water", "Lemon Twist"]),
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
