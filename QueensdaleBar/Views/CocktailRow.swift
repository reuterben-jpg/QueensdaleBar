import SwiftUI

struct CocktailRow: View {
    let cocktail: Cocktail

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(cocktail.name)
                    .font(.system(size: 19, weight: .light, design: .serif))
                    .foregroundStyle(Theme.cream)
                Spacer(minLength: 8)
                if let glass = cocktail.glass {
                    Text(glass.uppercased())
                        .font(.system(size: 9, weight: .regular))
                        .tracking(1.5)
                        .foregroundStyle(Theme.gold)
                        .fixedSize()
                }
            }
            Text(cocktail.ingredients.map(\.name).joined(separator: " · "))
                .font(.system(size: 13, design: .serif))
                .italic()
                .foregroundStyle(Theme.muted)
        }
        .padding(.vertical, 8)
        .listRowBackground(Theme.bg)
        .listRowSeparatorTint(Theme.border)
    }
}
