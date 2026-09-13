import SwiftUI

private enum IdeasMode: String, CaseIterable {
    case roulette = "Ben's Choice"
    case cocktails = "Cocktails"
    case barStock = "Bar Stock"
}

private struct RouletteOption: Identifiable {
    let value: String
    let label: String
    var id: String { value }
}

struct RecommendationsView: View {
    @State private var mode: IdeasMode = .roulette
    @State private var rouletteStyle = "all"
    @State private var rouletteSpirit = "all"
    @State private var rouletteFavoritesOnly = false
    @State private var rouletteChoice: Cocktail?
    @EnvironmentObject var reorderStore: ReorderStore
    @EnvironmentObject var favoritesStore: FavoritesStore

    private var pendingSuggestions: [NewIngredientSuggestion] {
        SuggestionData.all.filter { !reorderStore.isOwnedExtra($0.name) }
    }

    private let rouletteStyleOptions = [
        RouletteOption(value: "all", label: "All Styles"),
        RouletteOption(value: "sour", label: "Sours"),
        RouletteOption(value: "martini", label: "Martinis"),
        RouletteOption(value: "classic", label: "Classics"),
        RouletteOption(value: "batch", label: "Batch"),
        RouletteOption(value: "frozen", label: "Frozen"),
    ]

    private let rouletteSpiritOptions = [
        RouletteOption(value: "all", label: "All Spirits"),
        RouletteOption(value: "vodka", label: "Vodka"),
        RouletteOption(value: "gin", label: "Gin"),
        RouletteOption(value: "tequila", label: "Tequila / Mezcal"),
        RouletteOption(value: "whisky", label: "Whisky"),
        RouletteOption(value: "rum", label: "Rum"),
        RouletteOption(value: "pisco", label: "Pisco"),
        RouletteOption(value: "amaretto", label: "Amaretto"),
    ]

    private var roulettePool: [Cocktail] {
        var base = CocktailData.realCocktails
        if rouletteStyle != "all" { base = base.filter { $0.category.rawValue == rouletteStyle } }
        if rouletteSpirit != "all" { base = base.filter { $0.spirits.contains(rouletteSpirit) } }
        // Same convention as the main menu: browsing broadly shouldn't surface
        // batch-format drinks unless Batch is explicitly chosen — Eleven 35 excepted.
        if rouletteSpirit == "all" && rouletteStyle != "batch" {
            base = base.filter { $0.category != .batch || $0.name == "Eleven 35" }
        }
        if rouletteFavoritesOnly {
            base = base.filter { favoritesStore.isFavorite($0.favoriteKey) }
        }
        return base
    }

    private func spinRoulette() {
        rouletteChoice = roulettePool.randomElement()
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Mode", selection: $mode) {
                    ForEach(IdeasMode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)

                ScrollView {
                    if mode == .cocktails {
                        cocktailsSection
                    } else if mode == .barStock {
                        barStockSection
                    } else {
                        rouletteSection
                    }
                }
            }
            .background(Theme.bg.ignoresSafeArea())
            .navigationTitle("Ideas")
            .navigationBarTitleDisplayMode(.inline)
        }
        .preferredColorScheme(.dark)
    }

    private var cocktailsSection: some View {
        VStack(alignment: .leading, spacing: 22) {
            VStack(spacing: 10) {
                Text("RECOMMENDED FOR YOU")
                    .font(.system(size: 10))
                    .tracking(4)
                    .foregroundStyle(Theme.gold)
                Text("Difford's Guide classics — each just one bottle away from what you already stock.")
                    .font(.system(size: 15, design: .serif))
                    .italic()
                    .foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 8)

            ForEach(RecommendationData.all) { recommendation in
                RecommendationRow(recommendation: recommendation)
            }
        }
        .padding(24)
    }

    private var rouletteSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(spacing: 10) {
                Text("BEN'S CHOICE")
                    .font(.system(size: 10))
                    .tracking(4)
                    .foregroundStyle(Theme.gold)
                Text("Can't decide? Let the house make the call — narrow it down by style or spirit first if you like.")
                    .font(.system(size: 15, design: .serif))
                    .italic()
                    .foregroundStyle(Theme.muted)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 8)

            rouletteChips(rouletteStyleOptions, selection: $rouletteStyle)
            rouletteChips(rouletteSpiritOptions, selection: $rouletteSpirit)

            HStack {
                Button {
                    rouletteFavoritesOnly.toggle()
                } label: {
                    Text("♥ FAVOURITES ONLY")
                        .font(.system(size: 10))
                        .tracking(1.5)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 7)
                        .foregroundStyle(rouletteFavoritesOnly ? Theme.gold : Theme.muted)
                        .overlay(
                            RoundedRectangle(cornerRadius: 2)
                                .stroke(rouletteFavoritesOnly ? Theme.gold : Theme.border, lineWidth: 1)
                        )
                }
                .buttonStyle(.plain)
                Spacer()
            }

            Button(action: spinRoulette) {
                Text("🍸 Shake Me Up, Ben")
                    .font(.system(size: 11))
                    .tracking(2)
                    .foregroundStyle(Theme.goldLight)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.plain)

            if let choice = rouletteChoice {
                RouletteResultCard(cocktail: choice, onRespin: spinRoulette)
            } else if roulettePool.isEmpty {
                Text("No cocktails match that combination — try widening the filters.")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.muted)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
            }
        }
        .padding(24)
    }

    @ViewBuilder
    private func rouletteChips(_ options: [RouletteOption], selection: Binding<String>) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(options) { option in
                    Button {
                        selection.wrappedValue = option.value
                    } label: {
                        Text(option.label.uppercased())
                            .font(.system(size: 10))
                            .tracking(1.5)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 7)
                            .foregroundStyle(selection.wrappedValue == option.value ? Theme.gold : Theme.muted)
                            .overlay(
                                RoundedRectangle(cornerRadius: 2)
                                    .stroke(selection.wrappedValue == option.value ? Theme.gold : Theme.border, lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var barStockSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("BROADEN YOUR BAR")
                .font(.system(size: 10))
                .tracking(4)
                .foregroundStyle(Theme.gold)
                .frame(maxWidth: .infinity)
                .padding(.top, 8)
            Text("Bottles that would unlock real Difford's Guide classics with what's already in stock.")
                .font(.system(size: 15, design: .serif))
                .italic()
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.bottom, 4)

            if pendingSuggestions.isEmpty {
                Text("All suggestions are already in your bar — check Bar Stock to see them.")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.muted)
                    .padding(.vertical, 8)
            } else {
                ForEach(pendingSuggestions) { suggestion in
                    SuggestionRow(suggestion: suggestion)
                }
            }
        }
        .padding(24)
    }
}

