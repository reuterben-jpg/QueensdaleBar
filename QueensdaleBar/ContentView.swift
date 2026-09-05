import SwiftUI

struct ContentView: View {
    @StateObject private var reorderStore = ReorderStore()

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Theme.surface)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            MenuView()
                .tabItem { Label("Menu", systemImage: "wineglass") }
            RecommendationsView()
                .tabItem { Label("Recommendations", systemImage: "sparkles") }
            BarStockView()
                .tabItem { Label("Bar Stock", systemImage: "archivebox") }
            StockOrderView()
                .tabItem { Label("Order", systemImage: "cart") }
        }
        .environmentObject(reorderStore)
        .tint(Theme.gold)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
