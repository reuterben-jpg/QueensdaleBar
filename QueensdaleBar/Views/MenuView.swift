import SwiftUI

private struct FilterOption: Identifiable {
    let value: String
    let label: String
    var id: String { value }
}

private enum MenuMode: String, CaseIterable {
    case menu = "Menu"
    case favorites = "Favourites"
}

private enum SortMode: String, CaseIterable {
    case alphabetical = "Alphabetical"
    case bySpirit = "By Spirit"
    case byStyle = "By Style"
}

struct MenuView: View {
    @State private var mode: MenuMode = .menu
    @State private var styleFilter = "all"
    @State private var spiritFilter = "all"
    @State private var sortMode: SortMode = .byStyle
    @State private var searchQuery = ""
    @State private var favoritesSearchQuery = ""
    @State private var filtersVisible = true
    @State private var selectedCocktail: Cocktail?
    @EnvironmentObject var favoritesStore: FavoritesStore

    private let styleOptions = [
        FilterOption(value: "all", label: "All Styles"),
        FilterOption(value: "sour", label: "Sours"),
        FilterOption(value: "martini", label: "Martinis"),
        FilterOption(value: "classic", label: "Classics"),
        FilterOption(value: "batch", label: "Batch"),
        FilterOption(value: "frozen", label: "Frozen"),
    ]

    private let spiritOptions = [
        FilterOption(value: "all", label: "All Spirits"),
        FilterOption(value: "vodka", label: "Vodka"),
        FilterOption(value: "gin", label: "Gin"),
        FilterOption(value: "tequila", label: "Tequila / Mezcal"),
        FilterOption(value: "whisky", label: "Whisky"),
        FilterOption(value: "rum", label: "Rum"),
        FilterOption(value: "pisco", label: "Pisco"),
        FilterOption(value: "amaretto", label: "Amaretto"),
    ]

    private var filteredCocktails: [Cocktail] {
        switch mode {
        case .menu:
            var base = CocktailData.realCocktails
            if styleFilter != "all" { base = base.filter { $0.category.rawValue == styleFilter } }
            if spiritFilter != "all" { base = base.filter { $0.spirits.contains(spiritFilter) } }
            // Browsing "All Spirits" without explicitly asking for the Batch style
            // shouldn't surface batch-format drinks — Eleven 35 is the one exception.
            if spiritFilter == "all" && styleFilter != "batch" {
                base = base.filter { $0.category != .batch || $0.name == "Eleven 35" }
            }
            let query = searchQuery.trimmingCharacters(in: .whitespaces).lowercased()
            if !query.isEmpty {
                base = base.filter { c in
                    c.name.lowercased().contains(query) ||
                    c.ingredients.contains { $0.name.lowercased().contains(query) }
                }
            }
            return sorted(base)
        case .favorites:
            var favs = CocktailData.realCocktails
                .filter { favoritesStore.isFavorite($0.favoriteKey) }
            let query = favoritesSearchQuery.trimmingCharacters(in: .whitespaces).lowercased()
            if !query.isEmpty {
                favs = favs.filter { c in
                    c.name.lowercased().contains(query) ||
                    c.ingredients.contains { $0.name.lowercased().contains(query) }
                }
            }
            return favs.sorted { $0.name < $1.name }
        }
    }

    private func sorted(_ cocktails: [Cocktail]) -> [Cocktail] {
        switch sortMode {
        case .alphabetical:
            return cocktails.sorted { $0.name < $1.name }
        case .bySpirit:
            return cocktails.sorted { a, b in
                let (ai, bi) = (spiritRank(a), spiritRank(b))
                return ai == bi ? a.name < b.name : ai < bi
            }
        case .byStyle:
            return cocktails.sorted { a, b in
                let (ai, bi) = (styleRank(a), styleRank(b))
                return ai == bi ? a.name < b.name : ai < bi
            }
        }
    }

    private func spiritRank(_ cocktail: Cocktail) -> Int {
        guard let first = cocktail.spirits.first,
              let index = spiritOptions.firstIndex(where: { $0.value == first }) else {
            return spiritOptions.count
        }
        return index
    }

