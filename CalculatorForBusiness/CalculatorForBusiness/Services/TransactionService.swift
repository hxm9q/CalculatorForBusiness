import Foundation

final class TransactionService {
    
    private var transactions: [Transaction] = []
    private let storageKey = "saved_transactions"
    
    func load() async throws {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            transactions = []
            return
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        transactions = try decoder.decode([Transaction].self, from: data)
    }
    
    func save() async throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(transactions)
        UserDefaults.standard.set(data, forKey: storageKey)
    }
    
    func add(_ transaction: Transaction) async throws {
        transactions.append(transaction)
        try await save()
    }
    
    func delete(_ id: UUID) async throws {
        transactions.removeAll { $0.id == id }
        try await save()
    }
    
    func allTransactions() async -> [Transaction] {
        transactions.sorted { $0.date > $1.date }
    }
    
    func balance() async -> Double {
        transactions.reduce(0) { $0 + $1.signedAmount }
    }
    
    func monthlySummary(for date: Date = Date()) async -> (income: Double, expense: Double, balance: Double) {
        let calendar = Calendar.current
        let start = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
        let end = calendar.date(byAdding: .month, value: 1, to: start)!
        
        let filtered = transactions.filter { $0.date >= start && $0.date < end }
        
        let income  = filtered.filter { $0.type == .income  }.reduce(0) { $0 + $1.amount }
        let expense = filtered.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
        
        return (income, expense, income - expense)
    }
    
    func transactions(for type: TransactionType? = nil) async -> [Transaction] {
        let all = await allTransactions()
        if let type {
            return all.filter { $0.type == type }
        }
        return all
    }
    
    func categoryExpenses(for date: Date = Date()) async -> [CategoryExpense] {
        let calendar = Calendar.current
        let start = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
        let end = calendar.date(byAdding: .month, value: 1, to: start)!
        
        let filtered = transactions.filter { $0.date >= start && $0.date < end && $0.type == .expense }
        
        let grouped = Dictionary(grouping: filtered) { $0.category }
        
        return grouped.map { category, txs in
            let total = txs.reduce(0) { $0 + $1.amount }
            return CategoryExpense(category: category, amount: total)
        }
        .sorted { $0.amount > $1.amount }
    }
    
    func monthlyBalances(lastMonths: Int = 6) async -> [MonthlyBalance] {
        let calendar = Calendar.current
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale.current
        
        var results: [MonthlyBalance] = []
        
        for i in 0..<lastMonths {
            guard let monthDate = calendar.date(byAdding: .month, value: -i, to: Date()) else { continue }
            
            let components = calendar.dateComponents([.year, .month], from: monthDate)
            guard let start = calendar.date(from: components) else { continue }
            let end = calendar.date(byAdding: .month, value: 1, to: start)!
            
            let filtered = transactions.filter { $0.date >= start && $0.date < end }
            
            let income  = filtered.filter { $0.type == .income  }.reduce(0) { $0 + $1.amount }
            let expense = filtered.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
            
            dateFormatter.dateFormat = "MMMM yyyy"
            let monthName = dateFormatter.string(from: start)
            
            results.append(MonthlyBalance(month: monthName, income: income, expense: expense))
        }
        
        return results.reversed()
    }
    
    func reset() async throws {
        transactions = []
        UserDefaults.standard.removeObject(forKey: storageKey)
    }
    
}
