import Foundation
import Combine

final class BrandStore: ObservableObject {
    @Published private(set) var brandsByIngredient: [String: [String]]
    @Published private(set) var ownedBrandKeys: Set<String>

    private let brandsKey = "ingredientBrands_v1"
    private let ownedKey = "brandOwned_v1"
    private let seededKey = "ingredientBrandsSeeded_v1"

    init() {
        brandsByIngredient = UserDefaults.standard.dictionary(forKey: brandsKey) as? [String: [String]] ?? [:]
        ownedBrandKeys = Set(UserDefaults.standard.stringArray(forKey: ownedKey) ?? [])
        seedDefaultsOnce()
        migrateKahluaToBrand()
        migrateEightLandsToBrand()
    }

    // The seed-once flag above has already fired for existing installs, so a
    // brand newly added to StockCatalog.defaultBrands after that (like Kahlúa,
    // when this item was renamed from standalone "Kahlúa" to the generic
    // "Coffee Liqueur") wouldn't otherwise appear for them. Runs every launch,
    // idempotently.
    private func migrateKahluaToBrand() {
        var list = brandsByIngredient["Coffee Liqueur"] ?? []
        if !list.contains("Kahlúa") {
            list.append("Kahlúa")
            brandsByIngredient["Coffee Liqueur"] = list
            UserDefaults.standard.set(brandsByIngredient, forKey: brandsKey)
        }
        let k = key("Coffee Liqueur", "Kahlúa")
        if !ownedBrandKeys.contains(k) {
            ownedBrandKeys.insert(k)
            UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
        }
    }

    // Same idempotent-every-launch pattern as migrateKahluaToBrand above, for a
    // default brand added after the general seed-once flag had already fired.
    private func migrateEightLandsToBrand() {
        var changed = false
        for ingredient in ["Gin", "Vodka"] {
            var list = brandsByIngredient[ingredient] ?? []
            if !list.contains("Eight Lands") {
                list.append("Eight Lands")
                brandsByIngredient[ingredient] = list
                changed = true
            }
            let k = key(ingredient, "Eight Lands")
            if !ownedBrandKeys.contains(k) {
                ownedBrandKeys.insert(k)
                changed = true
            }
        }
        if changed {
            UserDefaults.standard.set(brandsByIngredient, forKey: brandsKey)
            UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
        }
    }

    // Seeds StockCatalog.defaultBrands into storage exactly once, the first time
    // the app ever launches — after that they behave like any other user-added brand.
    private func seedDefaultsOnce() {
        guard !UserDefaults.standard.bool(forKey: seededKey) else { return }
        for (ingredient, brands) in StockCatalog.defaultBrands {
            var list = brandsByIngredient[ingredient] ?? []
            for brand in brands {
                if !list.contains(brand) { list.append(brand) }
                ownedBrandKeys.insert(key(ingredient, brand))
            }
            brandsByIngredient[ingredient] = list
        }
        UserDefaults.standard.set(brandsByIngredient, forKey: brandsKey)
        UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
        UserDefaults.standard.set(true, forKey: seededKey)
    }

    func brands(for ingredient: String) -> [String] {
        (brandsByIngredient[ingredient] ?? []).sorted()
    }

    private func key(_ ingredient: String, _ brand: String) -> String {
        ingredient + "|||" + brand
    }

    func isOwned(_ ingredient: String, _ brand: String) -> Bool {
        ownedBrandKeys.contains(key(ingredient, brand))
    }

    // Registers a brand under an ingredient without touching owned/reorder state —
    // whether it's something you have or want to order is set separately via the
    // brand row's own checkbox and "+ Reorder" toggle.
    func addBrand(_ ingredient: String, _ brand: String) {
        let trimmed = brand.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        var list = brandsByIngredient[ingredient] ?? []
        if !list.contains(trimmed) { list.append(trimmed) }
        brandsByIngredient[ingredient] = list
        UserDefaults.standard.set(brandsByIngredient, forKey: brandsKey)
    }

    func removeBrand(_ ingredient: String, _ brand: String) {
        brandsByIngredient[ingredient]?.removeAll { $0 == brand }
        UserDefaults.standard.set(brandsByIngredient, forKey: brandsKey)
        ownedBrandKeys.remove(key(ingredient, brand))
        UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
    }

    func toggleOwned(_ ingredient: String, _ brand: String) {
        let k = key(ingredient, brand)
        if ownedBrandKeys.contains(k) { ownedBrandKeys.remove(k) } else { ownedBrandKeys.insert(k) }
        UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
    }

    func markOwned(_ ingredient: String, _ brand: String) {
        let k = key(ingredient, brand)
        guard !ownedBrandKeys.contains(k) else { return }
        ownedBrandKeys.insert(k)
        UserDefaults.standard.set(Array(ownedBrandKeys), forKey: ownedKey)
    }

    // Given a name pulled from the reorder list, finds which ingredient it's
    // tracked as a brand under, if any — lets the Order page tell a specific
    // bottle apart from a generic ingredient name so "In Bar" updates the right store.
    func ingredient(forBrand brand: String) -> String? {
        brandsByIngredient.first { $0.value.contains(brand) }?.key
    }
}
