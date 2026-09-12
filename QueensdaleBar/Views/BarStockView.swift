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

    private func items(for category: StockCategoryData) -> [String] {
        let ownedExtras = SuggestionData.all
            .filter { $0.category == category.label && reorderStore.isOwnedExtra($0.name) && index[$0.name] == nil }
            .map(\.name)
        return (category.items + ownedExtras).sorted()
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
                VStack(alignment: .leading, spacing: 36) {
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

                    ForEach(StockCatalog.categories, id: \.label) { category in
                        let categoryItems = items(for: category)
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

let noBrandStockCategories: Set<String> = ["Bitters, Sauces & Seasoning", "Juices & Fresh Produce"]
let islandGirlVariants = ["Original", "Slight"]
let islandGirlReorderURL = URL(string: "https://www.islandgirl.kitchen/products/island-girl-hot-sauce-original")!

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

                if !isCatalogItem {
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

                            if !isIslandGirl {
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

                    if isIslandGirl {
                        Link(destination: islandGirlReorderURL) {
                            Text("Reorder ↗")
                                .font(.system(size: 9))
                                .tracking(1)
                                .foregroundStyle(Theme.goldLight)
                        }
                        .padding(.leading, 12)
                        .padding(.top, 6)
                    } else {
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
