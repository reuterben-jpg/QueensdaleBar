import Foundation

enum ShoppingLinks {
    // Master of Malt blocks automated lookups of its internal search route, so this
    // routes through a site-restricted Google search instead — it always resolves to
    // the right product page regardless of their URL scheme.
    static func masterOfMaltURL(for name: String) -> URL {
        let query = StockCatalog.cleanQueryTerm(name)
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        return URL(string: "https://www.google.com/search?q=site:masterofmalt.com+\(encoded)")!
    }
}
