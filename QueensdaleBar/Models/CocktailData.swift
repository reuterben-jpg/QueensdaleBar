import Foundation

enum CocktailData {
    static let all: [Cocktail] = [
        // Sours
        Cocktail(
            name: "Amaretto Sour", tag: "Sour", category: .sour, glass: "Rocks Glass",
            spirits: ["amaretto"],
            ingredients: [
                Ingredient(name: "Amaretto", amount: "30ml"),
                Ingredient(name: "Lemon Juice", amount: "22.5ml"),
                Ingredient(name: "Bitters", amount: "1 dash"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Dry shake without ice to emulsify the egg white, then shake hard with ice. Strain over fresh ice into a rocks glass."
        ),
        Cocktail(
            name: "Mezcal Sour", tag: "Sour", category: .sour, glass: "Sours Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Mezcal", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "25ml"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Dry shake without ice, then shake hard with ice and double strain. Serve up in a chilled sours glass."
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
            notes: "Shake hard with ice, fine strain into a chilled coupe, served up. Equal parts — no adjustments needed."
        ),
        Cocktail(
            name: "Pisco Sour", tag: "Sour", category: .sour, glass: "Sours Glass",
            spirits: ["pisco"],
            ingredients: [
                Ingredient(name: "Pisco", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "25ml"),
                Ingredient(name: "Sugar Syrup", amount: "25ml"),
                Ingredient(name: "Egg White", amount: "1"),
            ],
            notes: "Reverse dry shake — shake with ice first, strain, then dry shake without ice for a silkier foam. Serve up in a chilled sours glass."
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
            notes: "Shake hard with ice — heavily, to build the espresso crema. Double strain into a chilled martini glass, served up."
        ),
        Cocktail(
            name: "Lychee Martini", tag: "Martini", category: .martini, glass: "Coupe Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Sake", amount: "30ml"),
                Ingredient(name: "Lychee Liqueur", amount: "15ml"),
                Ingredient(name: "Lychee Juice", amount: "15ml"),
                Ingredient(name: "Sugar Syrup", amount: "10ml"),
                Ingredient(name: "Lemon Juice", amount: "10ml"),
            ],
            notes: "Shake with ice, fine strain into a chilled coupe, served up. Imperial Treasure style."
        ),
        Cocktail(
            name: "Martini (Dickens)", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "60ml"),
                Ingredient(name: "Vermouth (Dry)", amount: "10ml"),
                Ingredient(name: "Lemon Twist", amount: "1"),
            ],
            notes: "Stir over lots of ice for 60 seconds — no shortcuts. Strain up into a well-chilled martini glass. Express the lemon twist over the top and drop in."
        ),
        Cocktail(
            name: "Passionfruit Martini", tag: "Martini", category: .martini, glass: "Martini Glass",
            spirits: ["vodka"],
            ingredients: [
                Ingredient(name: "Fresh Passionfruit", amount: "1"),
                Ingredient(name: "Vodka", amount: "60ml"),
                Ingredient(name: "Passionfruit Syrup", amount: "15ml"),
                Ingredient(name: "Passionfruit", amount: "½"),
            ],
            notes: "Shake hard with ice, fine strain into a chilled martini glass, served up. Float half a passionfruit on top."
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
            notes: "Shake hard with ice, fine strain into a chilled coupe, served up. Make the honey syrup 2:1 honey to warm water."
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
            notes: "Stir all ingredients except the tomato juice together over ice, add the tomato juice and stir gently to combine — don't shake, it bruises the mix. Strain over fresh ice into a highball glass and garnish."
        ),
        Cocktail(
            name: "Gimlet", tag: "Classic", category: .classic, glass: "Coupe Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "45ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Lime Cordial / Sugar Syrup", amount: "15ml"),
            ],
            notes: "Shake with ice — the fresh lime juice won't stay clear if stirred. Fine strain into a chilled coupe, served up."
        ),
        Cocktail(
            name: "Japanese Penicillin", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["whisky"],
            ingredients: [
                Ingredient(name: "Nikka Whisky", amount: "45ml"),
                Ingredient(name: "Whisky", amount: "15ml"),
                Ingredient(name: "Honey Water", amount: "20ml"),
                Ingredient(name: "Ginger Syrup", amount: "15ml"),
                Ingredient(name: "Lemon Juice", amount: "20ml"),
            ],
            notes: "Shake with ice, strain over a large ice cube into a rocks glass. Float the Lagavulin on top if preferred."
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
            notes: "Shake with ice, strain into a rocks glass filled with crushed ice. A serious tiki drink — bitter, tropical, smoky."
        ),
        Cocktail(
            name: "Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Reposado", amount: "60ml"),
                Ingredient(name: "Lime Juice", amount: "30ml"),
                Ingredient(name: "Triple Sec", amount: "30ml"),
            ],
            notes: "Salt rim optional. Shake hard with ice, strain over fresh ice into a rocks glass."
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
            notes: "Stir with ice, strain up into a chilled coupe. Express the orange peel over the top and drop in."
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
            notes: "Stir with ice in stages — add ice gradually, stirring throughout to control dilution. Strain over a large rock into a rocks glass. Express an orange twist over the top (flame it first if you can) and drop in."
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
            notes: "Shake hard with ice, fine strain into a chilled coupe, served up."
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
            notes: "Blend with ice until smooth, or shake hard with ice and strain over crushed ice for a lighter pour. Serve in a hurricane glass with a pineapple wedge and cherry."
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
            notes: "Shake everything except the soda with ice. Fine strain over fresh ice in a highball, top with grapefruit soda and stir gently once."
        ),
        Cocktail(
            name: "Tommy's Margarita", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["tequila"],
            ingredients: [
                Ingredient(name: "Tequila Blanco", amount: "60ml"),
                Ingredient(name: "Fresh Lime Juice", amount: "30ml"),
                Ingredient(name: "Agave Nectar", amount: "15ml"),
            ],
            notes: "Shake with ice, strain over fresh ice into a rocks glass. No triple sec, no salt — just agave-forward and clean."
        ),
        Cocktail(
            name: "Negroni", tag: "Classic", category: .classic, glass: "Rocks Glass",
            spirits: ["gin"],
            ingredients: [
                Ingredient(name: "Gin", amount: "30ml"),
                Ingredient(name: "Vermouth (Sweet)", amount: "30ml"),
                Ingredient(name: "Campari", amount: "30ml"),
            ],
            notes: "Stir with ice and serve on the rocks. Garnish with orange peel."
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
            notes: "Combine and bottle ahead of time. Serve over a large ice cube in a rocks glass. Makes approx. 8 servings.",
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
            notes: "Pour into milk and leave 45 mins to curdle. Coffee strain and refrigerate. Serve 60ml up in a chilled champagne glass, no ice, topped with champagne.",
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
            notes: "Combine and bottle, refrigerate. Serve over ice, salt rim with house Tajín/Togarashi mix. Makes approx. 8 servings (1080ml).",
            servings: 8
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
            notes: "Equal-parts ratio — no house version on file, adjust to taste. Combine and bottle, rests well for a few days in the fridge. Serve over a large ice cube, orange twist. Makes approx. 8 servings (790ml).",
            servings: 8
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
            notes: "REQUIRES a compressor-based frozen drink machine (Ninja SLUSHi or equivalent) — no ice, the machine freezes the liquid directly. Do not attempt with a blender + ice; ratios here are built for the compressor, not a blend. Diluted to ~9.8% ABV / ~7–8% sugar to stay under the machine's ~16% ABV freezing ceiling and above its 4% sugar minimum. Makes 1500ml (~6 servings at 250ml). Halve for a 16oz machine rather than concentrating it. Chill mix before pouring in to speed freezing (15–60 min typical). Rim glasses with house Margarita Salt Mix.",
            servings: 6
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
            notes: "REQUIRES a compressor-based frozen drink machine (Ninja SLUSHi or equivalent) — no ice, the machine freezes the liquid directly. Same dilution as the standard Frozen Margarita (~9.8% ABV, ~7–8% sugar — hot sauce doesn't affect either). Makes 1500ml (~6 servings at 250ml). Taste once slushed and add another ½ tsp Island Girl if you want more heat — easier to add than remove. Rim glasses with Tajín/Togarashi salt mix.",
            servings: 6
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
