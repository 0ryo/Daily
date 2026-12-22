import Foundation

enum Category: String, CaseIterable {
    case food = "食べ物"
    case daily = "日用品"
    case other = "その他"
}

struct ShoppingItem {
    let name: String
    let category: Category
}
