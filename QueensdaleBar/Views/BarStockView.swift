import SwiftUI

struct BarStockView: View {
    private let index = StockCatalog.ingredientIndex()
    @EnvironmentObject var reorderStore: ReorderStore

    private func items(for category: StockCategoryData) -> [String] {
        let recipeItems = category.items.filter { index[$0] != nil }
        let ownedExtras = SuggestionData.all
            .filter { $0.category == category.label && reorderStore.isOwnedExtra($0.name) && index[$0.name] == nil }
            .map(\.name)
        return recipeItems + ownedExtras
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
                        Text("Everything behind the bar — tap anything to find more cocktails you can make with it on Difford's Guide.")
                            .font(.system(size: 15, design: .serif))
                            .italic()
                            .foregroundStyle(Theme.muted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)

                    ForEach(StockCatalog.categories, id: \.label) { category in
                        let categoryItems = items(for: category)
                        if !categoryItems.isEmpty {
                            VStack(alignment: .leading, spacing: 0) {
                                Text(category.label)
                                    .font(.system(size: 20, weight: .light, design: .serif))
                                    .foregroundStyle(Theme.goldLight)
                                    .padding(.bottom, 12)

                                ForEach(categoryItems, id: \.self) { item in
                                    StockRow(name: item, count: index[item] ?? 0, isManual: index[item] == nil)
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

private struct StockRow: View {
    let name: String
    let count: Int
    let isManual: Bool
    @EnvironmentObject var reorderStore: ReorderStore

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(name)
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.cream)
                Spacer(minLength: 12)
                VStack(alignment: .trailing, spacing: 3) {
                    Text(isManual ? "Newly added" : "\(count) recipe\(count > 1 ? "s" : "")")
                        .font(.system(size: 9))
                        .tracking(1)
                        .foregroundStyle(Theme.muted)
                    Link(destination: StockCatalog.diffordsURL(for: name)) {
                        Text("Explore ↗")
                            .font(.system(size: 9))
                            .tracking(1)
                            .foregroundStyle(Theme.goldLight)
                    }
                }
                Button {
                    reorderStore.toggle(name)
                } label: {
                    Image(systemName: reorderStore.isMarked(name) ? "cart.fill" : "cart.badge.plus")
                        .foregroundStyle(reorderStore.isMarked(name) ? Theme.gold : Theme.muted)
                }
                .buttonStyle(.plain)
                .padding(.leading, 14)

                if isManual {
                    Button {
                        reorderStore.unmarkInBar(name)
                    } label: {
                        Image(systemName: "xmark.circle")
                            .foregroundStyle(Theme.muted)
                    }
                    .buttonStyle(.plain)
                    .padding(.leading, 10)
                }
            }
            .padding(.vertical, 12)
            Divider().background(Theme.border)
        }
    }
}
