import Foundation

enum CocktailData {
    static let all: [Cocktail] = [
        // Sours
        Cocktail(
            name: "Amaretto Sour", tag: "Sour", category: .sour, glass: "Coupe Glass",
            spirits: ["amaretto"],
            ingredients: [
                Ingredient(name: "Amaretto", amount: "30ml"),
                Ingredient(name: "Lemon or Lime", amount: "1"),
                Ingredient(name: "Bitters", amount: "1 dash"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Dry shake first, then shake with ice."
        ),
        Cocktail(
            name: "Mezcal Sour", tag: "Sour", category: .sour, glass: "Coupe Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Mezcal", amount: "60ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Dry shake, then shake with ice and double strain."
        ),
        Cocktail(
            name: "Naked & Famous", tag: "Sour", category: .sour, glass: "Coupe Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Mezcal", amount: "22.5ml"),
                Ingredient(name: "Aperol", amount: "22.5ml"),
                Ingredient(name: "Yellow Chartreuse", amount: "22.5ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "22.5ml"),
            ],
            notes: "Shake hard, double strain into a coupe. Equal parts — no adjustments needed."
        ),
        Cocktail(
            name: "Pisco Sour", tag: "Sour", category: .sour, glass: "Coupe Glass",
            spirits: ["pisco"],
            ingredients: [
                Ingredient(name: "Pisco", amount: "60ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Sugar Syrup", amount: "25ml"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Reverse dry shake — shake with ice first, strain, then dry shake for silkier foam."
        ),
        // Martinis
        Cocktail(
            name: "Espresso Martini", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Espresso", amount: "30ml"),
                Ingredient(name: "Vodka", amount: "45ml"),
                Ingredient(name: "Kahlúa", amount: "30ml"),
                Ingredient(name: "Sugar Syrup (salted)", amount: "7ml"),
            ],
            notes: "Shake hard with ice — heavily. Double strain into chilled coupe."
        ),
        Cocktail(
            name: "Lychee Martini", tag: "Martini", category: .martini, glass: "Coupe Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Vodka (or Sake)", amount: "30ml"),
                Ingredient(name: "Lychee Liqueur", amount: "15ml"),
                Ingredient(name: "Lychee Juice", amount: "15ml"),
                Ingredient(name: "Sugar Syrup", amount: "10ml"),
                Ingredient(name: "Lemon Juice", amount: "10ml"),
            ],
            notes: "Shake with ice, fine strain into a chilled coupe. Imperial Treasure style."
        ),
        Cocktail(
            name: "Martini (Dickens)", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "60ml"),
                Ingredient(name: "Dry Vermouth (Dolin Blanc)", amount: "10ml"),
                Ingredient(name: "Lemon Twist", amount: "1"),
            ],
            notes: "Stir over lots of ice for 60 seconds — no shortcuts. Strain into a well-chilled martini glass. Express the lemon twist over the top and drop in."
        ),
        Cocktail(
            name: "Passionfruit Martini", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Fresh Passionfruit", amount: "1"),
                Ingredient(name: "Vodka", amount: "60ml"),
                Ingredient(name: "Passionfruit Syrup", amount: "15ml"),
                Ingredient(name: "Passionfruit (to float)", amount: "½"),
            ],
            notes: "Shake and strain. Float half passionfruit on top."
        ),
        // Classics
        Cocktail(
            name: "Bee's Knees", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "60ml"),
                Ingredient(name: "Lemon Juice", amount: "22.5ml"),
                Ingredient(name: "Honey Syrup (2:1)", amount: "22.5ml"),
            ],
            notes: "Shake hard, fine strain into a chilled coupe. Make honey syrup 2:1 honey to warm water."
        ),
        Cocktail(
            name: "Bloody Mary", tag: "Classic", category: .classic, glass: "Highball Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Vodka (apple)", amount: "60ml"),
                Ingredient(name: "Tomato Juice", amount: "120ml"),
                Ingredient(name: "Lemon Juice", amount: "15ml"),
                Ingredient(name: "Horseradish", amount: "½ tsp"),
                Ingredient(name: "Worcestershire Sauce", amount: "4 drops"),
                Ingredient(name: "Pepper Sauce", amount: "1 tsp"),
                Ingredient(name: "Black Pepper", amount: "2 cracks"),
                Ingredient(name: "Celery Salt", amount: "1 pinch"),
            ],
            notes: "Stir all ingredients except tomato juice together, add juice and stir twice. Pour over ice and garnish."
        ),
        Cocktail(
            name: "Gimlet", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "45ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Lime Cordial / Sugar Syrup", amount: "15ml"),
            ],
            notes: "Stir or shake with ice. Strain into a chilled coupe."
        ),
        Cocktail(
            name: "Japanese Penicillin", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Nikka Whisky", amount: "45ml"),
                Ingredient(name: "Lagavulin", amount: "15ml"),
                Ingredient(name: "Honey Water", amount: "20ml"),
                Ingredient(name: "Ginger Syrup", amount: "15ml"),
                Ingredient(name: "Lemon Juice", amount: "20ml"),
            ],
            notes: "Shake with ice, strain over a large ice cube. Float Lagavulin if preferred."
        ),
        Cocktail(
            name: "Jungle Bird", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "Dark Rum", amount: "45ml"),
                Ingredient(name: "Pineapple Juice", amount: "45ml"),
                Ingredient(name: "Campari", amount: "22.5ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
                Ingredient(name: "Simple Syrup", amount: "15ml"),
            ],
            notes: "Shake with ice, strain over crushed ice. A serious tiki drink — bitter, tropical, smoky."
        ),
        Cocktail(
            name: "Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Triple Sec", amount: "30ml"),
            ],
            notes: "Salt rim optional. Shake with ice and strain."
        ),
        Cocktail(
            name: "Oaxacan Old Fashioned", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "45ml"),
                Ingredient(name: "Mezcal", amount: "15ml"),
                Ingredient(name: "Agave Nectar", amount: "5ml"),
                Ingredient(name: "Angostura Bitters", amount: "2 dashes"),
                Ingredient(name: "Mole Bitters", amount: "1 dash"),
            ],
            notes: "Stir with ice, strain over a large rock. Express an orange twist over the top."
        ),
        Cocktail(
            name: "Passionfruit Margarita", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Fresh Passionfruit", amount: "1"),
                Ingredient(name: "Tequila Reposado", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Triple Sec / Cointreau", amount: "30ml"),
                Ingredient(name: "Passionfruit Syrup", amount: "15ml"),
            ],
            notes: "Shake with ice and fine strain."
        ),
        Cocktail(
            name: "Piña Colada", tag: "Classic", category: .classic, glass: "Hurricane Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "White Rum", amount: "60ml"),
                Ingredient(name: "Pineapple Juice", amount: "60ml"),
                Ingredient(name: "Coco López", amount: "22ml"),
                Ingredient(name: "Lime Juice", amount: "7ml"),
                Ingredient(name: "Salt", amount: "pinch"),
            ],
            notes: "Blend with ice or shake well. Serve in a chilled glass."
        ),
        Cocktail(
            name: "Spicy Paloma", tag: "Classic", category: .classic, glass: "Highball Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Fortaleza Blanco", amount: "50ml"),
                Ingredient(name: "Pink Grapefruit Juice", amount: "15ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
                Ingredient(name: "Agave Syrup", amount: "5ml"),
                Ingredient(name: "Island Girl Hot Sauce", amount: "½ tsp"),
                Ingredient(name: "Saline Solution", amount: "2–3 drops"),
                Ingredient(name: "Pink Grapefruit Soda", amount: "90–100ml"),
            ],
            notes: "Shake everything except the soda with ice. Fine strain over fresh ice in a highball, top with grapefruit soda and stir gently once."
        ),
        Cocktail(
            name: "Tommy's Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Blanco or Reposado", amount: "60ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "30ml"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
            ],
            notes: "Shake with ice, strain over rocks. No triple sec, no salt — just agave-forward and clean."
        ),
        // Batch
        Cocktail(
            name: "Batch Old Fashioned", tag: "Batch", category: .batch, glass: "Rocks Glass",
            spirits: ["whisky", "rum"],
            ingredients: [
                Ingredient(name: "Rum / Rye / Bourbon", amount: "400ml"),
                Ingredient(name: "Simple Syrup", amount: "40ml"),
                Ingredient(name: "Angostura Bitters", amount: "10 dashes"),
                Ingredient(name: "Water", amount: "160ml"),
            ],
            notes: "Combine and bottle. Serve over a large ice cube. Makes approx. 8 servings."
        ),
        Cocktail(
            name: "Eleven 35", tag: "Milk Punch", category: .batch, glass: "Highball Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Hendrick's Gin", amount: "210ml"),
                Ingredient(name: "Passionfruit Purée", amount: "150ml"),
                Ingredient(name: "Fresh Lemon Juice", amount: "75ml"),
                Ingredient(name: "Vanilla Syrup", amount: "75ml"),
                Ingredient(name: "Simple Syrup", amount: "30ml"),
                Ingredient(name: "Saline / Salt", amount: "6 drops"),
                Ingredient(name: "Whole Milk", amount: "150ml"),
                Ingredient(name: "Champagne (to serve)", amount: "45–50ml per glass"),
            ],
            notes: "Pour into milk and leave 45 mins to curdle. Coffee strain and refrigerate. Serve 60ml over ice, topped with champagne."
        ),
        // Condiments — not cocktails, kept separate
        Cocktail(
            name: "Margarita Salt Mix", tag: "Condiment", category: .condiment, glass: nil,
            spirits: [],
            ingredients: [
                Ingredient(name: "Tajín", amount: "150g"),
                Ingredient(name: "Togarashi", amount: "50g"),
                Ingredient(name: "Salt", amount: "40g"),
            ],
            notes: "Mix together and use to rim glasses."
        ),
    ]

    static var realCocktails: [Cocktail] {
        all.filter { $0.category != .condiment }
    }

    static var condiments: [Cocktail] {
        all.filter { $0.category == .condiment }
    }
}
