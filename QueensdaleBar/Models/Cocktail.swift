import Foundation

struct Ingredient: Identifiable {
    let id = UUID()
    let name: String
    let amount: String
}

enum CocktailCategory: String, CaseIterable {
    case sour, martini, classic, batch, condiment

    var label: String {
        switch self {
        case .sour: return "Sours"
        case .martini: return "Martinis"
        case .classic: return "Classics"
        case .batch: return "Batch"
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
}
