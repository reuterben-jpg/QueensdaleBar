import SwiftUI

struct CocktailRow: View {
    let cocktail: Cocktail
    @EnvironmentObject var reorderStore: ReorderStore
    @EnvironmentObject var favoritesStore: FavoritesStore

    private var missingIngredients: [String] {
        let owned = reorderStore.effectiveOwnedNames()
        return cocktail.ingredients.map(\.name).filter { !owned.contains($0) }
    }

    var body: some View {
        let missing = missingIngredients
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(cocktail.name)
                    .font(.system(size: 19, weight: .light, design: .serif))
                    .foregroundStyle(missing.isEmpty ? Theme.cream : Theme.muted)
                Spacer(minLength: 8)
                if let glass = cocktail.glass {
                    Text(glass.uppercased())
                        .font(.system(size: 9, weight: .regular))
                        .tracking(1.5)
                        .foregroundStyle(Theme.gold)
                        .fixedSize()
                        .opacity(missing.isEmpty ? 1 : 0.5)
                }
                if cocktail.canFavorite {
                    Button {
                        favoritesStore.toggle(cocktail.favoriteKey)
                    } label: {
                        Image(systemName: favoritesStore.isFavorite(cocktail.favoriteKey) ? "heart.fill" : "heart")
                            .foregroundStyle(favoritesStore.isFavorite(cocktail.favoriteKey) ? Theme.gold : Theme.muted)
                    }
                    .buttonStyle(.plain)
                }
            }
            ingredientsLine(missing: missing)
            if !missing.isEmpty {
                Text("Needs: \(missing.joined(separator: ", "))")
                    .font(.system(size: 10))
                    .tracking(0.5)
                    .foregroundStyle(Theme.accent)
            }
        }
        .padding(.vertical, 8)
        .listRowBackground(Theme.bg)
        .listRowSeparatorTint(Theme.border)
    }

    @ViewBuilder
    private func ingredientsLine(missing: [String]) -> some View {
        cocktail.ingredients.enumerated().reduce(Text("")) { partial, item in
            let (index, ingredient) = item
            let separator = index == 0 ? "" : " · "
            let isMissing = missing.contains(ingredient.name)
            let piece = Text(separator + ingredient.name)
                .foregroundColor(isMissing ? Theme.accent : Theme.muted)
            return partial + piece
        }
        .font(.system(size: 13, design: .serif))
        .italic()
        .opacity(missing.isEmpty ? 1 : 0.85)
    }
}
