import SwiftUI

struct TransactionsView: View {
    
    @StateObject private var viewModel = TransactionsViewModel()
    @State private var showingAddSheet = false
    
    @AppStorage("selected_currency") private var currencyCode: String = "EUR"
    
    var body: some View {
        content
            .navigationTitle("Transactions")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTransactionView { transaction in
                    Task {
                        try? await viewModel.service.add(transaction) 
                        await viewModel.load()
                    }
                }
            }
            .task { await viewModel.load() }
            .onChange(of: currencyCode) {
                Task { await viewModel.load() }
            }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.viewState {
        case .idle:
            Text("Загрузка...")
                .font(.title3)
            
        case .loading:
            LoadingView()
            
        case .loaded(let transactions):
            if transactions.isEmpty {
                emptyState
            } else {
                listContent(transactions)
            }
            
        case .error:
            if let error = viewModel.error {
                ErrorView(error: error) {
                    Task { await viewModel.load() }
                }
            }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "tray")
                .font(.system(size: 60))
                .foregroundStyle(.secondary)
            
            Text("Нет операций")
                .font(.title2)
            
            Text("Добавьте первую транзакцию")
                .foregroundStyle(.secondary)
            
            Button("Добавить") {
                showingAddSheet = true
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    private func listContent(_ transactions: [Transaction]) -> some View {
        List {
            ForEach(transactions) { transaction in
                TransactionRow(transaction: transaction)
            }
            .onDelete { indexSet in
                Task {
                    for index in indexSet {
                        let tx = transactions[index]
                        await viewModel.deleteTransaction(id: tx.id)
                    }
                }
            }
        }
        .listStyle(.plain)
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                Picker("Фильтр", selection: $viewModel.filterType) {
                    Text("Все").tag(nil as TransactionType?)
                    ForEach(TransactionType.allCases) { type in
                        Text(type.rawValue).tag(type as TransactionType?)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: viewModel.filterType) {
                    Task { await viewModel.applyFilter(viewModel.filterType) }
                }
            }
        }
    }
    
}
