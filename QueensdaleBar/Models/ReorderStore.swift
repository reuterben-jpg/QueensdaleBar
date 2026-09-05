import Foundation
import Combine

final class ReorderStore: ObservableObject {
    @Published private(set) var reorderNames: Set<String>
    @Published private(set) var ownedExtraNames: Set<String>

    private let reorderKey = "reorderList_v1"
    private let ownedKey = "ownedExtras_v1"

    init() {
        reorderNames = Set(UserDefaults.standard.stringArray(forKey: reorderKey) ?? [])
        ownedExtraNames = Set(UserDefaults.standard.stringArray(forKey: ownedKey) ?? [])
    }

    func isMarked(_ name: String) -> Bool {
        reorderNames.contains(name)
    }

    func isOwnedExtra(_ name: String) -> Bool {
        ownedExtraNames.contains(name)
    }

    func toggle(_ name: String) {
        if reorderNames.contains(name) {
            reorderNames.remove(name)
        } else {
            reorderNames.insert(name)
        }
        UserDefaults.standard.set(Array(reorderNames), forKey: reorderKey)
    }

    /// Marks a bottle as physically in the bar — clears it from the reorder list
    /// and, for suggestions that don't yet appear in any recipe, surfaces it in Bar Stock.
    func markInBar(_ name: String) {
        ownedExtraNames.insert(name)
        reorderNames.remove(name)
        UserDefaults.standard.set(Array(ownedExtraNames), forKey: ownedKey)
        UserDefaults.standard.set(Array(reorderNames), forKey: reorderKey)
    }

    func unmarkInBar(_ name: String) {
        ownedExtraNames.remove(name)
        UserDefaults.standard.set(Array(ownedExtraNames), forKey: ownedKey)
    }
}
