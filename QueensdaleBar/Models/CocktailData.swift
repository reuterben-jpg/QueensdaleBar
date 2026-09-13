import Foundation

enum CocktailData {
    static let all: [Cocktail] = [
        // Sours
        Cocktail(
            name: "Amaretto Sour", tag: "Sour", category: .sour, glass: "Rocks Glass or Coupe Glass",
            spirits: ["amaretto"],
            ingredients: [
                Ingredient(name: "Amaretto", amount: "30ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Bitters", amount: "2 dashes"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, then strain — over fresh ice into a rocks glass, or up into a chilled coupe, to preference.",
            garnish: "Maraschino cherry"
        ),
        Cocktail(
            name: "Mezcal Sour", tag: "Sour", category: .sour, glass: "Sours Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Mezcal", amount: "60ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice and double strain. Serve Up in a chilled sours glass."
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
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe, served up. Equal parts — no adjustments needed."
        ),
        Cocktail(
            name: "Pisco Sour", tag: "Sour", category: .sour, glass: "Sours Glass",
            spirits: ["pisco"],
            ingredients: [
                Ingredient(name: "Pisco", amount: "60ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Sugar Syrup", amount: "20ml"),
                Ingredient(name: "Egg White", amount: "1"),
                Ingredient(name: "Angostura Bitters", amount: "3 drops"),
            ],
            notes: "Add all ingredients except the bitters to a shaker. Reverse dry shake — shake with ice first, strain, then dry shake without ice for a silkier foam. Serve Up in a chilled sours glass and dot the bitters on top.",
            garnish: "3 drops of Angostura Bitters dotted on the foam — for show and aroma, not shaken in"
        ),
        // Martinis
        Cocktail(
            name: "Espresso Martini", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Espresso", amount: "30ml"),
                Ingredient(name: "Vodka", amount: "45ml"),
                Ingredient(name: "Coffee Liqueur", amount: "30ml"),
                Ingredient(name: "Sugar Syrup (salted)", amount: "7ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice — heavily, to build the espresso crema. Double strain into a chilled martini glass, served up."
        ),
        Cocktail(
            name: "Lychee Martini", tag: "Martini", category: .martini, glass: "Coupe Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Sake or Vodka", amount: "30ml"),
                Ingredient(name: "Lychee Liqueur", amount: "15ml"),
                Ingredient(name: "Lychee Juice", amount: "15ml"),
                Ingredient(name: "Sugar Syrup", amount: "10ml"),
                Ingredient(name: "Lemon Juice", amount: "10ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice, double strain into a chilled coupe, served up. Imperial Treasure style."
        ),
        Cocktail(
            name: "Martini (Dickens)", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "60ml"),
                Ingredient(name: "Vermouth (Dry)", amount: "10ml"),
                Ingredient(name: "Orange Bitters", amount: "2 dashes"),
                Ingredient(name: "Lemon Twist", amount: "1"),
            ],
            notes: "Add all ingredients to a mixing glass, stir over lots of ice for 60 seconds — no shortcuts. Strain up into a well-chilled martini glass.",
            garnish: "Expressed lemon twist, dropped in"
        ),
        Cocktail(
            name: "Passionfruit Martini", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Fresh Passionfruit", amount: "1"),
                Ingredient(name: "Vodka", amount: "60ml"),
                Ingredient(name: "Passionfruit Syrup", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled martini glass, served up.",
            garnish: "Half a passionfruit, floated on top"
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
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe, served up. Make the honey syrup 2:1 honey to warm water."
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
                Ingredient(name: "Island Girl Hot Sauce", amount: "1 tsp"),
                Ingredient(name: "Black Pepper", amount: "2 cracks"),
                Ingredient(name: "Celery Salt", amount: "1 pinch"),
            ],
            notes: "Add all ingredients except the tomato juice to a mixing glass with ice and stir together; add the tomato juice and stir gently to combine — don't shake, it bruises the mix. Strain over fresh ice into a highball glass."
        ),
        Cocktail(
            name: "Gimlet", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "45ml"),
                Ingredient(name: "Lime", amount: "1"),
                Ingredient(name: "Lime Cordial / Sugar Syrup", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice — the fresh lime juice won't stay clear if stirred. Double strain into a chilled coupe, served up."
        ),
        Cocktail(
            name: "Japanese Penicillin", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Nikka Whisky", amount: "45ml"),
                Ingredient(name: "Whisky (Lagavulin)", amount: "15ml"),
                Ingredient(name: "Honey Water", amount: "20ml"),
                Ingredient(name: "Ginger Syrup", amount: "15ml"),
                Ingredient(name: "Lemon Juice", amount: "20ml"),
            ],
            notes: "Add all ingredients except the Whisky (Lagavulin) to a shaker, shake with ice, strain over a large ice cube into a rocks glass. Float the Whisky (Lagavulin) on top — it's a float, not mixed in up front."
        ),
        Cocktail(
            name: "Jungle Bird", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "Rum (Dark)", amount: "45ml"),
                Ingredient(name: "Pineapple Juice", amount: "45ml"),
                Ingredient(name: "Campari", amount: "22.5ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
                Ingredient(name: "Simple Syrup", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice, strain into a rocks glass filled with crushed ice. A serious tiki drink — bitter, tropical, smoky."
        ),
        Cocktail(
            name: "Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Triple Sec", amount: "30ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, strain over fresh ice into a rocks glass.",
            glassNote: "rim optional — plain salt or the Margarita Salt Mix, see Prep tab"
        ),
        Cocktail(
            name: "Martinez", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "40ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "15ml"),
                Ingredient(name: "Dry Curaçao", amount: "5ml"),
                Ingredient(name: "Angostura Bitters", amount: "3 drops"),
                Ingredient(name: "Maraschino Liqueur", amount: "1 dash"),
                Ingredient(name: "Orange Peel", amount: "1"),
            ],
            notes: "Add all ingredients to a mixing glass, stir with ice, strain up into a chilled coupe.",
            garnish: "Expressed orange peel, dropped in"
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
            notes: "Add all ingredients to a mixing glass, stir with ice in stages — add ice gradually, stirring throughout to control dilution. Strain over a large rock into a rocks glass.",
            garnish: "Expressed orange twist, flamed if you can, dropped in"
        ),
        Cocktail(
            name: "Passionfruit Margarita", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Fresh Passionfruit", amount: "1"),
                Ingredient(name: "Tequila Reposado", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Triple Sec", amount: "30ml"),
                Ingredient(name: "Passionfruit Syrup", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe, served up."
        ),
        Cocktail(
            name: "Piña Colada", tag: "Classic", category: .classic, glass: "Hurricane Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "Rum (Light)", amount: "60ml"),
                Ingredient(name: "Pineapple Juice", amount: "60ml"),
                Ingredient(name: "Coco López", amount: "22ml"),
                Ingredient(name: "Lime Juice", amount: "7ml"),
                Ingredient(name: "Salt", amount: "pinch"),
            ],
            notes: "Add all ingredients to a blender with ice and blend until smooth, or shake hard with ice and strain over crushed ice for a lighter pour.",
            garnish: "Pineapple wedge and a cherry"
        ),
        Cocktail(
            name: "Spicy Paloma", tag: "Classic", category: .classic, glass: "Highball Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Blanco", amount: "50ml"),
                Ingredient(name: "Pink Grapefruit Juice", amount: "15ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
                Ingredient(name: "Agave Syrup", amount: "5ml"),
                Ingredient(name: "Island Girl Hot Sauce", amount: "½ tsp"),
                Ingredient(name: "Saline Solution", amount: "2–3 drops"),
                Ingredient(name: "Pink Grapefruit Soda", amount: "90–100ml"),
            ],
            notes: "Add all ingredients except the soda to a shaker and shake with ice. Double strain over fresh ice in a highball, top with grapefruit soda and stir gently once."
        ),
        Cocktail(
            name: "Tommy's Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Blanco", amount: "60ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "30ml"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice, strain over fresh ice into a rocks glass. No triple sec, no salt — just agave-forward and clean."
        ),
        Cocktail(
            name: "Negroni", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "30ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "30ml"),
                Ingredient(name: "Campari", amount: "30ml"),
            ],
            notes: "Add all ingredients to a mixing glass, stir with ice and serve on the rocks.",
            garnish: "Orange peel"
        ),
        Cocktail(
            name: "Manhattan", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Rye / Bourbon", amount: "60ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "30ml"),
                Ingredient(name: "Angostura Bitters", amount: "1 dash"),
            ],
            notes: "Add all ingredients to a mixing glass, stir with ice, double strain into a chilled coupe.",
            garnish: "Expressed orange twist and a maraschino cherry"
        ),
        Cocktail(
            name: "White Lady", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "50ml"),
                Ingredient(name: "Triple Sec", amount: "22.5ml"),
                Ingredient(name: "Lemon Juice", amount: "22.5ml"),
                Ingredient(name: "Sugar Syrup", amount: "7.5ml"),
                Ingredient(name: "Egg White", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice, dry shake without ice, then double strain into a chilled coupe.",
            garnish: "Expressed lemon twist"
        ),
        Cocktail(
            name: "French 75", tag: "Classic", category: .classic, glass: "Champagne Flute",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "45ml"),
                Ingredient(name: "Lemon Juice", amount: "15ml"),
                Ingredient(name: "Sugar Syrup", amount: "5ml"),
                Ingredient(name: "Champagne (to serve)", amount: "75ml"),
            ],
            notes: "Add the gin, lemon and syrup to a shaker, shake with ice, strain into a flute, top with champagne.",
            garnish: "Expressed lemon twist"
        ),
        Cocktail(
            name: "Kamikaze", tag: "Shooter", category: .classic, glass: "Shot Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Vodka", amount: "30ml"),
                Ingredient(name: "Triple Sec", amount: "15ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake with ice, double strain into a chilled shot glass.",
            garnish: "Lime wedge"
        ),
        Cocktail(
            name: "Daiquiri", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "Rum (Light)", amount: "50ml"),
                Ingredient(name: "Lime Juice", amount: "15ml"),
                Ingredient(name: "Sugar Syrup", amount: "10ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe.",
            garnish: "Expressed lime twist"
        ),
        Cocktail(
            name: "Godfather", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["whisky", "amaretto"],
            ingredients: [
                Ingredient(name: "Whisky", amount: "60ml"),
                Ingredient(name: "Amaretto", amount: "20ml"),
            ],
            notes: "Add all ingredients to a mixing glass, stir with ice, strain over a large rock.",
            garnish: "None"
        ),
        Cocktail(
            name: "Whisky Sour", tag: "Sour", category: .sour, glass: "Rocks Glass or Coupe Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Whisky", amount: "60ml"),
                Ingredient(name: "Lemon Juice", amount: "30ml"),
                Ingredient(name: "Sugar Syrup", amount: "20ml"),
                Ingredient(name: "Angostura Bitters", amount: "3 dashes"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, then double strain — over fresh ice into a rocks glass, or up into a chilled coupe, to preference."
        ),
        Cocktail(
            name: "Boulevardier", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Rye / Bourbon", amount: "45ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "22.5ml"),
                Ingredient(name: "Campari", amount: "22.5ml"),
            ],
            notes: "Add all ingredients to a mixing glass, stir with ice, strain over ice in a rocks glass.",
            garnish: "Orange twist"
        ),
        Cocktail(
            name: "Americano", tag: "Classic", category: .classic, glass: "Highball Glass",
            spirits: [],
            ingredients: [
                Ingredient(name: "Campari", amount: "45ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "45ml"),
                Ingredient(name: "Soda Water", amount: "75ml"),
            ],
            notes: "Build the Campari and vermouth over ice, stir briefly, then top with soda water.",
            garnish: "Orange wheel"
        ),
        Cocktail(
            name: "Hemingway Special Daiquiri", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["rum"],
            ingredients: [
                Ingredient(name: "Rum (Light)", amount: "105ml"),
                Ingredient(name: "Pink Grapefruit Juice", amount: "30ml"),
                Ingredient(name: "Maraschino Liqueur", amount: "22.5ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Sugar Syrup", amount: "15ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe.",
            garnish: "Maraschino cherry"
        ),
        Cocktail(
            name: "Last Word", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "30ml"),
                Ingredient(name: "Green Chartreuse", amount: "20ml"),
                Ingredient(name: "Maraschino Liqueur", amount: "20ml"),
                Ingredient(name: "Lime Juice", amount: "20ml"),
                Ingredient(name: "Water", amount: "7.5ml"),
            ],
            notes: "Add all ingredients to a shaker, shake hard with ice, double strain into a chilled coupe.",
            garnish: "Lime twist and a maraschino cherry"
        ),
        // Batch
        Cocktail(
            name: "Old Fashioned", tag: "", category: .batch, glass: "Rocks Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Rye / Bourbon", amount: "400ml"),
                Ingredient(name: "Simple Syrup", amount: "40ml"),
                Ingredient(name: "Angostura Bitters", amount: "10 dashes"),
                Ingredient(name: "Water", amount: "160ml"),
            ],
            notes: "Combine all ingredients in a bottle ahead of time. Serve over a large ice cube in a rocks glass. Makes approx. 8 servings.",
            servings: 8
        ),
        Cocktail(
            name: "Eleven 35", tag: "Milk Punch", category: .batch, glass: "Champagne Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "210ml"),
                Ingredient(name: "Passionfruit Purée", amount: "150ml"),
                Ingredient(name: "Fresh Lemon Juice", amount: "75ml"),
                Ingredient(name: "Vanilla Syrup", amount: "75ml"),
                Ingredient(name: "Simple Syrup", amount: "30ml"),
                Ingredient(name: "Saline / Salt", amount: "6 drops", scalable: false),
                Ingredient(name: "Whole Milk", amount: "150ml"),
                Ingredient(name: "Champagne (to serve)", amount: "45–50ml per glass", scalable: false),
            ],
            notes: "Combine all ingredients except the milk, then slowly pour that mixture into the milk and leave to curdle for 1 hour. Strain through a muslin cloth or coffee filter — repeat the straining if needed for clarity. Keeps refrigerated for up to a year. Serve 60ml up in a chilled champagne glass, no ice, topped with champagne.",
            servings: 11.5
        ),
        Cocktail(
            name: "Margarita", tag: "", category: .batch, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "480ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "240ml"),
                Ingredient(name: "Triple Sec", amount: "240ml"),
                Ingredient(name: "Water", amount: "120ml"),
            ],
            notes: "Combine all ingredients in a bottle and refrigerate. Serve over ice. Makes approx. 8 servings (1080ml).",
            servings: 8,
            glassNote: "salt rim with the Margarita Salt Mix, see Prep tab"
        ),
        Cocktail(
            name: "Negroni", tag: "", category: .batch, glass: "Rocks Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "240ml"),
                Ingredient(name: "Campari", amount: "240ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "240ml"),
                Ingredient(name: "Water", amount: "70ml"),
            ],
            notes: "Equal-parts ratio — no house version on file, adjust to taste. Combine all ingredients in a bottle, rests well for a few days in the fridge. Serve over a large ice cube. Makes approx. 8 servings (790ml).",
            servings: 8,
            garnish: "Orange twist"
        ),
        // Frozen
        Cocktail(
            name: "Frozen Margarita", tag: "Frozen — Ninja SLUSHi required", category: .frozen, glass: "Margarita Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "300ml"),
                Ingredient(name: "Triple Sec", amount: "90ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "180ml"),
                Ingredient(name: "Agave Nectar", amount: "90ml"),
                Ingredient(name: "Water", amount: "840ml"),
            ],
            notes: "REQUIRES a compressor-based frozen drink machine (Ninja SLUSHi or equivalent) — no ice, the machine freezes the liquid directly. Do not attempt with a blender + ice; ratios here are built for the compressor, not a blend. Combine all ingredients before freezing. Diluted to ~9.8% ABV / ~7–8% sugar to stay under the machine's ~16% ABV freezing ceiling and above its 4% sugar minimum. Makes 1500ml (~6 servings at 250ml). Halve for a 16oz machine rather than concentrating it. Chill mix before pouring in to speed freezing (15–60 min typical).",
            servings: 6,
            glassNote: "rim glasses with the Margarita Salt Mix, see Prep tab"
        ),
        Cocktail(
            name: "Spicy Frozen Margarita", tag: "Frozen — Ninja SLUSHi required", category: .frozen, glass: "Margarita Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "300ml"),
                Ingredient(name: "Triple Sec", amount: "90ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "180ml"),
                Ingredient(name: "Agave Nectar", amount: "90ml"),
                Ingredient(name: "Water", amount: "840ml"),
                Ingredient(name: "Island Girl Hot Sauce", amount: "2 tsp", scalable: false),
            ],
            notes: "REQUIRES a compressor-based frozen drink machine (Ninja SLUSHi or equivalent) — no ice, the machine freezes the liquid directly. Combine all ingredients before freezing. Same dilution as the standard Frozen Margarita (~9.8% ABV, ~7–8% sugar — hot sauce doesn't affect either). Makes 1500ml (~6 servings at 250ml). Taste once slushed and add another ½ tsp Island Girl if you want more heat — easier to add than remove.",
            servings: 6,
            glassNote: "rim glasses with the Margarita Salt Mix, see Prep tab"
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
