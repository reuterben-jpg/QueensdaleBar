import SwiftUI

struct StockOrderView: View {
    @EnvironmentObject var reorderStore: ReorderStore

    private var reorderList: [String] {
        reorderStore.reorderNames.sorted()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 32) {
                    VStack(spacing: 10) {
                        Text("STOCK ORDER")
                            .font(.system(size: 10))
                            .tracking(4)
                            .foregroundStyle(Theme.gold)
                        Text("Mark bottles running low from Bar Stock and they land here, ready to reorder from Master of Malt.")
                            .font(.system(size: 15, design: .serif))
                            .italic()
                            .foregroundStyle(Theme.muted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)

                    VStack(alignment: .leading, spacing: 0) {
                        Text("To Reorder")
                            .font(.system(size: 20, weight: .light, design: .serif))
                            .foregroundStyle(Theme.goldLight)
                            .padding(.bottom, 12)

                        if reorderList.isEmpty {
                            Text("Nothing marked yet — open Bar Stock, expand a spirit's brands, and tap Reorder on the bottle you want.")
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.muted)
                                .padding(.vertical, 8)
                        } else {
                            ForEach(reorderList, id: \.self) { name in
                                ReorderRow(name: name)
                            }
                        }
                    }
                }
                .padding(24)
            }
            .background(Theme.bg.ignoresSafeArea())
            .navigationTitle("Stock Order")
            .navigationBarTitleDisplayMode(.inline)
        }
        .preferredColorScheme(.dark)
    }
}

private struct ReorderRow: View {
    let name: String
    @EnvironmentObject var reorderStore: ReorderStore
    @EnvironmentObject var brandStore: BrandStore

    // A queued name can be either a generic ingredient or a specific brand —
    // brands need to mark ownership in BrandStore (and their parent spirit),
    // not the generic "extra ingredient" tracking ReorderStore uses on its own.
    private func markReceived() {
        if let ingredient = brandStore.ingredient(forBrand: name) {
            brandStore.markOwned(ingredient, name)
            if StockCatalog.ingredientIndex()[ingredient] != nil {
                reorderStore.setMissing(ingredient, isMissing: false)
            } else {
                reorderStore.markInBar(ingredient)
            }
            reorderStore.toggle(name)
        } else {
            reorderStore.markInBar(name)
        }
    }

    var body: some View {
        HStack {
            Text(name)
                .font(.system(size: 14))
                .foregroundStyle(Theme.cream)
            Spacer(minLength: 12)
            Link(destination: ShoppingLinks.masterOfMaltURL(for: name)) {
                Text("Order ↗")
                    .font(.system(size: 10))
                    .tracking(1)
                    .foregroundStyle(Theme.goldLight)
            }
            Button {
                markReceived()
            } label: {
                Text("In Bar")
                    .font(.system(size: 10))
                    .tracking(1)
                    .foregroundStyle(Theme.gold)
            }
            .buttonStyle(.plain)
            .padding(.leading, 14)
            Button {
                reorderStore.toggle(name)
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(Theme.muted)
            }
            .buttonStyle(.plain)
            .padding(.leading, 10)
        }
        .padding(.vertical, 12)
        Divider().background(Theme.border)
    }
}
