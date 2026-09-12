import Foundation
import Combine

final class FavoritesStore: ObservableObject {
    @Published private(set) var favoriteNames: Set<String>

    private let key = "favoriteCocktails_v1"

    init() {
        favoriteNames = Set(UserDefaults.standard.stringArray(forKey: key) ?? [])
    }

    func isFavorite(_ name: String) -> Bool {
        favoriteNames.contains(name)
    }

    func toggle(_ name: String) {
        if favoriteNames.contains(name) {
            favoriteNames.remove(name)
        } else {
            favoriteNames.insert(name)
        }
        UserDefaults.standard.set(Array(favoriteNames), forKey: key)
    }
}
