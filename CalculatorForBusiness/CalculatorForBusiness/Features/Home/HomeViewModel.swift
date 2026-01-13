import Foundation

final class HomeViewModel: BaseViewModel<HomeData> {
    
    private let service = TransactionService()
    
    func load() async {
        Logger.log(.info, "Начало загрузки данных для Home")
        viewState = .loading
        do {
            try await service.load()
            let all = await service.allTransactions()
            let balance = await service.balance()
            let recent = Array(all.prefix(5))
            
            viewState = .loaded(HomeData(balance: balance, recentTransactions: recent))
            Logger.log(.info, "Загружено \(all.count) транзакций, баланс: \(balance)")
        } catch {
            Logger.log(.error, "Ошибка загрузки данных: \(error)")
            handleError(error)
        }
    }
    
    func addTransaction(_ transaction: Transaction) async {
        Logger.log(.info, "Добавление транзакции: \(transaction.type.rawValue) \(transaction.amount) в категорию \(transaction.category)")
        do {
            try await service.add(transaction)
            await load()
        } catch {
            Logger.log(.error, "Ошибка при добавлении транзакции: \(error)")
            handleError(error)
        }
    }
    
}
