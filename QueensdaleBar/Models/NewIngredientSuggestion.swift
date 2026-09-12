import Foundation

struct NewIngredientSuggestion: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let unlocks: [String]
    let note: String
}

enum SuggestionData {
    static let all: [NewIngredientSuggestion] = [
        NewIngredientSuggestion(
            name: "Cognac / Brandy",
            category: "Spirits & Base Liquors",
            unlocks: ["French Connection", "Sidecar"],
            note: "Pairs with the Amaretto and Cointreau already behind the bar for two more short, classic builds."
        ),
        NewIngredientSuggestion(
            name: "Maraschino Liqueur (e.g. Luxardo)",
            category: "Liqueurs & Wine",
            unlocks: ["Hemingway Special Daiquiri (Papa Doble)"],
            note: "Turns the white rum, pink grapefruit juice and lime already in stock into Hemingway's own daiquiri."
        ),
    ]
}
