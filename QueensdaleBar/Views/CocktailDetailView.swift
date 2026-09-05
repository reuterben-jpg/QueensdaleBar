import SwiftUI

struct CocktailDetailView: View {
    let cocktail: Cocktail
    @State private var multiplier = 1
    @Environment(\.dismiss) private var dismiss

    private var overline: String {
        [cocktail.tag, cocktail.glass].compactMap { $0 }.joined(separator: " · ").uppercased()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(overline)
                            .font(.system(size: 10))
                            .tracking(3)
                            .foregroundStyle(Theme.gold)
                        Text(cocktail.name)
                            .font(.system(size: 32, weight: .light, design: .serif))
                            .foregroundStyle(Theme.cream)
                    }

                    HStack {
                        Text("SERVINGS")
                            .font(.system(size: 10))
                            .tracking(2)
                            .foregroundStyle(Theme.muted)
                        Spacer()
                        Button {
                            multiplier = max(1, multiplier - 1)
                        } label: {
                            Image(systemName: "minus")
                                .foregroundStyle(Theme.muted)
                                .frame(width: 28, height: 28)
                                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                        }
                        Text("\(multiplier)")
                            .font(.system(size: 22, design: .serif))
                            .foregroundStyle(Theme.goldLight)
                            .frame(minWidth: 26)
                        Button {
                            multiplier += 1
                        } label: {
                            Image(systemName: "plus")
                                .foregroundStyle(Theme.muted)
                                .frame(width: 28, height: 28)
                                .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                        }
                        Text("SERVES")
                            .font(.system(size: 9))
                            .tracking(2)
                            .foregroundStyle(Theme.muted)
                    }
                    .padding(14)
                    .background(Theme.card)

                    VStack(alignment: .leading, spacing: 0) {
                        Text("INGREDIENTS")
                            .font(.system(size: 9))
                            .tracking(3)
                            .foregroundStyle(Theme.muted)
                            .padding(.bottom, 14)

                        ForEach(Array(cocktail.ingredients.enumerated()), id: \.element.id) { index, ingredient in
                            HStack {
                                Text(ingredient.name)
                                    .foregroundStyle(Theme.cream)
                                Spacer(minLength: 12)
                                Text(ServingsScaler.scale(ingredient.amount, by: multiplier))
                                    .foregroundStyle(Theme.gold)
                            }
                            .font(.system(size: 14))
                            .padding(.vertical, 10)
                            if index < cocktail.ingredients.count - 1 {
                                Divider().background(Theme.border)
                            }
                        }
                    }

                    if let notes = cocktail.notes {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("METHOD")
                                .font(.system(size: 9))
                                .tracking(3)
                                .foregroundStyle(Theme.muted)
                            Text(notes)
                                .font(.system(size: 15, design: .serif))
                                .italic()
                                .foregroundStyle(Theme.cream.opacity(0.7))
                        }
                    }
                }
                .padding(24)
            }
            .background(Theme.surface.ignoresSafeArea())
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(Theme.muted)
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}
