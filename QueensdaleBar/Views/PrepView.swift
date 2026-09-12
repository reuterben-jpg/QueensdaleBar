import SwiftUI

struct PrepView: View {
    @State private var selectedCondiment: Cocktail?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 36) {
                    VStack(spacing: 10) {
                        Text("PREP & TECHNIQUES")
                            .font(.system(size: 10))
                            .tracking(4)
                            .foregroundStyle(Theme.gold)
                        Text("House syrups, standard techniques, and batching notes — the reference for everything behind the recipes.")
                            .font(.system(size: 15, design: .serif))
                            .italic()
                            .foregroundStyle(Theme.muted)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)

                    ForEach(PrepContent.sections) { section in
                        VStack(alignment: .leading, spacing: 0) {
                            Text(section.title)
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundStyle(Theme.goldLight)
                                .padding(.bottom, 12)

                            ForEach(section.items) { item in
                                PrepItemRow(item: item)
                            }
                        }
                    }

                    ForEach(CocktailData.condiments) { condiment in
                        VStack(alignment: .leading, spacing: 0) {
                            Text(condiment.name)
                                .font(.system(size: 20, weight: .light, design: .serif))
                                .foregroundStyle(Theme.goldLight)
                                .padding(.bottom, 12)

                            Button {
                                selectedCondiment = condiment
                            } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(condiment.ingredients.map { "\($0.name) \($0.amount)" }.joined(separator: " · "))
                                        .font(.system(size: 13, design: .serif))
                                        .italic()
                                        .foregroundStyle(Theme.muted)
                                    if let notes = condiment.notes {
                                        Text(notes)
                                            .font(.system(size: 13))
                                            .foregroundStyle(Theme.cream.opacity(0.65))
                                    }
                                }
                                .padding(.vertical, 16)
                                .overlay(alignment: .bottom) {
                                    Divider().background(Theme.border)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(24)
            }
            .background(Theme.bg.ignoresSafeArea())
            .navigationTitle("Prep & Techniques")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedCondiment) { condiment in
                CocktailDetailView(cocktail: condiment)
            }
        }
        .preferredColorScheme(.dark)
    }
}

private struct PrepItemRow: View {
    let item: PrepItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.name)
                .font(.system(size: 15, weight: .regular, design: .serif))
                .foregroundStyle(Theme.cream)
            Text(item.note)
                .font(.system(size: 13))
                .foregroundStyle(Theme.muted)
                .lineSpacing(3)
        }
        .padding(.vertical, 12)
        .overlay(alignment: .bottom) {
            Divider().background(Theme.border)
        }
    }
}