private struct RecommendationRow: View {
    let recommendation: Recommendation

    var body: some View {
        Link(destination: recommendation.url) {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    Text(recommendation.name)
                        .font(.system(size: 21, weight: .light, design: .serif))
                        .foregroundStyle(Theme.cream)
                    Spacer(minLength: 8)
                    Text(recommendation.family.uppercased())
                        .font(.system(size: 9))
                        .tracking(1.5)
                        .foregroundStyle(Theme.gold)
                        .multilineTextAlignment(.trailing)
                }
                Text(recommendation.ingredients.joined(separator: " · "))
                    .font(.system(size: 13, design: .serif))
                    .italic()
                    .foregroundStyle(Theme.muted)
                Text(recommendation.note)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.cream.opacity(0.65))
                Text("View recipe on Difford's Guide ↗")
                    .font(.system(size: 9))
                    .tracking(1)
                    .foregroundStyle(Theme.goldLight)
                    .padding(.top, 2)
            }
            .padding(.vertical, 16)
            .overlay(alignment: .bottom) {
                Rectangle().fill(Theme.border).frame(height: 1)
            }
        }
    }
}

private struct RouletteResultCard: View {
    let cocktail: Cocktail
    let onRespin: () -> Void
    @State private var showDetail = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                showDetail = true
            } label: {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(alignment: .firstTextBaseline) {
                        Text(cocktail.name)
                            .font(.system(size: 21, weight: .light, design: .serif))
                            .foregroundStyle(Theme.cream)
                        Spacer(minLength: 8)
                        Text((cocktail.tag.isEmpty ? cocktail.category.label : cocktail.tag).uppercased())
                            .font(.system(size: 9))
                            .tracking(1.5)
                            .foregroundStyle(Theme.gold)
                            .multilineTextAlignment(.trailing)
                    }
                    Text(cocktail.ingredients.map { "\($0.name) \($0.amount)" }.joined(separator: " · "))
                        .font(.system(size: 13, design: .serif))
                        .italic()
                        .foregroundStyle(Theme.muted)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Button(action: onRespin) {
                Text("🎲 Spin Again")
                    .font(.system(size: 9))
                    .tracking(1)
                    .foregroundStyle(Theme.gold)
            }
            .buttonStyle(.plain)
            .padding(.top, 4)
        }
        .padding(.top, 16)
        .sheet(isPresented: $showDetail) {
            CocktailDetailView(cocktail: cocktail)
        }
    }
}

private struct SuggestionRow: View {
    let suggestion: NewIngredientSuggestion
    @EnvironmentObject var reorderStore: ReorderStore

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(suggestion.name)
                    .font(.system(size: 18, weight: .light, design: .serif))
                    .foregroundStyle(Theme.cream)
                Spacer(minLength: 8)
                Text(suggestion.category.uppercased())
                    .font(.system(size: 8))
                    .tracking(1.2)
                    .foregroundStyle(Theme.gold)
                    .multilineTextAlignment(.trailing)
            }
            Text("Unlocks \(suggestion.unlocks.joined(separator: ", "))")
                .font(.system(size: 13, design: .serif))
                .italic()
                .foregroundStyle(Theme.muted)
            Text(suggestion.note)
                .font(.system(size: 13))
                .foregroundStyle(Theme.cream.opacity(0.65))

            HStack(spacing: 20) {
                Link(destination: ShoppingLinks.masterOfMaltURL(for: suggestion.name)) {
                    Text("Shop on Master of Malt ↗")
                        .font(.system(size: 9))
                        .tracking(1)
                        .foregroundStyle(Theme.goldLight)
                }
                Button {
                    reorderStore.toggle(suggestion.name)
                } label: {
                    Text(reorderStore.isMarked(suggestion.name) ? "Added to order ✓" : "Add to order")
                        .font(.system(size: 9))
                        .tracking(1)
                        .foregroundStyle(reorderStore.isMarked(suggestion.name) ? Theme.muted : Theme.gold)
                }
                .buttonStyle(.plain)
                Button {
                    reorderStore.markInBar(suggestion.name)
                } label: {
                    Text("Mark In Bar")
                        .font(.system(size: 9))
                        .tracking(1)
                        .foregroundStyle(Theme.goldLight)
                }
                .buttonStyle(.plain)
            }
            .padding(.top, 2)
        }
        .padding(.vertical, 16)
        .overlay(alignment: .bottom) {
            Rectangle().fill(Theme.border).frame(height: 1)
        }
    }
}
