import SwiftUI
import Charts

struct ReportsView: View {
    
    @StateObject private var viewModel = ReportsViewModel()
    
    var body: some View {
        content
            .navigationTitle("Reports")
            .task { await viewModel.load() }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.viewState {
        case .idle, .loading:
            LoadingView()
            
        case .loaded(let data):
            ScrollView {
                VStack(spacing: 32) {
                    MonthlySummaryCard(summary: data.monthlySummary)
                    
                    if !data.categoryExpenses.isEmpty {
                        CategoryPieChart(expenses: data.categoryExpenses)
                    } else {
                        Text("Нет расходов за месяц")
                            .foregroundStyle(.secondary)
                    }
                    
                    if !data.monthlyBalances.isEmpty {
                        MonthlyBarChart(balances: data.monthlyBalances)
                    }
                }
                .padding()
            }
            
        case .error:
            if let error = viewModel.error {
                ErrorView(error: error) {
                    Task { await viewModel.load() }
                }
            }
        }
    }
    
}
