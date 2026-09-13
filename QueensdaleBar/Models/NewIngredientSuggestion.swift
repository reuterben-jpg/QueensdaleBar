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
            name: "Absinthe",
            category: "Spirits & Base Liquors",
            unlocks: ["Sazerac"],
            note: "A rinse is all it takes — turns the Rye/Bourbon and Angostura already stocked into a Sazerac."
        ),
        NewIngredientSuggestion(
            name: "Crème de Violette",
            category: "Liqueurs & Wine",
            unlocks: ["Aviation"],
            note: "Paired with the Maraschino Liqueur already in stock, completes the Aviation from gin and lemon already on hand."
        ),
    ]
}
