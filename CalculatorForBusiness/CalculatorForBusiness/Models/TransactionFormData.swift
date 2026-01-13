import Foundation

struct TransactionFormData {
    var type: TransactionType = .expense
    var amount: String = ""
    var category: String = Category.defaults.first?.id ?? "other"
    var date: Date = Date()
    var note: String = ""
    
    var isValid: Bool {
        guard let amountValue = Double(amount), amountValue > 0 else { return false }
        return !category.isEmpty
    }
    
    func toTransaction() -> Transaction? {
        guard let amountValue = Double(amount), amountValue > 0 else { return nil }
        return Transaction(
            type: type,
            amount: amountValue,
            category: category,
            date: date,
            note: note.isEmpty ? nil : note
        )
    }
}
