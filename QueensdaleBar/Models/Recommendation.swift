import Foundation

struct Recommendation: Identifiable {
    let id = UUID()
    let name: String
    let family: String
    let ingredients: [String]
    let note: String
    let urlString: String

    var url: URL { URL(string: urlString)! }
}

enum RecommendationData {
    static let all: [Recommendation] = [
        Recommendation(
            name: "French Connection",
            family: "Cognac & Amaretto",
            ingredients: ["Cognac / Brandy", "Amaretto"],
            note: "Two ingredients, stirred — pairs the Amaretto already stocked with the Cognac once it's ordered.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/2415/french-connection"
        ),
        Recommendation(
            name: "Sidecar",
            family: "Cognac",
            ingredients: ["Cognac / Brandy", "Triple Sec", "Lemon Juice", "Sugar Syrup"],
            note: "The Cognac equivalent of the White Lady, using the Triple Sec and lemon already on hand.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/4791/sidecar"
        ),
        Recommendation(
            name: "Sazerac",
            family: "Rye",
            ingredients: ["Rye / Bourbon", "Sugar Syrup", "Angostura Bitters", "Absinthe"],
            note: "New Orleans' own — built on the batch spirit and Angostura already stocked, with an absinthe rinse.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/3390/sazerac-new-orleans-style"
        ),
        Recommendation(
            name: "Aviation",
            family: "Gin",
            ingredients: ["Gin", "Maraschino Liqueur", "Crème de Violette", "Lemon Juice"],
            note: "The violet-hued classic — needs just one more bottle, Crème de Violette, alongside the Maraschino Liqueur already stocked.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/127/aviation-diffords-recipe"
        ),
    ]
}
