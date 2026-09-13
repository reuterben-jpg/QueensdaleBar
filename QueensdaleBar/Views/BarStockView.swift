import SwiftUI

// Puts the expand/collapse chevron at the leading edge of the label, smaller
// and gold, instead of SwiftUI's default trailing-edge triangle.
private struct LeadingDisclosureGroupStyle: DisclosureGroupStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation { configuration.isExpanded.toggle() }
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 8, weight: .semibold))
                        .foregroundStyle(Theme.gold)
                        .rotationEffect(.degrees(configuration.isExpanded ? 90 : 0))
                    configuration.label
                }
            }
            .buttonStyle(.plain)

            if configuration.isExpanded {
                configuration.content
            }
        }
    }
}

struct BarStockView: View {
    private let index = StockCatalog.ingredientIndex()
    @EnvironmentObject var reorderStore: ReorderStore
    @State private var expandedNames: Set<String> = []
    @State private var allExpanded = false
    @State private var searchQuery = ""

    private func items(for category: StockCategoryData) -> [String] {
        let suggestionItems = SuggestionData.all
            .filter { $0.category == category.label && index[$0.name] == nil }
            .map(\.name)
        return Array(Set(category.items + suggestionItems)).sorted()
    }

    private func filteredItems(for category: StockCategoryData) -> [String] {
        let all = items(for: category)
        let query = searchQuery.trimmingCharacters(in: .whitespaces).lowercased()
        guard !query.isEmpty else { return all }
        return all.filter { $0.lowercased().contains(query) }
    }

    private func toggleExpandAll() {
        allExpanded.toggle()
        if allExpanded {
            expandedNames = Set(StockCatalog.categories.flatMap { items(for: $0) })
        } else {
            expandedNames = []
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 10) {
                    VStack(spacing: 10) {
                        Text("DISCOVER MORE")
                            .font(.system(size: 10))
                            .tracking(4)
                            .foregroundStyle(Theme.gold)
                        Text("Tick anything already behind the bar, add the specific brands you keep, and tap Reorder to queue a bottle.")
                            .font(.system(size: 15, design: .serif))
                            .italic()
                            .foregroundStyle(Theme.muted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)

                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.muted)
                        TextField("Search bar stock…", text: $searchQuery)
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.cream)
                            .textFieldStyle(.plain)
                            .autocorrectionDisabled()
                        if !searchQuery.isEmpty {
                            Button {
                                searchQuery = ""
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(Theme.muted)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(10)
                    .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))

                    HStack {
                        Spacer()
                        Button(action: toggleExpandAll) {
                            Text(allExpanded ? "Collapse all" : "Expand all")
                                .font(.system(size: 9))
                                .tracking(1.5)
                                .foregroundStyle(Theme.goldLight)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                        }
                        .buttonStyle(.plain)
                    }

                    if searchQuery.trimmingCharacters(in: .whitespaces).isEmpty == false
                        && StockCatalog.categories.allSatisfy({ filteredItems(for: $0).isEmpty }) {
                        Text("No stock items match \"\(searchQuery)\".")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.muted)
                            .frame(maxWidth: .infinity)
                    }

                    ForEach(StockCatalog.categories, id: \.label) { category in
                        let categoryItems = filteredItems(for: category)
                        if !categoryItems.isEmpty {
                            VStack(alignment: .leading, spacing: 0) {
                                Text(category.label)
                                    .font(.system(size: 20, weight: .light, design: .serif))
                                    .foregroundStyle(Theme.goldLight)
                                    .padding(.bottom, 12)

                                ForEach(categoryItems, id: \.self) { item in
                                    StockRow(
                                        name: item,
                                        count: index[item] ?? 0,
                                        isManual: index[item] == nil,
                                        isCatalogItem: category.items.contains(item),
                                        categoryLabel: category.label,
                                        isExpanded: Binding(
                                            get: { expandedNames.contains(item) },
                                            set: { isOpen in
                                                if isOpen { expandedNames.insert(item) } else { expandedNames.remove(item) }
                                            }
                                        )
                                    )
                                }
                            }
                        }
                    }
                }
                .padding(24)
            }
            .background(Theme.bg.ignoresSafeArea())
            .navigationTitle("Bar Stock")
            .navigationBarTitleDisplayMode(.inline)
        }
        .preferredColorScheme(.dark)
    }
}

let noBrandStockCategories: Set<String> = ["Bitters, Sauces & Seasoning", "Juices & Fresh Produce", "Other"]
let islandGirlVariants = ["Original", "Slight"]
// TODO: "Slight" currently points at the same product page as "Original" —
// swap in its real URL once we have it.
let islandGirlURLs: [String: URL] = [
    "Original": URL(string: "https://www.islandgirl.kitchen/products/island-girl-hot-sauce-original")!,
    "Slight": URL(string: "https://www.islandgirl.kitchen/products/island-girl-hot-sauce-original")!,
]

private struct StockRow: View {
    let name: String
    let count: Int
    let isManual: Bool
    let isCatalogItem: Bool
    let categoryLabel: String
    @Binding var isExpanded: Bool
    @EnvironmentObject var reorderStore: ReorderStore
    @EnvironmentObject var brandStore: BrandStore
    @State private var newBrandName = ""

    private var isIslandGirl: Bool { name == "Island Girl Hot Sauce" }

    private var showsBrandSection: Bool {
        isIslandGirl || !noBrandStockCategories.contains(categoryLabel)
    }

