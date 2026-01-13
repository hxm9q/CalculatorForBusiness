import SwiftUI

struct SettingsView: View {
    
    @AppStorage("selected_currency") private var selectedCurrencyRaw: String = AppCurrency.eur.rawValue
    
    @State private var showingResetConfirmation = false
    
    var selectedCurrency: AppCurrency {
        AppCurrency(rawValue: selectedCurrencyRaw) ?? .eur
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Валюта") {
                    Picker("Основная валюта", selection: $selectedCurrencyRaw) {
                        ForEach(AppCurrency.allCases) { currency in
                            Text("\(currency.rawValue) (\(currency.symbol))")
                                .tag(currency.rawValue)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section("Данные") {
                    Button(role: .destructive) {
                        showingResetConfirmation = true
                    } label: {
                        Label("Сбросить все транзакции", systemImage: "trash")
                    }
                }
                
                Section("О приложении") {
                    HStack {
                        Text("Версия")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Сброс данных", isPresented: $showingResetConfirmation) {
                Button("Отмена", role: .cancel) { }
                Button("Сбросить", role: .destructive) {
                    Task {
                        await resetAllData()
                    }
                }
            } message: {
                Text("Все транзакции будут удалены навсегда. Продолжить?")
            }
        }
    }
    
    private func resetAllData() async {
        let service = TransactionService()
        try? await service.reset()
    }
    
}
