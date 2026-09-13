import Foundation
import Combine

final class ReorderStore: ObservableObject {
    @Published private(set) var reorderNames: Set<String>
    @Published private(set) var ownedExtraNames: Set<String>
    @Published private(set) var missingNames: Set<String>

    private let reorderKey = "reorderList_v1"
    private let ownedKey = "ownedExtras_v1"
    private let missingKey = "missingItems_v1"

    init() {
        reorderNames = Set(UserDefaults.standard.stringArray(forKey: reorderKey) ?? [])
        ownedExtraNames = Set(UserDefaults.standard.stringArray(forKey: ownedKey) ?? [])
        missingNames = Set(UserDefaults.standard.stringArray(forKey: missingKey) ?? [])
    }

    func isMarked(_ name: String) -> Bool {
        reorderNames.contains(name)
    }

    func isOwnedExtra(_ name: String) -> Bool {
        ownedExtraNames.contains(name)
    }

    func isMissing(_ name: String) -> Bool {
        missingNames.contains(name)
    }

    func toggle(_ name: String) {
        if reorderNames.contains(name) {
            reorderNames.remove(name)
        } else {
            reorderNames.insert(name)
        }
        UserDefaults.standard.set(Array(reorderNames), forKey: reorderKey)
    }

    /// Marks a bottle as physically in the bar — clears it from the reorder and missing
    /// lists and, for suggestions that don't yet appear in any recipe, surfaces it in Bar Stock.
    func markInBar(_ name: String) {
        ownedExtraNames.insert(name)
        reorderNames.remove(name)
        missingNames.remove(name)
        UserDefaults.standard.set(Array(ownedExtraNames), forKey: ownedKey)
        UserDefaults.standard.set(Array(reorderNames), forKey: reorderKey)
        UserDefaults.standard.set(Array(missingNames), forKey: missingKey)
    }

    func unmarkInBar(_ name: String) {
        ownedExtraNames.remove(name)
        UserDefaults.standard.set(Array(ownedExtraNames), forKey: ownedKey)
    }

    func setMissing(_ name: String, isMissing: Bool) {
        if isMissing {
            missingNames.insert(name)
        } else {
            missingNames.remove(name)
        }
        UserDefaults.standard.set(Array(missingNames), forKey: missingKey)
    }

    /// Every ingredient name currently considered "in the bar": recipe-required
    /// items not flagged missing, plus anything manually marked in bar.
    func effectiveOwnedNames() -> Set<String> {
        var owned = Set(StockCatalog.ingredientIndex().keys).subtracting(missingNames)
        owned.formUnion(ownedExtraNames)
        for (alias, canonicals) in StockCatalog.ingredientAliases where canonicals.allSatisfy(owned.contains) {
            owned.insert(alias)
        }
        return owned
    }
}