    // Island Girl's two variants are hardcoded, not stored via BrandStore.
    private var brandNames: [String] {
        isIslandGirl ? islandGirlVariants : brandStore.brands(for: name)
    }

    private var isOwned: Bool {
        if !isManual {
            return !reorderStore.isMissing(name)
        }
        return reorderStore.isOwnedExtra(name)
    }

    private func setOwned(_ haveIt: Bool) {
        if !isManual {
            reorderStore.setMissing(name, isMissing: !haveIt)
        } else if haveIt {
            reorderStore.markInBar(name)
        } else {
            reorderStore.unmarkInBar(name)
        }
        // Unchecking the base spirit also un-owns every brand tracked under it.
        if !haveIt {
            for brand in brandNames where brandStore.isOwned(name, brand) {
                brandStore.toggleOwned(name, brand)
            }
        }
    }

    private func toggleBrand(_ brand: String) {
        let nowOwned = !brandStore.isOwned(name, brand)
        brandStore.toggleOwned(name, brand)
        // Owning a specific brand implies owning the base spirit too.
        if nowOwned && !isOwned {
            setOwned(true)
        }
    }

    private func addOwnedBrand() {
        brandStore.addBrand(name, newBrandName)
        newBrandName = ""
    }

    private var subtitle: String {
        if !isManual {
            return "\(count) recipe\(count > 1 ? "s" : "")"
        }
        if let suggestion = SuggestionData.all.first(where: { $0.name == name }) {
            return "Unlocks " + suggestion.unlocks.joined(separator: ", ")
        }
        return isCatalogItem ? "Not used by any recipe yet" : "Newly added"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(name)
                            .font(.system(size: 14))
                            .foregroundStyle(Theme.cream)
                        Link(destination: StockCatalog.diffordsURL(for: name)) {
                            Text("Explore ↗")
                                .font(.system(size: 9))
                                .tracking(1)
                                .foregroundStyle(Theme.goldLight)
                        }
                    }
                    Text(subtitle)
                        .font(.system(size: 9))
                        .tracking(1)
                        .foregroundStyle(Theme.muted)
                }
                Spacer(minLength: 12)

                if !isCatalogItem && isOwned {
                    Button {
                        reorderStore.unmarkInBar(name)
                    } label: {
                        Image(systemName: "xmark.circle")
                            .foregroundStyle(Theme.muted)
                    }
                    .buttonStyle(.plain)
                    .padding(.leading, 10)
                }

                Button {
                    setOwned(!isOwned)
                } label: {
                    Image(systemName: isOwned ? "checkmark.square.fill" : "square")
                        .foregroundStyle(isOwned ? Theme.gold : Theme.muted)
                }
                .buttonStyle(.plain)
                .padding(.leading, 14)
            }
            .padding(.top, 9)

            if showsBrandSection {
                DisclosureGroup(isExpanded: $isExpanded) {
                    ForEach(brandNames, id: \.self) { brand in
                        HStack(spacing: 8) {
                            Button {
                                toggleBrand(brand)
                            } label: {
                                Image(systemName: brandStore.isOwned(name, brand) ? "checkmark.square.fill" : "square")
                                    .font(.system(size: 12))
                                    .foregroundStyle(brandStore.isOwned(name, brand) ? Theme.gold : Theme.muted)
                            }
                            .buttonStyle(.plain)

                            Text(brand)
                                .font(.system(size: 12))
                                .foregroundStyle(Theme.muted)

                            Spacer(minLength: 8)

                            if isIslandGirl {
                                Link(destination: islandGirlURLs[brand] ?? islandGirlURLs["Original"]!) {
                                    Text("Reorder ↗")
                                        .font(.system(size: 9))
                                        .tracking(1)
                                        .foregroundStyle(Theme.goldLight)
                                }
                            } else {
                                Button {
                                    reorderStore.toggle(brand)
                                } label: {
                                    Text(reorderStore.isMarked(brand) ? "✓ In Cart" : "+ Reorder")
                                        .font(.system(size: 9))
                                        .tracking(1)
                                        .foregroundStyle(reorderStore.isMarked(brand) ? Theme.gold : Theme.muted)
                                }
                                .buttonStyle(.plain)

                                Button {
                                    brandStore.removeBrand(name, brand)
                                } label: {
                                    Image(systemName: "xmark")
                                        .font(.system(size: 10))
                                        .foregroundStyle(Theme.muted)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.leading, 12)
                        .padding(.vertical, 6)
                    }

                    if !isIslandGirl {
                        HStack(spacing: 8) {
                            TextField("Brand name…", text: $newBrandName)
                                .font(.system(size: 12))
                                .foregroundStyle(Theme.cream)
                                .textFieldStyle(.plain)
                                .padding(8)
                                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                                .onSubmit { addOwnedBrand() }

                            Button {
                                addOwnedBrand()
                            } label: {
                                Text("+ Add")
                                    .font(.system(size: 9))
                                    .tracking(1)
                                    .foregroundStyle(Theme.goldLight)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 7)
                                    .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.leading, 12)
                        .padding(.top, 6)
                    }
                } label: {
                    Text(isIslandGirl ? brandNames.joined(separator: " / ") : (brandNames.isEmpty ? "No brands" : "\(brandNames.count) brand\(brandNames.count > 1 ? "s" : "")"))
                        .font(.system(size: 10))
                        .tracking(1)
                        .foregroundStyle(Theme.goldLight)
                }
                .disclosureGroupStyle(LeadingDisclosureGroupStyle())
                .padding(.bottom, 9)
            }

            Divider().background(Theme.border)
        }
    }
}
