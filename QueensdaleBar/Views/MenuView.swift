import SwiftUI

private struct FilterOption: Identifiable {
    let value: String
    let label: String
    var id: String { value }
}

private enum MenuMode: String, CaseIterable {
    case style = "By Style"
    case spirit = "By Spirit"
    case condiments = "Condiments"
}

struct MenuView: View {
    @State private var mode: MenuMode = .style
    @State private var styleFilter = "all"
    @State private var spiritFilter = "all"
    @State private var selectedCocktail: Cocktail?

    private let styleOptions = [
        FilterOption(value: "all", label: "All"),
        FilterOption(value: "sour", label: "Sours"),
        FilterOption(value: "martini", label: "Martinis"),
        FilterOption(value: "classic", label: "Classics"),
        FilterOption(value: "batch", label: "Batch"),
    ]

    private let spiritOptions = [
        FilterOption(value: "all", label: "All"),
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
        case .style:
            let base = CocktailData.realCocktails
            return styleFilter == "all" ? base : base.filter { $0.category.rawValue == styleFilter }
        case .spirit:
            let base = CocktailData.realCocktails
            return spiritFilter == "all" ? base : base.filter { $0.spirits.contains(spiritFilter) }
        case .condiments:
            return CocktailData.condiments
        }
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

                if mode == .style {
                    filterChips(styleOptions, selection: $styleFilter)
                } else if mode == .spirit {
                    filterChips(spiritOptions, selection: $spiritFilter)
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
                Text("34").italic().foregroundStyle(Theme.goldLight)
                Text("Queensdale").foregroundStyle(Theme.cream)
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
            .padding(.vertical, 10)
        }
    }
}
