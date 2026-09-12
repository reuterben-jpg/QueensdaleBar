import SwiftUI

private enum IdeasMode: String, CaseIterable {
    case cocktails = "Cocktails"
    case barStock = "Bar Stock"
}

struct RecommendationsView: View {
    @State private var mode: IdeasMode = .cocktails
    @EnvironmentObject var reorderStore: ReorderStore

    private var pendingSuggestions: [NewIngredientSuggestion] {
        SuggestionData.all.filter { !reorderStore.isOwnedExtra($0.name) }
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
                    } else {
                        barStockSection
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
                Text("Six Difford's Guide classics, checked against your bar stock and fully makeable with what you already have.")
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
