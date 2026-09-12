import Foundation

struct PrepItem: Identifiable {
    let id = UUID()
    let name: String
    let note: String
}

struct PrepSection: Identifiable {
    let id = UUID()
    let title: String
    let items: [PrepItem]
}

enum PrepContent {
    static let sections: [PrepSection] = [
        PrepSection(title: "House Syrups & Mixes", items: [
            PrepItem(name: "Simple Syrup", note: "Equal parts sugar and warm water by volume, stirred until fully dissolved. Keeps refrigerated for about a month."),
            PrepItem(name: "Honey Syrup (2:1)", note: "Two parts honey to one part warm water, stirred until loosened and combined."),
            PrepItem(name: "Sugar Syrup (salted)", note: "Standard simple syrup with a small pinch of salt dissolved in — rounds out the Espresso Martini."),
        ]),
        PrepSection(title: "Techniques", items: [
            PrepItem(name: "Dry Shake", note: "Shake all ingredients without ice first to emulsify egg white, then add ice and shake again to chill."),
            PrepItem(name: "Fine / Double Strain", note: "Pour through a Hawthorne strainer and a fine mesh strainer together to catch ice shards and pulp for a silky pour."),
            PrepItem(name: "Express a Twist", note: "Pinch a citrus peel skin-side down over the drink to spray its oils across the surface, then rub the rim and drop it in."),
            PrepItem(name: "Rim a Glass", note: "Run a citrus wedge around the rim, then dip in salt, sugar, or a spice mix like the Margarita Salt Mix below."),
        ]),
        PrepSection(title: "Batching for a Party", items: [
            PrepItem(name: "Scaling a recipe", note: "Open any cocktail and use the Servings control to scale ingredient amounts up for a group — the ratios stay exact."),
            PrepItem(name: "Batch dilution", note: "When batching ahead, hold back the water a stirred drink would normally get from ice (see Old Fashioned) and add it just before serving, then chill or serve over ice."),
        ]),
    ]
}