    private func styleRank(_ cocktail: Cocktail) -> Int {
        styleOptions.firstIndex { $0.value == cocktail.category.rawValue } ?? styleOptions.count
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                header

                Picker("Mode", selection: $mode) {
                    ForEach(MenuMode.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)
                .onChange(of: mode) { _ in
                    styleFilter = "all"
                    spiritFilter = "all"
                }

                if mode == .menu {
                    searchBar(text: $searchQuery, placeholder: "Search cocktails or ingredients…")
                    sortAndFiltersRow
                    if filtersVisible {
                        filterChips(styleOptions, selection: $styleFilter)
                        filterChips(spiritOptions, selection: $spiritFilter)
                    }
                } else if mode == .favorites {
                    Text("Cocktails you've hearted — tap the heart on any recipe to add or remove it here.")
                        .font(.system(size: 13, design: .serif))
                        .italic()
                        .foregroundStyle(Theme.muted)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                        .padding(.top, 14)
                        .padding(.bottom, 4)
                    searchBar(text: $favoritesSearchQuery, placeholder: "Search favourites…")
                }

                List(filteredCocktails) { cocktail in
                    Button {
                        selectedCocktail = cocktail
                    } label: {
                        CocktailRow(cocktail: cocktail)
                    }
                    .buttonStyle(.plain)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Theme.bg)
            }
            .background(Theme.bg.ignoresSafeArea())
            .navigationBarHidden(true)
            .sheet(item: $selectedCocktail) { cocktail in
                CocktailDetailView(cocktail: cocktail)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("☽ ☽")
                .font(.system(size: 11))
                .tracking(6)
                .foregroundStyle(Theme.gold)
            HStack(spacing: 6) {
                Text("Queensdale").italic().foregroundStyle(Theme.goldLight)
                Text("Bar").foregroundStyle(Theme.cream)
            }
            .font(.system(size: 30, weight: .light, design: .serif))
            Text("COCKTAIL LIST")
                .font(.system(size: 10))
                .tracking(4)
                .foregroundStyle(Theme.muted)
        }
        .padding(.top, 12)
        .padding(.bottom, 4)
    }

    private func searchBar(text: Binding<String>, placeholder: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 13))
                .foregroundStyle(Theme.muted)
            TextField(placeholder, text: text)
                .font(.system(size: 13))
                .foregroundStyle(Theme.cream)
                .textFieldStyle(.plain)
                .autocorrectionDisabled()
            if !text.wrappedValue.isEmpty {
                Button {
                    text.wrappedValue = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Theme.muted)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(10)
        .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
        .padding(.horizontal)
        .padding(.top, 6)
    }

    private var sortAndFiltersRow: some View {
        HStack(spacing: 6) {
            Text("SORT")
                .font(.system(size: 10))
                .tracking(1.5)
                .foregroundStyle(Theme.muted)
            Menu {
                ForEach(SortMode.allCases, id: \.self) { option in
                    Button {
                        sortMode = option
                    } label: {
                        Text(option.rawValue)
                    }
                }
            } label: {
                HStack(spacing: 3) {
                    Text(sortMode.rawValue.uppercased())
                    Image(systemName: "chevron.down")
                        .font(.system(size: 8, weight: .semibold))
                }
                .font(.system(size: 10))
                .tracking(1.5)
                .foregroundStyle(Theme.gold)
            }

            Spacer()

            Button {
                filtersVisible.toggle()
            } label: {
                HStack(spacing: 4) {
                    Text(filtersVisible ? "HIDE FILTERS" : "SHOW FILTERS")
                    Image(systemName: filtersVisible ? "chevron.up" : "chevron.down")
                        .font(.system(size: 8, weight: .semibold))
                }
                .font(.system(size: 9))
                .tracking(1.5)
                .foregroundStyle(Theme.goldLight)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal)
        .padding(.top, 6)
        .padding(.bottom, 8)
    }

    @ViewBuilder
    private func filterChips(_ options: [FilterOption], selection: Binding<String>) -> some View {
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
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
        }
    }
}
