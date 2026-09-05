import SwiftUI

struct StockOrderView: View {
    @EnvironmentObject var reorderStore: ReorderStore

    private var reorderList: [String] {
        reorderStore.reorderNames.sorted()
    }

    private var pendingSuggestions: [NewIngredientSuggestion] {
        SuggestionData.all.filter { !reorderStore.isOwnedExtra($0.name) }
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
                            Text("Nothing marked yet — open Bar Stock and tap the cart icon next to anything running low.")
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.muted)
                                .padding(.vertical, 8)
                        } else {
                            ForEach(reorderList, id: \.self) { name in
                                ReorderRow(name: name)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Broaden Your Bar")
                            .font(.system(size: 20, weight: .light, design: .serif))
                            .foregroundStyle(Theme.goldLight)
                        Text("Three bottles that would unlock real Difford's Guide classics with what's already in stock.")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.muted)
                            .padding(.bottom, 4)

                        if pendingSuggestions.isEmpty {
                            Text("All three suggestions are already in your bar — check Bar Stock to see them.")
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.muted)
                                .padding(.vertical, 8)
                        } else {
                            ForEach(pendingSuggestions) { suggestion in
                                SuggestionRow(suggestion: suggestion)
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
                reorderStore.markInBar(name)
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
            Divider().background(Theme.border)
        }
    }
}
