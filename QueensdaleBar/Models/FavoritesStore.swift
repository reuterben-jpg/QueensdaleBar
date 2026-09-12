import Foundation
import Combine

final class FavoritesStore: ObservableObject {
    @Published private(set) var favoriteKeys: Set<String>

    private let storageKey = "favoriteCocktails_v1"
    private let migratedFlagKey = "favoritesPerRecipeMigrated_v1"

    init() {
        favoriteKeys = Set(UserDefaults.standard.stringArray(forKey: storageKey) ?? [])
        migratePerRecipeKeysOnce()
        cleanupInvalidFavorites()
    }

    // Favourites used to be keyed by plain cocktail name, but a couple of names
    // (Margarita, Negroni) are shared between an unrelated classic and batch
    // recipe. Where a name is ambiguous we can't know which one the user meant,
    // so both are migrated forward rather than silently dropping the favourite.
    // Batch-format duplicates were never favouritable via the UI, so they're
    // excluded from that fallback.
    private func migratePerRecipeKeysOnce() {
        guard !UserDefaults.standard.bool(forKey: migratedFlagKey) else { return }
        var migrated: Set<String> = []
        for oldKey in favoriteKeys {
            if oldKey.contains("|||") {
                migrated.insert(oldKey)
            } else {
                for cocktail in CocktailData.all where cocktail.name == oldKey && cocktail.canFavorite {
                    migrated.insert(cocktail.favoriteKey)
                }
            }
        }
        favoriteKeys = migrated
        UserDefaults.standard.set(Array(favoriteKeys), forKey: storageKey)
        UserDefaults.standard.set(true, forKey: migratedFlagKey)
    }

    // Defensive cleanup, run every launch: strips any favourite key pointing at a
    // cocktail that no longer exists or was never favouritable (batch-format
    // duplicates) — fixes anything the migration above got wrong before this
    // exclusion was added.
    private func cleanupInvalidFavorites() {
        let cleaned = favoriteKeys.filter { key in
            CocktailData.all.first { $0.favoriteKey == key }?.canFavorite ?? false
        }
        if cleaned.count != favoriteKeys.count {
            favoriteKeys = cleaned
            UserDefaults.standard.set(Array(favoriteKeys), forKey: storageKey)
        }
    }

    func isFavorite(_ key: String) -> Bool {
        favoriteKeys.contains(key)
    }

    func toggle(_ key: String) {
        if favoriteKeys.contains(key) {
            favoriteKeys.remove(key)
        } else {
            favoriteKeys.insert(key)
        }
        UserDefaults.standard.set(Array(favoriteKeys), forKey: storageKey)
    }
}
