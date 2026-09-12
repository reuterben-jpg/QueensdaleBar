import SwiftUI

struct ContentView: View {
    @StateObject private var reorderStore = ReorderStore()
    @StateObject private var favoritesStore = FavoritesStore()
    @StateObject private var brandStore = BrandStore()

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
            BarStockView()
                .tabItem { Label("Bar Stock", systemImage: "archivebox") }
            PrepView()
                .tabItem { Label("Prep", systemImage: "list.clipboard") }
            RecommendationsView()
                .tabItem { Label("Ideas", systemImage: "sparkles") }
            StockOrderView()
                .tabItem { Label("Order", systemImage: "cart") }
        }
        .environmentObject(reorderStore)
        .environmentObject(favoritesStore)
        .environmentObject(brandStore)
        .tint(Theme.gold)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
