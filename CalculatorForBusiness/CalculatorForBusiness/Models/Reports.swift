import Foundation

struct ReportsData {
    let monthlySummary: (income: Double, expense: Double, balance: Double)
    let categoryExpenses: [CategoryExpense]
    let monthlyBalances: [MonthlyBalance]
}

struct CategoryExpense: Identifiable {
    let id = UUID()
    let category: String
    let amount: Double
}

struct MonthlyBalance: Identifiable {
    let id = UUID()
    let month: String
    let income: Double
    let expense: Double
}
