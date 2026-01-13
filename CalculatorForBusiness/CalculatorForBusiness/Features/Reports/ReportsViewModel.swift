import SwiftUI
import Charts

final class ReportsViewModel: BaseViewModel<ReportsData> {
    
    private let service = TransactionService()
    
    func load() async {
        Logger.log(.info, "Загрузка отчётов")
        viewState = .loading
        do {
            try await service.load()
            
            async let currentMonth = service.monthlySummary()
            async let categoryExpenses = service.categoryExpenses()
            async let monthlyBalances = service.monthlyBalances(lastMonths: 6)
            
            let data = ReportsData(
                monthlySummary: await currentMonth,
                categoryExpenses: await categoryExpenses,
                monthlyBalances: await monthlyBalances
            )
            
            viewState = .loaded(data)
            Logger.log(.info, "Отчёты загружены: \(data.categoryExpenses.count) категорий расходов")
        } catch {
            Logger.log(.error, "Ошибка при загрузке отчётов: \(error)")
            handleError(error)
        }
    }
    
}
