import SwiftUI

struct HomeView: View {
    
    @StateObject private var viewModel = HomeViewModel()
    @State private var showingAddSheet = false
    @State private var selectedTypeForAdd: TransactionType? = nil
    
    var body: some View {
        content
            .navigationTitle("Текущий баланс")
            .task { await viewModel.load() }
            .sheet(isPresented: $showingAddSheet) {
                AddTransactionView(initialType: selectedTypeForAdd) { transaction in
                    Task {
                        await viewModel.addTransaction(transaction)
                    }
                }
                .presentationDetents([.medium, .large])
            }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.viewState {
        case .idle:
            idleContent
            
        case .loading:
            LoadingView()
            
        case .loaded(let data):
            loadedContent(data)
            
        case .error:
            if let error = viewModel.error {
                ErrorView(error: error) {
                    Task { await viewModel.load() }
                }
            }
        }
    }
    
    private var idleContent: some View {
        VStack(spacing: 32) {
            Text("Добро пожаловать в Бюджет")
                .font(.title2)
            
            Button("Добавить первую транзакцию") {
                Task { await viewModel.load() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
    
    private func loadedContent(_ data: HomeData) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                BalanceCard(balance: data.balance)
                
                QuickAddButtons(onAdd: { type in
                    selectedTypeForAdd = type
                    showingAddSheet = true
                })
                
                RecentTransactionsList(transactions: data.recentTransactions)
            }
            .padding()
        }
    }
    
}
