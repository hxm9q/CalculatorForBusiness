import SwiftUI

struct RecentTransactionsList: View {
    
    let transactions: [Transaction]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Последние операции")
                .font(.headline)
            
            ForEach(transactions) { tx in
                HStack {
                    Image(systemName: tx.type.systemImage)
                        .foregroundStyle(tx.type.color)
                    
                    VStack(alignment: .leading) {
                        Text(tx.category)
                        Text(tx.date, style: .date)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    
                    Spacer()
                    
                    Text(tx.signedAmount, format: .currency(code: AppSettings.selectedCurrency))
                        .foregroundStyle(tx.type.color)
                }
                .padding(.vertical, 8)
                Divider()
            }
        }
    }
    
}
