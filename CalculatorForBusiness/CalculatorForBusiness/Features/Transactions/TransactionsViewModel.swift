import Foundation
import Combine

final class TransactionsViewModel: BaseViewModel<[Transaction]> {
    
    let service = TransactionService()
    @Published var filterType: TransactionType? = nil
    
    func load() async {
        Logger.log(.info, "Загрузка списка транзакций, фильтр: \(filterType?.rawValue ?? "все")")
        viewState = .loading
        do {
            try await service.load()
            let transactions = await service.transactions(for: filterType)
            viewState = .loaded(transactions)
            Logger.log(.info, "Загружено \(transactions.count) транзакций")
        } catch {
            Logger.log(.error, "Ошибка загрузки транзакций: \(error)")
            handleError(error)
        }
    }
    
    func deleteTransaction(id: UUID) async {
        Logger.log(.warning, "Удаление транзакции с id: \(id)")
        do {
            try await service.delete(id)
            await load()
            Logger.log(.info, "Транзакция удалена")
        } catch {
            Logger.log(.error, "Ошибка удаления: \(error)")
            handleError(error)
        }
    }
    
    func applyFilter(_ type: TransactionType?) async {
        Logger.log(.info, "Смена фильтра на: \(type?.rawValue ?? "все")")
        filterType = type
        await load()
    }
    
}
