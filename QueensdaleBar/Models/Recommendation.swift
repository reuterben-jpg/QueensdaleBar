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
            name: "White Lady",
            family: "Gin",
            ingredients: ["Gin", "Triple Sec", "Lemon Juice", "Sugar Syrup", "Egg White"],
            note: "A 1929 Ritz creation, built entirely from what's already behind the bar for the Margarita and Bee's Knees.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/2091/white-lady"
        ),
        Recommendation(
            name: "French 75",
            family: "Gin · Champagne",
            ingredients: ["Gin", "Lemon Juice", "Sugar Syrup", "Champagne"],
            note: "Puts the Champagne kept for Eleven 35 to work with gin and lemon you already stock. Paris bar heritage, Ritz-adjacent.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/790/french-75"
        ),
        Recommendation(
            name: "Kamikaze",
            family: "Vodka",
            ingredients: ["Vodka", "Triple Sec", "Lime Juice"],
            note: "A simple three-ingredient shaken classic from vodka, triple sec and lime you already keep on hand.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/1087/kamikaze"
        ),
        Recommendation(
            name: "Daiquiri",
            family: "Rum",
            ingredients: ["Rum (Light)", "Lime Juice", "Sugar Syrup"],
            note: "The original rum sour — a natural companion to the Jungle Bird and Piña Colada already on your list.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/611/daiquiri-diffords-recipe"
        ),
        Recommendation(
            name: "Godfather",
            family: "Whisky · Amaretto",
            ingredients: ["Scotch Whisky", "Amaretto", "Bitters"],
            note: "Pairs your Lagavulin with the Amaretto from the Amaretto Sour — two bottles you already own, never paired.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/864/godfather-cocktail"
        ),
        Recommendation(
            name: "Whiskey Sour",
            family: "Whisky",
            ingredients: ["Bourbon", "Lemon Juice", "Sugar Syrup", "Angostura Bitters", "Egg White"],
            note: "The sour family's original — completes the set alongside your Amaretto, Pisco and Mezcal Sours.",
            urlString: "https://www.diffordsguide.com/cocktails/recipe/2083/whiskey-sour-diffords-recipe"
        ),
    ]
}
