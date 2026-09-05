import SwiftUI

struct RecommendationsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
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
            .background(Theme.bg.ignoresSafeArea())
            .navigationTitle("Recommendations")
            .navigationBarTitleDisplayMode(.inline)
        }
        .preferredColorScheme(.dark)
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
                Divider().background(Theme.border)
            }
        }
    }
}
