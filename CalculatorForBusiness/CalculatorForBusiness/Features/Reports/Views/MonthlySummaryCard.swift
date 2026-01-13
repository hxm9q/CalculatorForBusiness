import SwiftUI

struct MonthlySummaryCard: View {
    
    let summary: (income: Double, expense: Double, balance: Double)
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Текущий месяц")
                .font(.headline)
            
            HStack {
                VStack {
                    Text("Доходы")
                    Text(summary.income, format: .currency(code: AppSettings.selectedCurrency))
                        .foregroundStyle(.green)
                }
                Spacer()
                VStack {
                    Text("Расходы")
                    Text(summary.expense, format: .currency(code: AppSettings.selectedCurrency))
                        .foregroundStyle(.red)
                }
                Spacer()
                VStack {
                    Text("Баланс")
                    Text(summary.balance, format: .currency(code: AppSettings.selectedCurrency))
                        .foregroundStyle(summary.balance >= 0 ? .green : .red)
                }
            }
            .font(.title3)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2)
    }
    
}
