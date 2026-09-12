import SwiftUI

private enum BatchUnit { case ml, servings }

struct CocktailDetailView: View {
    let cocktail: Cocktail
    @State private var multiplier = 1
    @State private var batchMultiplier: Double = 1
    @State private var batchUnit: BatchUnit = .ml
    @State private var batchInputText: String = ""
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var reorderStore: ReorderStore
    @EnvironmentObject var favoritesStore: FavoritesStore

    private var overline: String {
        [cocktail.tag, cocktail.glass].compactMap { $0 }.filter { !$0.isEmpty }.joined(separator: " · ").uppercased()
    }

    private func isMissing(_ ingredient: Ingredient) -> Bool {
        !reorderStore.effectiveOwnedNames().contains(ingredient.name)
    }

    private func formatNumber(_ n: Double) -> String {
        let rounded = (n * 100).rounded() / 100
        if rounded == rounded.rounded() { return String(Int(rounded)) }
        let oneDecimal = (rounded * 10).rounded() / 10
        return String(oneDecimal)
    }

    private func baseForCurrentUnit() -> Double {
        batchUnit == .ml ? cocktail.baseVolumeMl : (cocktail.servings ?? 0)
    }

    private func setBatchUnit(_ unit: BatchUnit) {
        batchUnit = unit
        let base = unit == .ml ? cocktail.baseVolumeMl : (cocktail.servings ?? 0)
        batchInputText = formatNumber(base * batchMultiplier)
    }

    private func recomputeBatchMultiplier() {
        let base = baseForCurrentUnit()
        guard let target = Double(batchInputText), target > 0, base > 0 else {
            batchMultiplier = 1
            return
        }
        batchMultiplier = target / base
    }

    // Splits a method paragraph into separate lines at sentence boundaries — only
    // where a period is followed by a capitalised word, so abbreviations like
    // "approx. 8 servings" (a digit, not a new sentence) aren't split apart.
    private func splitNotesIntoLines(_ notes: String) -> [String] {
        guard let regex = try? NSRegularExpression(pattern: #"\.\s+(?=[A-Z])"#) else { return [notes] }
        let range = NSRange(notes.startIndex..., in: notes)
        var lines: [String] = []
        var lastEnd = notes.startIndex
        regex.enumerateMatches(in: notes, range: range) { match, _, _ in
            guard let match, let matchRange = Range(match.range, in: notes) else { return }
            lines.append(String(notes[lastEnd..<matchRange.lowerBound]))
            lastEnd = matchRange.upperBound
        }
        lines.append(String(notes[lastEnd...]))
        return lines
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
            .map { $0.hasSuffix(".") || $0.hasSuffix("!") || $0.hasSuffix("?") ? $0 : $0 + "." }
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
                        HStack(alignment: .firstTextBaseline) {
                            Text(cocktail.name)
                                .font(.system(size: 32, weight: .light, design: .serif))
                                .foregroundStyle(Theme.cream)
                            Spacer(minLength: 8)
                            if cocktail.canFavorite {
                                Button {
                                    favoritesStore.toggle(cocktail.favoriteKey)
                                } label: {
                                    Image(systemName: favoritesStore.isFavorite(cocktail.favoriteKey) ? "heart.fill" : "heart")
                                        .font(.system(size: 20))
                                        .foregroundStyle(favoritesStore.isFavorite(cocktail.favoriteKey) ? Theme.gold : Theme.muted)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    if cocktail.isBatchStyle {
                        batchScalingBar
                    } else {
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
                    }

                    VStack(alignment: .leading, spacing: 0) {
                        Text("INGREDIENTS")
                            .font(.system(size: 9))
                            .tracking(3)
                            .foregroundStyle(Theme.muted)
                            .padding(.bottom, 14)

                        ForEach(Array(cocktail.ingredients.enumerated()), id: \.element.id) { index, ingredient in
                            let missing = isMissing(ingredient)
                            HStack {
                                Text(ingredient.name + (missing ? " (missing)" : ""))
                                    .foregroundStyle(missing ? Theme.accent : Theme.cream)
                                Spacer(minLength: 12)
                                Text(ServingsScaler.scale(
                                    ingredient.amount,
                                    by: cocktail.isBatchStyle ? batchMultiplier : Double(multiplier),
                                    scalable: ingredient.scalable
                                ))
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
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(splitNotesIntoLines(notes), id: \.self) { line in
                                    Text(line)
                                        .font(.system(size: 15, design: .serif))
                                        .italic()
                                        .foregroundStyle(Theme.cream.opacity(0.7))
                                }
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        if let garnish = cocktail.garnish {
                            (Text("Garnish: ").foregroundColor(Theme.muted)
                                + Text(garnish).foregroundColor(Theme.goldLight))
                                .font(.system(size: 9))
                                .tracking(2)
                                .textCase(.uppercase)
                        }
                        if let glass = cocktail.glass {
                            (Text("Glass: ").foregroundColor(Theme.muted)
                                + Text(glass + (cocktail.glassNote.map { " (\($0))" } ?? "")).foregroundColor(Theme.goldLight))
                                .font(.system(size: 9))
                                .tracking(2)
                                .textCase(.uppercase)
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
        .onAppear {
            if cocktail.isBatchStyle {
                batchInputText = formatNumber(cocktail.baseVolumeMl)
            }
        }
    }

    private var batchScalingBar: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                unitButton("ML", isActive: batchUnit == .ml) { setBatchUnit(.ml) }
                unitButton("SERVINGS", isActive: batchUnit == .servings) { setBatchUnit(.servings) }
            }
            HStack {
                Text(batchUnit == .ml ? "TARGET VOLUME (ML)" : "NUMBER OF SERVINGS")
                    .font(.system(size: 9))
                    .tracking(2)
                    .foregroundStyle(Theme.muted)
                Spacer()
                TextField("", text: $batchInputText)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 18, design: .serif))
                    .foregroundStyle(Theme.goldLight)
                    .frame(width: 80)
                    .padding(6)
                    .overlay(RoundedRectangle(cornerRadius: 2).stroke(Theme.border))
                    .onChange(of: batchInputText) { _ in recomputeBatchMultiplier() }
            }
            Text("≈ \(formatNumber(batchMultiplier))× base recipe")
                .font(.system(size: 10))
                .tracking(1)
                .foregroundStyle(Theme.muted)
        }
        .padding(14)
        .background(Theme.card)
    }

    private func unitButton(_ title: String, isActive: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 9))
                .tracking(1.5)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .foregroundStyle(isActive ? Theme.gold : Theme.muted)
                .overlay(RoundedRectangle(cornerRadius: 2).stroke(isActive ? Theme.gold : Theme.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
